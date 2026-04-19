// utils/discount.js
// Logic tính giảm giá: Early Bird & Stay Longer
// Không phụ thuộc DB — nhận rules từ ngoài vào để dễ test

/**
 * Tính Early Bird discount cho một phòng
 * @param {Date} bookingDate  - Ngày tạo booking (thường là now)
 * @param {Date} checkinDate  - Ngày check-in
 * @param {Array} rules       - Mảng các rule EARLY_BIRD từ DB, đã sort days_before DESC
 * @returns {{ pct: number, ruleName: string } | null}
 */
function calcEarlyBirdDiscount(bookingDate, checkinDate, rules) {
  const diffDays = Math.floor((checkinDate - bookingDate) / (1000 * 60 * 60 * 24));
  if (diffDays <= 0) return null;

  // Lấy rule phù hợp nhất (days_before lớn nhất mà diffDays vẫn >= days_before)
  const earlyRules = rules
    .filter(r => r.type === 'EARLY_BIRD' && r.is_active && diffDays >= r.days_before)
    .sort((a, b) => b.days_before - a.days_before);

  if (!earlyRules.length) return null;
  const best = earlyRules[0];
  return { pct: parseFloat(best.discount_pct), ruleName: best.name, daysAhead: diffDays };
}

/**
 * Tính Stay Longer discount cho một phòng
 * @param {number} nights        - Số đêm ở
 * @param {number} basePerNight  - Giá gốc / đêm
 * @param {number} roomBaseTotal - Tổng tiền phòng (nights × basePerNight)
 * @param {Array}  rules         - Mảng các rule STAY_LONGER từ DB
 * @returns {{ amount: number, ruleName: string, breakdown: string } | null}
 *
 * Có 2 hình thức:
 *  - free_nights      : tặng N đêm miễn phí  → discount = N × basePerNight
 *  - night_discount_pct: giảm X% trên TOÀN BỘ tổng tiền phòng
 *    (ví dụ: ở ≥3 đêm → giảm 30% tổng 2.5tr = 750k  ✅)
 */
function calcStayLongerDiscount(nights, basePerNight, roomBaseTotal, rules) {
  if (nights < 1) return null;

  const stayRules = rules
    .filter(r => r.type === 'STAY_LONGER' && r.is_active && nights >= r.min_nights)
    .sort((a, b) => b.min_nights - a.min_nights);

  if (!stayRules.length) return null;
  const best = stayRules[0];

  let discountAmount = 0;
  let breakdown = '';

  if (best.free_nights && best.free_nights > 0) {
    // Ở 3 tính 2: N đêm miễn phí
    discountAmount = best.free_nights * basePerNight;
    breakdown = `Ở ${nights} đêm tặng ${best.free_nights} đêm miễn phí`;
  } else if (best.night_discount_pct && best.night_discount_pct > 0) {
    // ✅ FIX: Giảm X% trên TOÀN BỘ tổng tiền phòng (không phải chỉ đêm lẻ)
    discountAmount = roomBaseTotal * (parseFloat(best.night_discount_pct) / 100);
    breakdown = `Ở ${nights} đêm – Giảm ${best.night_discount_pct}% tổng tiền phòng`;
  }

  if (discountAmount <= 0) return null;
  return { amount: discountAmount, ruleName: best.name, breakdown };
}

/**
 * Tính tổng discount cho toàn bộ booking
 * @param {Object} params
 * @param {Array}  params.rooms         - processedDetails [{room_rate, checkin_date, checkout_date, base_price, nights, isHourly}]
 * @param {Date}   params.bookingDate   - Ngày tạo booking
 * @param {Array}  params.rules         - Tất cả rules từ DB
 * @param {number} params.MAX_DISCOUNT_PCT - Giới hạn tổng % giảm (default 30)
 * @returns {{ discountAmount: number, discountNote: string, details: Array }}
 */
function calcBookingDiscount({ rooms, bookingDate, rules, MAX_DISCOUNT_PCT = 30 }) {
  let totalDiscountAmount = 0;
  const noteLines = [];
  const details = [];

  for (const room of rooms) {
    const checkin = new Date(room.checkin_date);
    const checkout = new Date(room.checkout_date);
    const diffMs = checkout - checkin;
    const nights = Math.max(1, Math.ceil(diffMs / 86400000));
    const isHourly = room.isHourly || false;

    // Phòng theo giờ không áp dụng giảm giá
    if (isHourly) {
      details.push({ room_rate: room.room_rate, discount: 0, final_rate: room.room_rate, note: '' });
      continue;
    }

    const roomBaseTotal = room.room_rate; // tổng tiền phòng đã tính (nights * price)
    const basePerNight = roomBaseTotal / nights;

    let roomDiscount = 0;
    const roomNotes = [];

    // 1. Early Bird
    const eb = calcEarlyBirdDiscount(bookingDate, checkin, rules);
    if (eb) {
      const ebAmount = roomBaseTotal * (eb.pct / 100);
      roomDiscount += ebAmount;
      roomNotes.push(`Early Bird ${eb.pct}% (đặt trước ${eb.daysAhead} ngày)`);
    }

    // 2. Stay Longer — truyền thêm roomBaseTotal để tính % trên tổng
    const sl = calcStayLongerDiscount(nights, basePerNight, roomBaseTotal, rules);
    if (sl) {
      roomDiscount += sl.amount;
      roomNotes.push(sl.breakdown);
    }

    // Giới hạn: tổng discount không vượt MAX_DISCOUNT_PCT% giá phòng
    const maxAllowed = roomBaseTotal * (MAX_DISCOUNT_PCT / 100);
    if (roomDiscount > maxAllowed) roomDiscount = maxAllowed;

    // Làm tròn đến nghìn đồng
    roomDiscount = Math.round(roomDiscount / 1000) * 1000;

    totalDiscountAmount += roomDiscount;
    if (roomNotes.length) noteLines.push(`Phòng ${room.room_number || room.room_id}: ${roomNotes.join(' + ')}`);

    details.push({
      room_rate: roomBaseTotal,
      discount: roomDiscount,
      final_rate: roomBaseTotal - roomDiscount,
      note: roomNotes.join(' + ')
    });
  }

  return {
    discountAmount: totalDiscountAmount,
    discountNote: noteLines.join('; '),
    details
  };
}

module.exports = { calcBookingDiscount, calcEarlyBirdDiscount, calcStayLongerDiscount };