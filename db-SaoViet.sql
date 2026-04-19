USE [master]
GO
/****** Object:  Database [HotelSaoViet]    Script Date: 05/04/2026 1:15:39 CH ******/
CREATE DATABASE [HotelSaoViet]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'HotelSaoViet', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\HotelSaoViet.mdf' , SIZE = 73728KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'HotelSaoViet_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\HotelSaoViet_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [HotelSaoViet] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [HotelSaoViet].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [HotelSaoViet] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [HotelSaoViet] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [HotelSaoViet] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [HotelSaoViet] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [HotelSaoViet] SET ARITHABORT OFF 
GO
ALTER DATABASE [HotelSaoViet] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [HotelSaoViet] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [HotelSaoViet] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [HotelSaoViet] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [HotelSaoViet] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [HotelSaoViet] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [HotelSaoViet] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [HotelSaoViet] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [HotelSaoViet] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [HotelSaoViet] SET  ENABLE_BROKER 
GO
ALTER DATABASE [HotelSaoViet] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [HotelSaoViet] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [HotelSaoViet] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [HotelSaoViet] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [HotelSaoViet] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [HotelSaoViet] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [HotelSaoViet] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [HotelSaoViet] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [HotelSaoViet] SET  MULTI_USER 
GO
ALTER DATABASE [HotelSaoViet] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [HotelSaoViet] SET DB_CHAINING OFF 
GO
ALTER DATABASE [HotelSaoViet] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [HotelSaoViet] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [HotelSaoViet] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [HotelSaoViet] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [HotelSaoViet] SET QUERY_STORE = ON
GO
ALTER DATABASE [HotelSaoViet] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [HotelSaoViet]
GO
/****** Object:  Table [dbo].[booking_details]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[booking_details](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[booking_group_id] [int] NOT NULL,
	[room_id] [int] NOT NULL,
	[customer_id] [int] NOT NULL,
	[checkin_date] [datetime2](7) NOT NULL,
	[checkout_date] [datetime2](7) NOT NULL,
	[actual_checkin] [datetime2](7) NULL,
	[actual_checkout] [datetime2](7) NULL,
	[room_rate] [decimal](15, 2) NOT NULL,
	[number_of_guests] [tinyint] NOT NULL,
	[adult_count] [tinyint] NOT NULL,
	[child_count] [tinyint] NOT NULL,
	[status] [tinyint] NOT NULL,
	[special_requests] [nvarchar](500) NULL,
	[version] [int] NOT NULL,
	[is_deleted] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[booking_groups]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[booking_groups](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[branch_id] [int] NOT NULL,
	[booking_no] [varchar](30) NOT NULL,
	[primary_customer_id] [int] NOT NULL,
	[status] [tinyint] NOT NULL,
	[total_amount] [decimal](15, 2) NOT NULL,
	[discount_amount] [decimal](15, 2) NOT NULL,
	[notes] [nvarchar](500) NULL,
	[cancelled_at] [datetime2](7) NULL,
	[cancel_reason] [nvarchar](200) NULL,
	[is_deleted] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
	[discount_note] [nvarchar](300) NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[branches]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[branches](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[code] [varchar](20) NOT NULL,
	[name] [nvarchar](200) NOT NULL,
	[address] [nvarchar](500) NULL,
	[phone] [varchar](20) NULL,
	[star_rating] [tinyint] NOT NULL,
	[is_active] [bit] NOT NULL,
	[is_deleted] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[customers]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[customers](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[full_name] [nvarchar](150) NOT NULL,
	[gender] [tinyint] NOT NULL,
	[id_card] [nvarchar](30) NOT NULL,
	[nationality] [nvarchar](100) NOT NULL,
	[phone_number] [varchar](20) NULL,
	[email] [nvarchar](100) NULL,
	[date_of_birth] [date] NULL,
	[address] [nvarchar](300) NULL,
	[customer_type] [tinyint] NOT NULL,
	[is_deleted] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[discount_rules]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[discount_rules](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[branch_id] [int] NULL,
	[type] [varchar](20) NOT NULL,
	[name] [nvarchar](100) NOT NULL,
	[days_before] [int] NULL,
	[discount_pct] [decimal](5, 2) NULL,
	[min_nights] [int] NULL,
	[free_nights] [int] NULL,
	[night_discount_pct] [decimal](5, 2) NULL,
	[is_active] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[employees]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[employees](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[branch_id] [int] NOT NULL,
	[employee_no] [varchar](20) NOT NULL,
	[full_name] [nvarchar](150) NOT NULL,
	[phone] [varchar](20) NULL,
	[email] [nvarchar](100) NULL,
	[is_active] [bit] NOT NULL,
	[is_deleted] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[invoice_items]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[invoice_items](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[invoice_id] [int] NOT NULL,
	[item_type] [tinyint] NOT NULL,
	[description] [nvarchar](300) NOT NULL,
	[quantity] [int] NOT NULL,
	[unit_price] [decimal](15, 2) NOT NULL,
	[total_amount]  AS ([quantity]*[unit_price]),
	[is_deleted] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[invoices]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[invoices](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[branch_id] [int] NOT NULL,
	[invoice_no] [varchar](30) NOT NULL,
	[booking_group_id] [int] NOT NULL,
	[grand_total] [decimal](15, 2) NOT NULL,
	[tax_amount] [decimal](15, 2) NOT NULL,
	[paid_amount] [decimal](15, 2) NOT NULL,
	[status] [tinyint] NOT NULL,
	[is_deleted] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[payments]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[payments](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[invoice_id] [int] NOT NULL,
	[payment_method] [tinyint] NOT NULL,
	[amount] [decimal](15, 2) NOT NULL,
	[transaction_id] [varchar](100) NULL,
	[payment_time] [datetime2](7) NOT NULL,
	[is_deleted] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[refresh_tokens]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[refresh_tokens](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[user_id] [int] NOT NULL,
	[token_hash] [varchar](255) NOT NULL,
	[expires_at] [datetime2](7) NOT NULL,
	[is_revoked] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[room_status_logs]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[room_status_logs](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[room_id] [int] NOT NULL,
	[old_status] [tinyint] NULL,
	[new_status] [tinyint] NULL,
	[changed_at] [datetime2](7) NOT NULL,
	[changed_by] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[room_types]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[room_types](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[branch_id] [int] NOT NULL,
	[code] [varchar](20) NOT NULL,
	[name] [nvarchar](100) NOT NULL,
	[base_price] [decimal](15, 2) NOT NULL,
	[max_occupancy] [tinyint] NOT NULL,
	[description] [nvarchar](500) NULL,
	[is_active] [bit] NOT NULL,
	[is_deleted] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
	[hourly_rate_first] [decimal](18, 2) NULL,
	[hourly_rate_extra] [decimal](18, 2) NULL,
	[bed_type] [nvarchar](50) NULL,
	[bed_count] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[rooms]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[rooms](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[branch_id] [int] NOT NULL,
	[type_id] [int] NOT NULL,
	[room_number] [nvarchar](10) NOT NULL,
	[floor] [tinyint] NOT NULL,
	[status] [tinyint] NOT NULL,
	[version] [int] NOT NULL,
	[description] [nvarchar](300) NULL,
	[is_active] [bit] NOT NULL,
	[is_deleted] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[service_usages]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[service_usages](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[booking_detail_id] [int] NOT NULL,
	[service_id] [int] NOT NULL,
	[quantity] [int] NOT NULL,
	[unit_price] [decimal](15, 2) NOT NULL,
	[total_amount]  AS ([quantity]*[unit_price]),
	[used_at] [datetime2](7) NOT NULL,
	[is_deleted] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[services]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[services](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[branch_id] [int] NOT NULL,
	[code] [varchar](20) NOT NULL,
	[name] [nvarchar](150) NOT NULL,
	[price] [decimal](15, 2) NOT NULL,
	[unit] [nvarchar](50) NOT NULL,
	[is_active] [bit] NOT NULL,
	[is_deleted] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
	[stock] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[users]    Script Date: 05/04/2026 1:15:39 CH ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[users](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[employee_id] [int] NOT NULL,
	[username] [varchar](100) NOT NULL,
	[password_hash] [varchar](255) NOT NULL,
	[role] [tinyint] NOT NULL,
	[is_active] [bit] NOT NULL,
	[last_login] [datetime2](7) NULL,
	[is_deleted] [bit] NOT NULL,
	[created_at] [datetime2](7) NOT NULL,
	[updated_at] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[booking_details] ON 
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (6, 7, 1, 6, CAST(N'2026-03-27T21:00:00.0000000' AS DateTime2), CAST(N'2026-03-28T21:00:00.0000000' AS DateTime2), CAST(N'2026-03-28T08:14:12.9179411' AS DateTime2), CAST(N'2026-03-28T08:19:03.3001816' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-28T04:04:19.4599997' AS DateTime2), CAST(N'2026-03-28T08:19:03.3001816' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (7, 8, 16, 13, CAST(N'2026-03-28T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-28T08:14:09.2716772' AS DateTime2), CAST(N'2026-03-28T08:14:22.5891257' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-28T08:10:58.6245574' AS DateTime2), CAST(N'2026-03-28T08:14:22.5891257' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (8, 8, 20, 13, CAST(N'2026-03-28T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-28T08:14:09.2757691' AS DateTime2), CAST(N'2026-03-28T08:14:22.5901230' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-28T08:10:58.6287343' AS DateTime2), CAST(N'2026-03-28T08:14:22.5901230' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (9, 9, 15, 17, CAST(N'2026-03-28T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-28T08:40:21.6444506' AS DateTime2), CAST(N'2026-03-28T08:40:34.0415169' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-28T08:40:11.7724534' AS DateTime2), CAST(N'2026-03-28T08:40:34.0415169' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (10, 10, 20, 10, CAST(N'2026-03-28T08:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T08:00:00.0000000' AS DateTime2), CAST(N'2026-03-28T15:07:03.3121480' AS DateTime2), CAST(N'2026-03-28T16:42:19.3477163' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-28T15:06:55.1307581' AS DateTime2), CAST(N'2026-03-28T16:42:19.3477163' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (11, 11, 19, 14, CAST(N'2026-03-28T08:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T08:00:00.0000000' AS DateTime2), CAST(N'2026-03-28T15:07:31.0821248' AS DateTime2), CAST(N'2026-03-28T15:36:01.9924647' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-28T15:07:25.8121271' AS DateTime2), CAST(N'2026-03-28T15:36:01.9924647' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (12, 12, 61, 14, CAST(N'2026-03-28T09:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T09:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T04:25:48.5176970' AS DateTime2), CAST(N'2026-03-29T07:15:35.0507746' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-28T16:35:29.7672029' AS DateTime2), CAST(N'2026-03-29T07:15:35.0507746' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (13, 13, 40, 19, CAST(N'2026-03-28T09:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T09:00:00.0000000' AS DateTime2), CAST(N'2026-03-28T16:51:26.2739880' AS DateTime2), CAST(N'2026-03-28T16:52:19.2487831' AS DateTime2), CAST(1200000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-28T16:50:50.5199318' AS DateTime2), CAST(N'2026-03-28T16:52:19.2487831' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (14, 14, 70, 19, CAST(N'2026-03-29T00:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T00:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T07:09:28.7042625' AS DateTime2), CAST(N'2026-03-29T07:09:32.9474947' AS DateTime2), CAST(1200000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T07:08:59.2167369' AS DateTime2), CAST(N'2026-03-29T07:09:32.9474947' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (15, 15, 71, 16, CAST(N'2026-03-29T00:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T00:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T07:48:24.2581954' AS DateTime2), CAST(N'2026-03-29T08:46:42.5190000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T07:17:02.9724905' AS DateTime2), CAST(N'2026-03-29T08:46:42.5195358' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (16, 16, 1, 8, CAST(N'2026-03-29T00:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T07:52:49.7605830' AS DateTime2), CAST(N'2026-03-29T08:24:18.8810000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T07:52:37.9713440' AS DateTime2), CAST(N'2026-03-29T08:24:18.8876884' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (17, 17, 72, 15, CAST(N'2026-03-29T00:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T02:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T07:59:14.5091787' AS DateTime2), CAST(N'2026-03-29T07:59:34.5300000' AS DateTime2), CAST(300000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T07:57:51.8567833' AS DateTime2), CAST(N'2026-03-29T07:59:34.5354492' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (18, 18, 72, 19, CAST(N'2026-03-29T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T02:30:00.0000000' AS DateTime2), CAST(N'2026-03-29T08:08:57.2402272' AS DateTime2), CAST(N'2026-03-29T08:09:32.8050000' AS DateTime2), CAST(300000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T08:07:10.7537453' AS DateTime2), CAST(N'2026-03-29T08:09:32.8116514' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (19, 19, 72, 11, CAST(N'2026-03-29T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T02:35:00.0000000' AS DateTime2), CAST(N'2026-03-29T08:12:23.5182429' AS DateTime2), CAST(N'2026-03-29T08:12:29.4050000' AS DateTime2), CAST(300000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T08:11:43.5788507' AS DateTime2), CAST(N'2026-03-29T08:12:29.4152542' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (20, 20, 72, 14, CAST(N'2026-03-29T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T02:31:00.0000000' AS DateTime2), CAST(N'2026-03-29T08:21:12.4552903' AS DateTime2), CAST(N'2026-03-29T08:21:18.4380000' AS DateTime2), CAST(300000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T08:21:01.4581764' AS DateTime2), CAST(N'2026-03-29T08:21:18.4552674' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (21, 21, 72, 14, CAST(N'2026-03-29T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T02:31:00.0000000' AS DateTime2), CAST(N'2026-03-29T08:25:42.7426568' AS DateTime2), CAST(N'2026-03-29T08:25:53.2520000' AS DateTime2), CAST(300000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T08:25:38.7042687' AS DateTime2), CAST(N'2026-03-29T08:25:53.2602836' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (22, 22, 72, 12, CAST(N'2026-03-29T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T02:31:00.0000000' AS DateTime2), CAST(N'2026-03-29T08:32:19.1377088' AS DateTime2), CAST(N'2026-03-29T08:32:23.0810000' AS DateTime2), CAST(300000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T08:32:06.6143522' AS DateTime2), CAST(N'2026-03-29T08:32:23.0919107' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (23, 23, 72, 16, CAST(N'2026-03-29T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T02:31:00.0000000' AS DateTime2), CAST(N'2026-03-29T08:41:18.1842092' AS DateTime2), CAST(N'2026-03-29T08:41:22.8160000' AS DateTime2), CAST(300000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T08:40:42.0891165' AS DateTime2), CAST(N'2026-03-29T08:41:22.8258553' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (24, 24, 72, 13, CAST(N'2026-03-29T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T02:31:00.0000000' AS DateTime2), CAST(N'2026-03-29T08:43:14.9055356' AS DateTime2), CAST(N'2026-03-29T08:43:20.1150000' AS DateTime2), CAST(300000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T08:43:08.8801940' AS DateTime2), CAST(N'2026-03-29T08:43:20.1251508' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (25, 25, 72, 10, CAST(N'2026-03-29T01:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T02:31:00.0000000' AS DateTime2), CAST(N'2026-03-29T08:46:06.9231302' AS DateTime2), CAST(N'2026-03-29T08:46:10.0220000' AS DateTime2), CAST(350000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T08:45:58.8840170' AS DateTime2), CAST(N'2026-03-29T08:46:10.0251414' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (26, 26, 72, 10, CAST(N'2026-03-29T02:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T02:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T09:44:39.8944837' AS DateTime2), CAST(N'2026-03-29T09:44:44.0460000' AS DateTime2), CAST(2000000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T09:44:26.3658950' AS DateTime2), CAST(N'2026-03-29T09:44:44.0488013' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (27, 27, 72, 20, CAST(N'2026-03-30T03:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T03:31:00.0000000' AS DateTime2), CAST(N'2026-03-29T10:04:33.9405953' AS DateTime2), CAST(N'2026-03-29T10:05:41.0110000' AS DateTime2), CAST(300000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T10:04:26.8593475' AS DateTime2), CAST(N'2026-03-29T10:05:41.0134351' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (28, 28, 72, 20, CAST(N'2026-03-30T03:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T03:31:00.0000000' AS DateTime2), CAST(N'2026-03-29T10:10:32.6638173' AS DateTime2), CAST(N'2026-03-29T10:12:15.5680000' AS DateTime2), CAST(300000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T10:10:28.9292759' AS DateTime2), CAST(N'2026-03-29T10:12:15.5736088' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (29, 29, 72, 13, CAST(N'2026-03-30T03:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T03:31:00.0000000' AS DateTime2), CAST(N'2026-03-29T10:12:55.7521173' AS DateTime2), CAST(N'2026-03-29T10:13:21.8100000' AS DateTime2), CAST(300000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T10:12:51.9106759' AS DateTime2), CAST(N'2026-03-29T10:13:21.8148024' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (30, 30, 72, 16, CAST(N'2026-03-30T03:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T03:31:00.0000000' AS DateTime2), CAST(N'2026-03-29T10:24:00.1593485' AS DateTime2), CAST(N'2026-03-29T10:24:41.5860000' AS DateTime2), CAST(300000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T10:23:47.5084699' AS DateTime2), CAST(N'2026-03-29T10:24:41.5901269' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (31, 31, 72, 19, CAST(N'2026-03-29T03:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T03:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T10:26:25.4609694' AS DateTime2), CAST(N'2026-03-29T10:27:06.9370000' AS DateTime2), CAST(2000000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T10:26:06.8039700' AS DateTime2), CAST(N'2026-03-29T10:27:06.9403303' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (32, 32, 72, 14, CAST(N'2026-03-29T03:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T03:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T10:31:17.4079803' AS DateTime2), CAST(N'2026-03-29T10:31:45.7290000' AS DateTime2), CAST(2000000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T10:31:14.9508983' AS DateTime2), CAST(N'2026-03-29T10:31:45.7309788' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (33, 33, 72, 10, CAST(N'2026-03-29T03:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T03:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T10:32:29.6424802' AS DateTime2), CAST(N'2026-03-29T14:01:45.5110000' AS DateTime2), CAST(2000000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T10:32:24.4452553' AS DateTime2), CAST(N'2026-03-29T14:01:45.5175287' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (34, 34, 20, 10, CAST(N'2026-03-29T03:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T03:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T10:40:07.8770155' AS DateTime2), CAST(N'2026-03-29T10:42:11.8620000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T10:39:55.2778308' AS DateTime2), CAST(N'2026-03-29T10:42:11.8649629' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (35, 35, 41, 14, CAST(N'2026-03-30T10:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T11:31:00.0000000' AS DateTime2), CAST(N'2026-03-29T14:03:40.2817164' AS DateTime2), CAST(N'2026-03-29T15:25:18.6230000' AS DateTime2), CAST(100000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T13:59:52.2758522' AS DateTime2), CAST(N'2026-03-29T15:25:18.6275215' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (36, 36, 16, 16, CAST(N'2026-03-29T08:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T08:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T15:19:21.6138636' AS DateTime2), CAST(N'2026-03-29T15:20:09.1530000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T15:19:04.9188793' AS DateTime2), CAST(N'2026-03-29T15:20:09.1585557' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (37, 37, 59, 14, CAST(N'2026-03-29T08:00:00.0000000' AS DateTime2), CAST(N'2026-03-31T08:00:00.0000000' AS DateTime2), CAST(N'2026-03-29T15:25:52.6917387' AS DateTime2), CAST(N'2026-03-29T17:09:13.6850000' AS DateTime2), CAST(2400000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T15:25:09.9724161' AS DateTime2), CAST(N'2026-03-29T17:09:13.6891185' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (38, 38, 51, 10, CAST(N'2026-03-30T08:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T09:31:00.0000000' AS DateTime2), CAST(N'2026-03-29T15:48:18.2931139' AS DateTime2), CAST(N'2026-03-29T15:50:25.2000000' AS DateTime2), CAST(100000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-29T15:48:01.2547863' AS DateTime2), CAST(N'2026-03-29T15:50:25.2048814' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (39, 39, 16, 20, CAST(N'2026-03-29T20:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T20:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T03:14:07.3945997' AS DateTime2), CAST(N'2026-03-30T03:54:04.8970000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-30T03:14:04.5545936' AS DateTime2), CAST(N'2026-03-30T03:54:04.9003144' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (40, 40, 41, 7, CAST(N'2026-03-29T20:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T20:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T16:38:05.0791959' AS DateTime2), CAST(N'2026-03-30T16:38:07.2350000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-30T03:53:10.0630296' AS DateTime2), CAST(N'2026-03-30T16:38:07.2379498' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (41, 41, 1, 20, CAST(N'2026-03-29T21:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T21:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T16:38:02.8098249' AS DateTime2), CAST(N'2026-03-30T16:38:09.4990000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-30T04:24:26.1246707' AS DateTime2), CAST(N'2026-03-30T16:38:09.4989338' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (42, 42, 61, 16, CAST(N'2026-03-29T21:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T21:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T04:30:48.6231666' AS DateTime2), CAST(N'2026-03-30T16:38:11.6350000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-30T04:30:41.9654837' AS DateTime2), CAST(N'2026-03-30T16:38:11.6360696' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (43, 43, 12, 15, CAST(N'2026-03-29T22:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T22:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T05:22:41.4391778' AS DateTime2), CAST(N'2026-03-30T16:38:13.8620000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-30T05:22:34.5773960' AS DateTime2), CAST(N'2026-03-30T16:38:13.8627797' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (44, 44, 51, 12, CAST(N'2026-03-30T09:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T10:31:00.0000000' AS DateTime2), CAST(N'2026-03-30T16:43:52.3388931' AS DateTime2), CAST(N'2026-03-30T16:43:56.5580000' AS DateTime2), CAST(100000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-30T16:41:09.5678586' AS DateTime2), CAST(N'2026-03-30T16:43:56.5611849' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (45, 45, 1, 20, CAST(N'2026-03-30T18:00:00.0000000' AS DateTime2), CAST(N'2026-03-30T19:31:00.0000000' AS DateTime2), CAST(N'2026-03-31T01:35:11.1832733' AS DateTime2), CAST(N'2026-03-31T01:39:27.5890000' AS DateTime2), CAST(100000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-31T01:34:57.4209121' AS DateTime2), CAST(N'2026-03-31T01:39:27.5926241' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (46, 46, 12, 20, CAST(N'2026-04-01T18:00:00.0000000' AS DateTime2), CAST(N'2026-04-01T20:00:00.0000000' AS DateTime2), CAST(N'2026-03-31T16:00:14.4591630' AS DateTime2), CAST(N'2026-03-31T16:00:16.1730000' AS DateTime2), CAST(100000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-03-31T01:58:05.3765128' AS DateTime2), CAST(N'2026-03-31T16:00:16.1761459' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (47, 47, 61, 19, CAST(N'2026-04-01T06:00:00.0000000' AS DateTime2), CAST(N'2026-04-02T06:00:00.0000000' AS DateTime2), CAST(N'2026-04-01T13:54:42.4282232' AS DateTime2), CAST(N'2026-04-01T13:56:23.6820000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-01T13:54:29.0180889' AS DateTime2), CAST(N'2026-04-01T13:56:23.6813599' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (48, 48, 61, 15, CAST(N'2026-04-01T19:00:00.0000000' AS DateTime2), CAST(N'2026-04-02T19:00:00.0000000' AS DateTime2), CAST(N'2026-04-02T02:13:14.4550642' AS DateTime2), CAST(N'2026-04-02T02:47:40.4350000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-02T02:13:06.3113502' AS DateTime2), CAST(N'2026-04-02T02:47:40.4357153' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (49, 49, 50, 12, CAST(N'2026-04-01T20:00:00.0000000' AS DateTime2), CAST(N'2026-04-02T20:00:00.0000000' AS DateTime2), CAST(N'2026-04-02T03:08:49.6846350' AS DateTime2), CAST(N'2026-04-02T03:09:32.9170000' AS DateTime2), CAST(1200000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-02T03:08:41.5373782' AS DateTime2), CAST(N'2026-04-02T03:09:32.9175547' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (50, 50, 38, 13, CAST(N'2026-04-02T20:00:00.0000000' AS DateTime2), CAST(N'2026-04-03T20:00:00.0000000' AS DateTime2), CAST(N'2026-04-03T03:17:31.4555893' AS DateTime2), CAST(N'2026-04-03T03:20:13.5410000' AS DateTime2), CAST(800000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-03T03:17:16.0233724' AS DateTime2), CAST(N'2026-04-03T03:20:13.5447532' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (51, 51, 31, 17, CAST(N'2026-04-02T20:00:00.0000000' AS DateTime2), CAST(N'2026-04-03T20:00:00.0000000' AS DateTime2), CAST(N'2026-04-03T03:55:02.5807146' AS DateTime2), CAST(N'2026-04-03T03:56:10.3420000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-03T03:54:56.6776453' AS DateTime2), CAST(N'2026-04-03T03:56:10.3458367' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (52, 52, 51, 12, CAST(N'2026-04-02T20:00:00.0000000' AS DateTime2), CAST(N'2026-04-03T20:00:00.0000000' AS DateTime2), CAST(N'2026-04-03T04:00:25.9913068' AS DateTime2), CAST(N'2026-04-03T04:01:08.0420000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-03T04:00:07.9271284' AS DateTime2), CAST(N'2026-04-03T04:01:08.0470687' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (53, 53, 61, 16, CAST(N'2026-04-02T21:00:00.0000000' AS DateTime2), CAST(N'2026-04-03T21:00:00.0000000' AS DateTime2), CAST(N'2026-04-03T04:24:08.4796169' AS DateTime2), CAST(N'2026-04-03T09:17:55.8350000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-03T04:24:05.0728416' AS DateTime2), CAST(N'2026-04-03T09:17:55.8409439' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (54, 54, 1, 14, CAST(N'2026-04-02T21:00:00.0000000' AS DateTime2), CAST(N'2026-04-03T21:00:00.0000000' AS DateTime2), CAST(N'2026-04-03T04:25:52.9703679' AS DateTime2), CAST(N'2026-04-03T07:11:20.9430000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-03T04:25:50.0189208' AS DateTime2), CAST(N'2026-04-03T07:11:20.9492341' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (55, 55, 31, 12, CAST(N'2026-04-03T03:00:00.0000000' AS DateTime2), CAST(N'2026-04-04T03:00:00.0000000' AS DateTime2), CAST(N'2026-04-03T10:44:37.3889331' AS DateTime2), CAST(N'2026-04-04T06:13:07.5420000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-03T10:43:19.7571793' AS DateTime2), CAST(N'2026-04-04T06:13:07.5461546' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (56, 56, 51, 14, CAST(N'2026-04-03T22:00:00.0000000' AS DateTime2), CAST(N'2026-04-04T22:00:00.0000000' AS DateTime2), CAST(N'2026-04-04T05:49:20.9583251' AS DateTime2), CAST(N'2026-04-04T05:50:15.1280000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-04T05:49:16.1106208' AS DateTime2), CAST(N'2026-04-04T05:50:15.1326434' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (57, 57, 61, 19, CAST(N'2026-04-03T22:00:00.0000000' AS DateTime2), CAST(N'2026-04-08T22:00:00.0000000' AS DateTime2), CAST(N'2026-04-04T06:00:05.1950722' AS DateTime2), CAST(N'2026-04-04T06:00:08.8440000' AS DateTime2), CAST(2050000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-04T05:51:32.8957177' AS DateTime2), CAST(N'2026-04-04T06:00:08.8494937' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (58, 58, 41, 16, CAST(N'2026-04-27T23:00:00.0000000' AS DateTime2), CAST(N'2026-04-28T23:00:00.0000000' AS DateTime2), CAST(N'2026-04-04T06:04:46.5684438' AS DateTime2), CAST(N'2026-04-04T06:13:59.9910000' AS DateTime2), CAST(450000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-04T06:03:16.1006266' AS DateTime2), CAST(N'2026-04-04T06:13:59.9946752' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (59, 59, 51, 18, CAST(N'2026-05-08T23:00:00.0000000' AS DateTime2), CAST(N'2026-05-09T23:00:00.0000000' AS DateTime2), CAST(N'2026-04-04T06:10:15.6318253' AS DateTime2), CAST(N'2026-04-04T06:28:02.5660000' AS DateTime2), CAST(400000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-04T06:08:40.7517062' AS DateTime2), CAST(N'2026-04-04T06:28:02.5858395' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (60, 60, 61, 8, CAST(N'2026-04-03T23:00:00.0000000' AS DateTime2), CAST(N'2026-04-08T23:00:00.0000000' AS DateTime2), CAST(N'2026-04-04T06:32:22.0348294' AS DateTime2), CAST(N'2026-04-04T06:33:01.9360000' AS DateTime2), CAST(1750000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-04T06:31:26.4485970' AS DateTime2), CAST(N'2026-04-04T06:33:01.9410271' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (61, 61, 1, 12, CAST(N'2026-04-04T00:00:00.0000000' AS DateTime2), CAST(N'2026-04-05T00:00:00.0000000' AS DateTime2), CAST(N'2026-04-04T07:34:39.6312474' AS DateTime2), CAST(N'2026-04-04T07:34:48.9340000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-04T07:34:32.8714054' AS DateTime2), CAST(N'2026-04-04T07:34:48.9377497' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (62, 62, 61, 14, CAST(N'2026-04-04T02:00:00.0000000' AS DateTime2), CAST(N'2026-04-05T02:00:00.0000000' AS DateTime2), CAST(N'2026-04-04T09:05:55.7736519' AS DateTime2), CAST(N'2026-04-04T09:06:07.0340000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-04T09:05:45.9258550' AS DateTime2), CAST(N'2026-04-04T09:06:07.0451534' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (63, 63, 1, 11, CAST(N'2026-04-28T02:00:00.0000000' AS DateTime2), CAST(N'2026-04-29T02:00:00.0000000' AS DateTime2), CAST(N'2026-04-04T09:10:57.2940470' AS DateTime2), CAST(N'2026-04-04T09:13:23.8560000' AS DateTime2), CAST(450000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-04T09:10:39.3912189' AS DateTime2), CAST(N'2026-04-04T09:13:23.8713139' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (64, 64, 61, 12, CAST(N'2026-04-12T15:00:00.0000000' AS DateTime2), CAST(N'2026-04-13T19:00:00.0000000' AS DateTime2), CAST(N'2026-04-04T15:34:15.7735335' AS DateTime2), CAST(N'2026-04-04T15:36:00.5260000' AS DateTime2), CAST(750000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-04T15:33:24.2832376' AS DateTime2), CAST(N'2026-04-04T15:36:00.5318130' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (65, 65, 62, 11, CAST(N'2026-04-04T15:00:00.0000000' AS DateTime2), CAST(N'2026-04-05T18:00:00.0000000' AS DateTime2), CAST(N'2026-04-04T15:36:07.9583449' AS DateTime2), CAST(N'2026-04-04T15:36:12.6880000' AS DateTime2), CAST(650000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-04T15:34:59.8376002' AS DateTime2), CAST(N'2026-04-04T15:36:12.6892222' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (66, 66, 61, 20, CAST(N'2026-04-05T15:00:00.0000000' AS DateTime2), CAST(N'2026-04-06T16:00:00.0000000' AS DateTime2), CAST(N'2026-04-05T04:21:19.4120711' AS DateTime2), CAST(N'2026-04-05T04:21:45.1100000' AS DateTime2), CAST(650000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-05T04:21:04.9359510' AS DateTime2), CAST(N'2026-04-05T04:21:45.1154653' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (67, 67, 61, 12, CAST(N'2026-04-05T04:00:00.0000000' AS DateTime2), CAST(N'2026-04-06T05:00:00.0000000' AS DateTime2), CAST(N'2026-04-05T04:33:21.5175496' AS DateTime2), CAST(N'2026-04-05T04:33:25.1490000' AS DateTime2), CAST(650000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-05T04:33:11.9003446' AS DateTime2), CAST(N'2026-04-05T04:33:25.1566035' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (68, 68, 62, 11, CAST(N'2026-04-05T04:00:00.0000000' AS DateTime2), CAST(N'2026-04-06T05:00:00.0000000' AS DateTime2), CAST(N'2026-04-05T04:35:28.9033337' AS DateTime2), CAST(N'2026-04-05T04:35:32.5090000' AS DateTime2), CAST(650000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-05T04:34:56.5406147' AS DateTime2), CAST(N'2026-04-05T04:35:32.5147528' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (69, 69, 63, 17, CAST(N'2026-04-15T04:00:00.0000000' AS DateTime2), CAST(N'2026-04-16T04:00:00.0000000' AS DateTime2), CAST(N'2026-04-05T04:38:33.6206554' AS DateTime2), CAST(N'2026-04-05T04:38:53.4050000' AS DateTime2), CAST(475000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-05T04:38:18.9463565' AS DateTime2), CAST(N'2026-04-05T04:38:53.4091306' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (70, 70, 64, 20, CAST(N'2026-04-05T04:00:00.0000000' AS DateTime2), CAST(N'2026-04-06T05:00:00.0000000' AS DateTime2), CAST(N'2026-04-05T04:42:24.2162507' AS DateTime2), CAST(N'2026-04-05T04:42:52.2790000' AS DateTime2), CAST(650000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-05T04:42:17.9471075' AS DateTime2), CAST(N'2026-04-05T04:42:52.2830323' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (71, 71, 65, 13, CAST(N'2026-04-05T04:00:00.0000000' AS DateTime2), CAST(N'2026-04-06T05:00:00.0000000' AS DateTime2), CAST(N'2026-04-05T04:48:29.7496324' AS DateTime2), CAST(N'2026-04-05T04:48:39.2220000' AS DateTime2), CAST(650000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-05T04:48:18.7251546' AS DateTime2), CAST(N'2026-04-05T04:48:39.2267326' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (72, 72, 61, 17, CAST(N'2026-04-22T04:00:00.0000000' AS DateTime2), CAST(N'2026-04-23T05:00:00.0000000' AS DateTime2), CAST(N'2026-04-05T05:44:26.6356247' AS DateTime2), CAST(N'2026-04-05T05:44:29.7250000' AS DateTime2), CAST(585000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-05T05:44:10.3383168' AS DateTime2), CAST(N'2026-04-05T05:44:29.7328555' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (73, 73, 61, 14, CAST(N'2026-04-22T05:00:00.0000000' AS DateTime2), CAST(N'2026-04-23T06:00:00.0000000' AS DateTime2), CAST(N'2026-04-05T05:48:29.6899630' AS DateTime2), CAST(N'2026-04-05T05:49:01.4950000' AS DateTime2), CAST(585000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-05T05:48:15.6375409' AS DateTime2), CAST(N'2026-04-05T05:49:01.4978953' AS DateTime2))
GO
INSERT [dbo].[booking_details] ([id], [booking_group_id], [room_id], [customer_id], [checkin_date], [checkout_date], [actual_checkin], [actual_checkout], [room_rate], [number_of_guests], [adult_count], [child_count], [status], [special_requests], [version], [is_deleted], [created_at], [updated_at]) VALUES (74, 74, 61, 8, CAST(N'2026-04-05T05:00:00.0000000' AS DateTime2), CAST(N'2026-04-06T05:00:00.0000000' AS DateTime2), CAST(N'2026-04-05T05:55:43.6617531' AS DateTime2), CAST(N'2026-04-05T05:56:12.8850000' AS DateTime2), CAST(500000.00 AS Decimal(15, 2)), 1, 1, 0, 3, NULL, 0, 0, CAST(N'2026-04-05T05:55:38.2838705' AS DateTime2), CAST(N'2026-04-05T05:56:12.8881326' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[booking_details] OFF
GO
SET IDENTITY_INSERT [dbo].[booking_groups] ON 
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (7, 1, N'BK-1774670659435', 6, 4, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-28T04:04:19.4566820' AS DateTime2), CAST(N'2026-03-28T08:19:18.5432044' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (8, 1, N'BK-1774685458592', 13, 4, CAST(1000000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-28T08:10:58.6120920' AS DateTime2), CAST(N'2026-03-28T08:14:29.3960458' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (9, 1, N'BK-1774687211754', 17, 4, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-28T08:40:11.7588595' AS DateTime2), CAST(N'2026-03-28T08:41:45.6642448' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (10, 1, N'BK-1774710415096', 10, 4, CAST(520000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-28T15:06:55.1264971' AS DateTime2), CAST(N'2026-03-28T16:49:18.7600549' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (11, 1, N'BK-1774710445805', 14, 4, CAST(820000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-28T15:07:25.8108208' AS DateTime2), CAST(N'2026-03-28T15:36:23.4897460' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (12, 10, N'BK-1774715729745', 14, 4, CAST(550000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-28T16:35:29.7534036' AS DateTime2), CAST(N'2026-03-29T07:15:41.2040546' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (13, 7, N'BK-1774716650513', 19, 4, CAST(1200000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-28T16:50:50.5175619' AS DateTime2), CAST(N'2026-03-29T04:25:37.0926990' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (14, 10, N'BK-1774768139203', 19, 4, CAST(1200000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T07:08:59.2091615' AS DateTime2), CAST(N'2026-03-29T07:09:35.3889769' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (15, 1, N'BK-1774768622964', 16, 4, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T07:17:02.9693237' AS DateTime2), CAST(N'2026-03-29T08:46:45.1134441' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (16, 1, N'BK-1774770757963', 8, 4, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T07:52:37.9691136' AS DateTime2), CAST(N'2026-03-29T08:24:24.0835862' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (17, 1, N'BK-1774771071837', 15, 4, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T07:57:51.8515678' AS DateTime2), CAST(N'2026-03-29T07:59:49.1180725' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (18, 1, N'BK-1774771630747', 19, 4, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T08:07:10.7512718' AS DateTime2), CAST(N'2026-03-29T08:09:53.6807437' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (19, 1, N'BK-1774771903573', 11, 4, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T08:11:43.5766998' AS DateTime2), CAST(N'2026-03-29T08:12:37.7772720' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (20, 1, N'BK-1774772461448', 14, 4, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T08:21:01.4547244' AS DateTime2), CAST(N'2026-03-29T08:46:36.9501499' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (21, 1, N'BK-1774772738697', 14, 4, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T08:25:38.7014536' AS DateTime2), CAST(N'2026-03-29T08:46:35.0815519' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (22, 1, N'BK-1774773126603', 12, 4, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T08:32:06.6097594' AS DateTime2), CAST(N'2026-03-29T08:46:33.3418201' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (23, 1, N'BK-1774773642078', 16, 4, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T08:40:42.0850002' AS DateTime2), CAST(N'2026-03-29T08:46:31.6316761' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (24, 1, N'BK-1774773788870', 13, 4, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T08:43:08.8768981' AS DateTime2), CAST(N'2026-03-29T08:46:29.6423449' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (25, 1, N'BK-1774773958874', 10, 4, CAST(350000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T08:45:58.8793915' AS DateTime2), CAST(N'2026-03-29T08:46:26.9172737' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (26, 1, N'BK-1774777466358', 10, 4, CAST(2000000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T09:44:26.3628753' AS DateTime2), CAST(N'2026-03-29T09:44:50.7262069' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (27, 1, N'BK-1774778666850', 20, 4, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T10:04:26.8564771' AS DateTime2), CAST(N'2026-03-29T10:10:07.2684369' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (28, 1, N'BK-1774779028923', 20, 4, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T10:10:28.9259498' AS DateTime2), CAST(N'2026-03-29T10:12:31.0874540' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (29, 1, N'BK-1774779171905', 13, 4, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T10:12:51.9076649' AS DateTime2), CAST(N'2026-03-29T10:23:24.3785389' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (30, 1, N'BK-1774779827502', 16, 4, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T10:23:47.5063676' AS DateTime2), CAST(N'2026-03-29T14:03:05.8837698' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (31, 1, N'BK-1774779966794', 19, 4, CAST(2000000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T10:26:06.8005554' AS DateTime2), CAST(N'2026-03-29T14:03:04.1370220' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (32, 1, N'BK-1774780274940', 14, 4, CAST(2000000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T10:31:14.9473913' AS DateTime2), CAST(N'2026-03-29T14:03:01.7595253' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (33, 1, N'BK-1774780344438', 10, 4, CAST(2040000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T10:32:24.4418016' AS DateTime2), CAST(N'2026-03-29T14:01:57.0057990' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (34, 1, N'BK-1774780795267', 10, 4, CAST(565000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T10:39:55.2732806' AS DateTime2), CAST(N'2026-03-29T10:42:17.7506702' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (35, 8, N'BK-1774792792261', 14, 4, CAST(450000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T13:59:52.2725167' AS DateTime2), CAST(N'2026-03-29T15:25:28.1182085' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (36, 8, N'BK-1774797544898', 16, 4, CAST(565000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T15:19:04.9057963' AS DateTime2), CAST(N'2026-03-29T15:20:11.7999843' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (37, 9, N'BK-1774797909952', 14, 4, CAST(2415000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T15:25:09.9562523' AS DateTime2), CAST(N'2026-03-29T17:09:16.4193323' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (38, 9, N'BK-1774799281240', 10, 4, CAST(115000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-29T15:48:01.2498832' AS DateTime2), CAST(N'2026-03-29T15:50:49.3077324' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (39, 1, N'BK-1774840444545', 20, 4, CAST(515000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-30T03:14:04.5497102' AS DateTime2), CAST(N'2026-03-30T04:47:31.6932977' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (40, 8, N'BK-1774842790041', 7, 4, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-30T03:53:10.0586818' AS DateTime2), CAST(N'2026-03-30T16:38:32.6525960' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (41, 1, N'BK-1774844666116', 20, 4, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-30T04:24:26.1215789' AS DateTime2), CAST(N'2026-03-30T16:38:27.7501764' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (42, 10, N'BK-1774845041958', 16, 4, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-30T04:30:41.9624796' AS DateTime2), CAST(N'2026-03-30T16:38:24.6868738' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (43, 1, N'BK-1774848154571', 15, 4, CAST(550000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-30T05:22:34.5753200' AS DateTime2), CAST(N'2026-03-30T16:38:16.4977591' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (44, 9, N'BK-1774888869554', 12, 4, CAST(100000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-30T16:41:09.5630243' AS DateTime2), CAST(N'2026-03-31T01:45:09.5056268' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (45, 1, N'BK-1774920897404', 20, 4, CAST(125000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-31T01:34:57.4143287' AS DateTime2), CAST(N'2026-03-31T01:44:32.2004092' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (46, 1, N'BK-1774922285366', 20, 4, CAST(100000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-03-31T01:58:05.3715928' AS DateTime2), CAST(N'2026-03-31T16:00:20.2677524' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (47, 10, N'BK-1775051669011', 19, 4, CAST(520000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-01T13:54:29.0148813' AS DateTime2), CAST(N'2026-04-01T13:56:36.8879740' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (48, 10, N'BK-1775095986292', 15, 4, CAST(535000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-02T02:13:06.3056706' AS DateTime2), CAST(N'2026-04-02T02:47:44.1644655' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (49, 8, N'BK-1775099321530', 12, 4, CAST(1215000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-02T03:08:41.5327944' AS DateTime2), CAST(N'2026-04-02T03:09:39.6310627' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (50, 7, N'BK-1775186236009', 13, 4, CAST(815000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-03T03:17:16.0193700' AS DateTime2), CAST(N'2026-04-03T03:20:16.2330189' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (51, 7, N'BK-1775188496657', 17, 4, CAST(2735000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-03T03:54:56.6621691' AS DateTime2), CAST(N'2026-04-03T03:56:12.6730568' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (52, 9, N'BK-1775188807913', 12, 4, CAST(835000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-03T04:00:07.9225547' AS DateTime2), CAST(N'2026-04-03T04:01:10.6332586' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (53, 10, N'BK-1775190245061', 16, 4, CAST(560000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-03T04:24:05.0673777' AS DateTime2), CAST(N'2026-04-03T09:18:04.3575142' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (54, 1, N'BK-1775190350012', 14, 4, CAST(830000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-03T04:25:50.0155798' AS DateTime2), CAST(N'2026-04-03T07:11:24.1120278' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (55, 7, N'BK-1775212999738', 12, 4, CAST(515000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-03T10:43:19.7423834' AS DateTime2), CAST(N'2026-04-04T06:13:16.4857261' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (56, 9, N'BK-1775281756082', 14, 4, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-04T05:49:16.0971461' AS DateTime2), CAST(N'2026-04-04T05:50:18.7432178' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (57, 10, N'BK-1775281892880', 19, 4, CAST(2050000.00 AS Decimal(15, 2)), CAST(450000.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-04T05:51:32.8898191' AS DateTime2), CAST(N'2026-04-04T06:00:14.6604296' AS DateTime2), N'Phòng 101: 3 đêm × giảm 30%')
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (58, 8, N'BK-1775282596091', 16, 4, CAST(465000.00 AS Decimal(15, 2)), CAST(50000.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-04T06:03:16.0969490' AS DateTime2), CAST(N'2026-04-04T06:14:23.0753788' AS DateTime2), N'Phòng 101: Early Bird 10% (đặt trước 23 ngày)')
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (59, 9, N'BK-1775282920739', 18, 4, CAST(415000.00 AS Decimal(15, 2)), CAST(100000.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-04T06:08:40.7468943' AS DateTime2), CAST(N'2026-04-04T06:28:05.9082698' AS DateTime2), N'Phòng 101: Early Bird 20% (đặt trước 34 ngày)')
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (60, 10, N'BK-1775284286429', 8, 4, CAST(1770000.00 AS Decimal(15, 2)), CAST(750000.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-04T06:31:26.4345746' AS DateTime2), CAST(N'2026-04-04T06:33:35.7608933' AS DateTime2), N'Phòng 101: Ở 5 đêm – Giảm 30% tổng tiền phòng')
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (61, 1, N'BK-1775288072846', 12, 4, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-04T07:34:32.8682521' AS DateTime2), CAST(N'2026-04-04T07:44:39.3035509' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (62, 10, N'BK-1775293545881', 14, 4, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-04T09:05:45.9091137' AS DateTime2), CAST(N'2026-04-04T09:06:21.6431527' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (63, 1, N'BK-1775293839378', 11, 4, CAST(750000.00 AS Decimal(15, 2)), CAST(50000.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-04T09:10:39.3866855' AS DateTime2), CAST(N'2026-04-04T09:13:37.7470417' AS DateTime2), N'Phòng 101: Early Bird 10% (đặt trước 23 ngày)')
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (64, 10, N'BK-1775316804263', 12, 4, CAST(750000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-04T15:33:24.2770889' AS DateTime2), CAST(N'2026-04-04T15:36:18.4302794' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (65, 10, N'BK-1775316899824', 11, 4, CAST(650000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-04T15:34:59.8337637' AS DateTime2), CAST(N'2026-04-04T15:36:15.7498295' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (66, 10, N'BK-1775362864920', 20, 4, CAST(650000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-05T04:21:04.9297973' AS DateTime2), CAST(N'2026-04-05T04:21:50.5503916' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (67, 10, N'BK-1775363591882', 12, 4, CAST(650000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-05T04:33:11.8865521' AS DateTime2), CAST(N'2026-04-05T04:33:35.1630854' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (68, 10, N'BK-1775363696522', 11, 4, CAST(650000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-05T04:34:56.5264822' AS DateTime2), CAST(N'2026-04-05T04:46:58.2809211' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (69, 10, N'BK-1775363898937', 17, 4, CAST(475000.00 AS Decimal(15, 2)), CAST(25000.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-05T04:38:18.9429784' AS DateTime2), CAST(N'2026-04-05T04:39:04.6911611' AS DateTime2), N'Phòng 201: Early Bird 5% (đặt trước 9 ngày)')
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (70, 10, N'BK-1775364137934', 20, 4, CAST(650000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-05T04:42:17.9432786' AS DateTime2), CAST(N'2026-04-05T04:42:58.4807627' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (71, 10, N'BK-1775364498718', 13, 4, CAST(650000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-05T04:48:18.7221979' AS DateTime2), CAST(N'2026-04-05T04:48:43.7266131' AS DateTime2), NULL)
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (72, 10, N'BK-1775367850316', 17, 4, CAST(585000.00 AS Decimal(15, 2)), CAST(65000.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-05T05:44:10.3321058' AS DateTime2), CAST(N'2026-04-05T05:44:41.0500621' AS DateTime2), N'Phòng 101: Early Bird 10% (đặt trước 16 ngày)')
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (73, 10, N'BK-1775368095625', 14, 4, CAST(605000.00 AS Decimal(15, 2)), CAST(65000.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-05T05:48:15.6314611' AS DateTime2), CAST(N'2026-04-05T05:49:03.9019177' AS DateTime2), N'Phòng 101: Early Bird 10% (đặt trước 16 ngày)')
GO
INSERT [dbo].[booking_groups] ([id], [branch_id], [booking_no], [primary_customer_id], [status], [total_amount], [discount_amount], [notes], [cancelled_at], [cancel_reason], [is_deleted], [created_at], [updated_at], [discount_note]) VALUES (74, 10, N'BK-1775368538266', 8, 4, CAST(520000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), NULL, NULL, NULL, 0, CAST(N'2026-04-05T05:55:38.2692019' AS DateTime2), CAST(N'2026-04-05T05:56:17.4504074' AS DateTime2), NULL)
GO
SET IDENTITY_INSERT [dbo].[booking_groups] OFF
GO
SET IDENTITY_INSERT [dbo].[branches] ON 
GO
INSERT [dbo].[branches] ([id], [code], [name], [address], [phone], [star_rating], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (1, N'CN01', N'Sao Việt Quảng Ngãi', N'123 Hùng Vương, Quảng Ngãi', NULL, 4, 1, 0, CAST(N'2026-03-28T03:25:07.8584007' AS DateTime2), CAST(N'2026-03-28T03:25:07.8584007' AS DateTime2))
GO
INSERT [dbo].[branches] ([id], [code], [name], [address], [phone], [star_rating], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (7, N'CN02', N'Sao Việt - Quận 7', N'456 Nguyễn Lương Bằng, Quận 7, TP.HCM', NULL, 4, 1, 0, CAST(N'2026-03-28T23:04:46.3066667' AS DateTime2), CAST(N'2026-03-28T16:04:46.3093640' AS DateTime2))
GO
INSERT [dbo].[branches] ([id], [code], [name], [address], [phone], [star_rating], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (8, N'CN03', N'Sao Việt - Đà Lạt', N'789 Trần Hưng Đạo, Đà Lạt', NULL, 5, 1, 0, CAST(N'2026-03-28T23:04:46.3066667' AS DateTime2), CAST(N'2026-03-28T16:04:46.3105352' AS DateTime2))
GO
INSERT [dbo].[branches] ([id], [code], [name], [address], [phone], [star_rating], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (9, N'CN04', N'Sao Việt - Vũng Tàu', N'101 Thùy Vân, Vũng Tàu', NULL, 4, 1, 0, CAST(N'2026-03-28T23:04:46.3066667' AS DateTime2), CAST(N'2026-03-28T16:04:46.3105352' AS DateTime2))
GO
INSERT [dbo].[branches] ([id], [code], [name], [address], [phone], [star_rating], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (10, N'CN05', N'Sao Việt - Hà Nội', N'202 Lý Thường Kiệt, Hà Nội', NULL, 5, 1, 0, CAST(N'2026-03-28T23:04:46.3066667' AS DateTime2), CAST(N'2026-03-28T16:04:46.3109430' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[branches] OFF
GO
SET IDENTITY_INSERT [dbo].[customers] ON 
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (6, N'Nguyễn Văn A', 0, N'123456789', N'Việt Nam', N'0905123456', NULL, NULL, NULL, 0, 0, CAST(N'2026-03-28T03:24:30.4895108' AS DateTime2), CAST(N'2026-03-28T03:24:30.4895108' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (7, N'Trần Thị B', 1, N'987654321', N'Việt Nam', N'0914654321', NULL, NULL, NULL, 1, 0, CAST(N'2026-03-28T03:24:30.4895108' AS DateTime2), CAST(N'2026-03-28T03:24:30.4895108' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (8, N'John Smith', 0, N'A1234567', N'USA', N'0123456789', NULL, NULL, NULL, 0, 0, CAST(N'2026-03-28T03:24:30.4895108' AS DateTime2), CAST(N'2026-03-28T03:24:30.4895108' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (9, N'Duy Kha', 0, N'012345678909', N'Việt Nam', N'0376985991', NULL, NULL, NULL, 0, 0, CAST(N'2026-03-28T07:46:36.5206426' AS DateTime2), CAST(N'2026-03-28T07:46:36.5206426' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (10, N'Nguyễn Văn A', 0, N'012345678001', N'Việt Nam', N'0901234561', N'vana@gmail.com', NULL, NULL, 0, 0, CAST(N'2026-03-28T15:00:22.5866667' AS DateTime2), CAST(N'2026-03-28T08:00:22.5896974' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (11, N'Trần Thị B', 1, N'012345678002', N'Việt Nam', N'0901234562', N'thib@gmail.com', NULL, NULL, 1, 0, CAST(N'2026-03-28T15:00:22.5866667' AS DateTime2), CAST(N'2026-03-28T08:00:22.5896974' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (12, N'Lê Văn C', 0, N'012345678003', N'Việt Nam', N'0901234563', N'vanc@gmail.com', NULL, NULL, 0, 0, CAST(N'2026-03-28T15:00:22.5866667' AS DateTime2), CAST(N'2026-03-28T08:00:22.5896974' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (13, N'Phạm Minh D', 0, N'012345678004', N'Việt Nam', N'0901234564', N'minhd@gmail.com', NULL, NULL, 2, 0, CAST(N'2026-03-28T15:00:22.5866667' AS DateTime2), CAST(N'2026-03-28T08:00:22.5896974' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (14, N'Hoàng Lan E', 1, N'012345678005', N'Việt Nam', N'0901234565', N'lane@gmail.com', NULL, NULL, 0, 0, CAST(N'2026-03-28T15:00:22.5866667' AS DateTime2), CAST(N'2026-03-28T08:00:22.5896974' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (15, N'Đỗ Hùng F', 0, N'012345678006', N'Việt Nam', N'0901234566', N'hungf@gmail.com', NULL, NULL, 1, 0, CAST(N'2026-03-28T15:00:22.5866667' AS DateTime2), CAST(N'2026-03-28T08:00:22.5896974' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (16, N'Bùi Mai G', 1, N'012345678007', N'Việt Nam', N'0901234567', N'maig@gmail.com', NULL, NULL, 0, 0, CAST(N'2026-03-28T15:00:22.5866667' AS DateTime2), CAST(N'2026-03-28T08:00:22.5896974' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (17, N'Ngô Tuấn H', 0, N'012345678008', N'Việt Nam', N'0901234568', N'tuanh@gmail.com', NULL, NULL, 0, 0, CAST(N'2026-03-28T15:00:22.5866667' AS DateTime2), CAST(N'2026-03-28T08:00:22.5896974' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (18, N'Vũ Quỳnh O', 1, N'012345678009', N'Việt Nam', N'0901234569', N'quynh@gmail.com', NULL, NULL, 1, 0, CAST(N'2026-03-28T15:00:22.5866667' AS DateTime2), CAST(N'2026-03-29T14:11:20.3551760' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (19, N'Đặng Nam K', 0, N'012345678010', N'Việt Nam', N'0901234570', N'namk@gmail.com', NULL, NULL, 0, 0, CAST(N'2026-03-28T15:00:22.5866667' AS DateTime2), CAST(N'2026-03-28T08:00:22.5896974' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (20, N'Thanh Hờ', 0, N'098675345745', N'Việt Nam', N'0901654661', N'D07@gmail.com', CAST(N'1999-03-18' AS Date), N'an lợi', 0, 0, CAST(N'2026-03-29T09:59:10.8951932' AS DateTime2), CAST(N'2026-03-29T10:03:21.9530684' AS DateTime2))
GO
INSERT [dbo].[customers] ([id], [full_name], [gender], [id_card], [nationality], [phone_number], [email], [date_of_birth], [address], [customer_type], [is_deleted], [created_at], [updated_at]) VALUES (22, N'hjbahf', 0, N'01234565432', N'Việt Nam', N'0847564644', N'qkfbh1@gmail.com', CAST(N'2004-09-02' AS Date), N'jhadsfhs', 0, 0, CAST(N'2026-04-05T05:54:03.1844319' AS DateTime2), CAST(N'2026-04-05T05:54:03.1844319' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[customers] OFF
GO
SET IDENTITY_INSERT [dbo].[discount_rules] ON 
GO
INSERT [dbo].[discount_rules] ([id], [branch_id], [type], [name], [days_before], [discount_pct], [min_nights], [free_nights], [night_discount_pct], [is_active], [created_at], [updated_at]) VALUES (1, NULL, N'EARLY_BIRD', N'Đặt sớm 15 ngày – Giảm 10%', 15, CAST(10.00 AS Decimal(5, 2)), NULL, NULL, NULL, 1, CAST(N'2026-04-04T03:41:04.2900569' AS DateTime2), CAST(N'2026-04-04T03:41:04.2900569' AS DateTime2))
GO
INSERT [dbo].[discount_rules] ([id], [branch_id], [type], [name], [days_before], [discount_pct], [min_nights], [free_nights], [night_discount_pct], [is_active], [created_at], [updated_at]) VALUES (2, NULL, N'EARLY_BIRD', N'Đặt sớm 30 ngày – Giảm 20%', 30, CAST(20.00 AS Decimal(5, 2)), NULL, NULL, NULL, 1, CAST(N'2026-04-04T03:41:04.2920029' AS DateTime2), CAST(N'2026-04-04T14:37:46.0245035' AS DateTime2))
GO
INSERT [dbo].[discount_rules] ([id], [branch_id], [type], [name], [days_before], [discount_pct], [min_nights], [free_nights], [night_discount_pct], [is_active], [created_at], [updated_at]) VALUES (3, NULL, N'STAY_LONGER', N'Ở 3 đêm – Giảm 30% từ đêm thứ 3', NULL, NULL, 3, NULL, CAST(30.00 AS Decimal(5, 2)), 1, CAST(N'2026-04-04T03:41:04.2922318' AS DateTime2), CAST(N'2026-04-04T03:41:04.2922318' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[discount_rules] OFF
GO
SET IDENTITY_INSERT [dbo].[employees] ON 
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (1, 1, N'NV001', N'Phạm Duy Kha', NULL, NULL, 1, 0, CAST(N'2026-03-28T03:25:07.8600144' AS DateTime2), CAST(N'2026-04-03T08:52:29.7945429' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (32, 1, N'NV002', N'Nguyễn Thị A', N'0956473865', N'letan02@gmail.com', 1, 0, CAST(N'2026-04-03T07:45:53.0288536' AS DateTime2), CAST(N'2026-04-03T07:45:53.0288536' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (33, 7, N'NV003', N'Nguyễn Thị B', N'0987876543', N'letan03@gmail.com', 1, 0, CAST(N'2026-04-03T07:57:35.4053542' AS DateTime2), CAST(N'2026-04-03T07:57:35.4053542' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (34, 8, N'NV004', N'Nguyễn Thị C', N'0875643523', N'letan04@gmail.com', 1, 0, CAST(N'2026-04-03T08:00:18.5418211' AS DateTime2), CAST(N'2026-04-03T08:00:18.5418211' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (35, 9, N'NV005', N'Nguyễn Thị D', N'0976545362', N'letan05@gmail.com', 1, 0, CAST(N'2026-04-03T08:52:04.8477278' AS DateTime2), CAST(N'2026-04-03T08:52:04.8477278' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (36, 10, N'NV006', N'Nguyễn Thị E', N'0976536583', N'letan06@gmail.com', 1, 0, CAST(N'2026-04-03T08:53:26.4420354' AS DateTime2), CAST(N'2026-04-03T08:53:26.4420354' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (37, 10, N'NV007', N'Phạm Văn A', N'0976512864', N'buongphong07@gmail.com', 1, 0, CAST(N'2026-04-03T08:55:14.3694391' AS DateTime2), CAST(N'2026-04-03T08:55:14.3694391' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (38, 1, N'NV008', N'Phạm Văn B', N'0976513764', N'buongphong08@gmail.com', 1, 0, CAST(N'2026-04-03T08:56:22.3129573' AS DateTime2), CAST(N'2026-04-03T08:56:22.3129573' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (39, 7, N'NV009', N'Phạm Văn C', N'0976513764', N'buongphong09@gmail.com', 1, 0, CAST(N'2026-04-03T08:57:01.1401888' AS DateTime2), CAST(N'2026-04-03T08:57:01.1401888' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (40, 8, N'NV010', N'Phạm Văn D', N'0976519843', N'buongphong10@gmail.com', 1, 0, CAST(N'2026-04-03T08:57:43.2500041' AS DateTime2), CAST(N'2026-04-03T08:57:43.2500041' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (41, 9, N'NV011', N'Phạm Văn E', N'0976511261', N'buongphong11@gmail.com', 1, 0, CAST(N'2026-04-03T08:58:28.9849243' AS DateTime2), CAST(N'2026-04-03T08:58:28.9849243' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (42, 1, N'NV012', N'Văn Thị A', N'0976511211', N'ketoan12@gmail.com', 1, 0, CAST(N'2026-04-03T09:01:21.0545474' AS DateTime2), CAST(N'2026-04-03T09:03:00.2486965' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (43, 7, N'NV013', N'Văn Thị B', N'0976510982', N'ketoan13@gmail.com', 1, 0, CAST(N'2026-04-03T09:02:29.8761747' AS DateTime2), CAST(N'2026-04-03T09:02:29.8761747' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (44, 8, N'NV014', N'Văn Thị C', N'0976510982', N'ketoan14@gmail.com', 1, 0, CAST(N'2026-04-03T09:03:46.8855667' AS DateTime2), CAST(N'2026-04-03T09:03:46.8855667' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (45, 9, N'NV015', N'Văn Thị D', N'0976510099', N'ketoan15@gmail.com', 1, 0, CAST(N'2026-04-03T09:04:20.6926198' AS DateTime2), CAST(N'2026-04-03T09:04:20.6926198' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (46, 10, N'NV016', N'Văn Thị E', N'0976512277', N'ketoan16@gmail.com', 1, 0, CAST(N'2026-04-03T09:05:00.4693440' AS DateTime2), CAST(N'2026-04-03T09:11:38.2669658' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (47, 1, N'NV017', N'Trần Văn A', N'0976512244', N'quanli17@gmail.com', 1, 0, CAST(N'2026-04-03T09:06:15.8972126' AS DateTime2), CAST(N'2026-04-03T09:06:15.8972126' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (48, 7, N'NV018', N'Trần Văn B', N'0976577875', N'quanli18@gmail.com', 1, 0, CAST(N'2026-04-03T09:07:41.7204107' AS DateTime2), CAST(N'2026-04-03T09:07:41.7204107' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (49, 8, N'NV019', N'Trần Văn C', N'0976522138', N'quanli19@gmail.com', 1, 0, CAST(N'2026-04-03T09:08:36.6918847' AS DateTime2), CAST(N'2026-04-03T09:08:36.6918847' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (50, 9, N'NV020', N'Trần Văn D', N'0976599853', N'quanli20@gmail.com', 1, 0, CAST(N'2026-04-03T09:09:07.5436288' AS DateTime2), CAST(N'2026-04-03T09:09:07.5436288' AS DateTime2))
GO
INSERT [dbo].[employees] ([id], [branch_id], [employee_no], [full_name], [phone], [email], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (51, 10, N'NV021', N'Trần Văn E', N'0976512099', N'quanli21@gmail.com', 1, 0, CAST(N'2026-04-03T09:09:36.7196076' AS DateTime2), CAST(N'2026-04-03T09:09:36.7196076' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[employees] OFF
GO
SET IDENTITY_INSERT [dbo].[invoices] ON 
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (2, 1, N'INV-1774685669397', 8, CAST(1000000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(1000000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-28T08:14:29.4104199' AS DateTime2), CAST(N'2026-03-28T08:14:29.4360131' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (3, 1, N'INV-1774685958546', 7, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(500000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-28T08:19:18.5495230' AS DateTime2), CAST(N'2026-03-28T08:19:18.6200593' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (4, 1, N'INV-1774687305664', 9, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(500000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-28T08:41:45.6676317' AS DateTime2), CAST(N'2026-03-28T08:41:45.6886110' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (5, 1, N'INV-1774712183487', 11, CAST(820000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(820000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-28T15:36:23.4942357' AS DateTime2), CAST(N'2026-03-28T15:36:23.5247203' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (6, 1, N'INV-1774716558759', 10, CAST(520000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(520000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-28T16:49:18.7628733' AS DateTime2), CAST(N'2026-03-28T16:49:18.7821934' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (7, 7, N'INV-1774758337093', 13, CAST(1200000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(1200000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T04:25:37.0957100' AS DateTime2), CAST(N'2026-03-29T04:25:37.1228097' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (8, 10, N'INV-1774768175389', 14, CAST(1200000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(1200000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T07:09:35.3923477' AS DateTime2), CAST(N'2026-03-29T07:09:35.4122704' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (9, 10, N'INV-1774768541204', 12, CAST(550000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(550000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T07:15:41.2065650' AS DateTime2), CAST(N'2026-03-29T07:15:41.2243063' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (10, 1, N'INV-1774771189118', 17, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(300000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T07:59:49.1215186' AS DateTime2), CAST(N'2026-03-29T07:59:49.1419755' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (11, 1, N'INV-1774771793681', 18, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(300000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T08:09:53.6843730' AS DateTime2), CAST(N'2026-03-29T08:09:53.7031087' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (12, 1, N'INV-1774771957777', 19, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(300000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T08:12:37.7804109' AS DateTime2), CAST(N'2026-03-29T08:12:37.8005452' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (13, 1, N'INV-1774772664083', 16, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(500000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T08:24:24.0869437' AS DateTime2), CAST(N'2026-03-29T08:24:24.1060822' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (14, 1, N'INV-1774773986917', 25, CAST(350000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(350000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T08:46:26.9216320' AS DateTime2), CAST(N'2026-03-29T08:46:26.9416803' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (15, 1, N'INV-1774773989642', 24, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(300000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T08:46:29.6436087' AS DateTime2), CAST(N'2026-03-29T08:46:29.6446264' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (16, 1, N'INV-1774773991631', 23, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(300000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T08:46:31.6316761' AS DateTime2), CAST(N'2026-03-29T08:46:31.6340618' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (17, 1, N'INV-1774773993342', 22, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(300000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T08:46:33.3418201' AS DateTime2), CAST(N'2026-03-29T08:46:33.3428639' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (18, 1, N'INV-1774773995082', 21, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(300000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T08:46:35.0815519' AS DateTime2), CAST(N'2026-03-29T08:46:35.0837955' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (19, 1, N'INV-1774773996951', 20, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(300000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T08:46:36.9516090' AS DateTime2), CAST(N'2026-03-29T08:46:36.9542465' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (20, 1, N'INV-1774774005114', 15, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(500000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T08:46:45.1144580' AS DateTime2), CAST(N'2026-03-29T08:46:45.1154723' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (21, 1, N'INV-1774777490728', 26, CAST(2000000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(2000000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T09:44:50.7295244' AS DateTime2), CAST(N'2026-03-29T09:44:50.7512590' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (22, 1, N'INV-1774779007269', 27, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(300000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T10:10:07.2718047' AS DateTime2), CAST(N'2026-03-29T10:10:07.3032983' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (23, 1, N'INV-1774779151088', 28, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(300000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T10:12:31.0904174' AS DateTime2), CAST(N'2026-03-29T10:12:31.1121159' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (24, 1, N'INV-1774779804379', 29, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(300000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T10:23:24.3834536' AS DateTime2), CAST(N'2026-03-29T10:23:24.4099474' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (25, 1, N'INV-1774780937751', 34, CAST(565000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(565000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T10:42:17.7553272' AS DateTime2), CAST(N'2026-03-29T10:42:17.7812730' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (26, 1, N'INV-1774792917000', 33, CAST(2040000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(2040000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T14:01:57.0095085' AS DateTime2), CAST(N'2026-03-29T14:01:57.0336258' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (27, 1, N'INV-1774792981757', 32, CAST(2000000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(2000000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T14:03:01.7627707' AS DateTime2), CAST(N'2026-03-29T14:03:01.7860265' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (28, 1, N'INV-1774792984133', 31, CAST(2000000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(2000000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T14:03:04.1380216' AS DateTime2), CAST(N'2026-03-29T14:03:04.1390793' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (29, 1, N'INV-1774792985880', 30, CAST(300000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(300000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T14:03:05.8850492' AS DateTime2), CAST(N'2026-03-29T14:03:05.8860466' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (30, 8, N'INV-1774797611797', 36, CAST(565000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(565000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T15:20:11.8030004' AS DateTime2), CAST(N'2026-03-29T15:20:11.8386265' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (31, 8, N'INV-1774797928116', 35, CAST(450000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(450000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T15:25:28.1214914' AS DateTime2), CAST(N'2026-03-29T15:25:28.1472364' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (32, 9, N'INV-1774799449306', 38, CAST(115000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(115000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T15:50:49.3222929' AS DateTime2), CAST(N'2026-03-29T15:50:49.3492630' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (33, 9, N'INV-1774804156419', 37, CAST(2415000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(2415000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-29T17:09:16.4226859' AS DateTime2), CAST(N'2026-03-29T17:09:16.4466227' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (34, 1, N'INV-1774846051693', 39, CAST(515000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(515000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-30T04:47:31.6975924' AS DateTime2), CAST(N'2026-03-30T04:47:31.7577489' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (35, 1, N'INV-1774888696497', 43, CAST(550000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(550000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-30T16:38:16.4998646' AS DateTime2), CAST(N'2026-03-30T16:38:16.5390514' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (36, 10, N'INV-1774888704687', 42, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(500000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-30T16:38:24.6906896' AS DateTime2), CAST(N'2026-03-30T16:38:24.7139368' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (37, 1, N'INV-1774888707751', 41, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(500000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-30T16:38:27.7545402' AS DateTime2), CAST(N'2026-03-30T16:38:27.7809179' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (38, 8, N'INV-1774888712653', 40, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(500000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-30T16:38:32.6539834' AS DateTime2), CAST(N'2026-03-30T16:38:32.6539834' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (39, 1, N'INV-1774921472201', 45, CAST(125000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(125000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-31T01:44:32.2054191' AS DateTime2), CAST(N'2026-03-31T01:44:32.2401469' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (40, 9, N'INV-1774921509506', 44, CAST(100000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(100000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-31T01:45:09.5135334' AS DateTime2), CAST(N'2026-03-31T01:45:09.5415338' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (41, 1, N'INV-1774972820268', 46, CAST(100000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(100000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-03-31T16:00:20.2723767' AS DateTime2), CAST(N'2026-03-31T16:00:20.3089337' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (42, 10, N'INV-1775051796888', 47, CAST(520000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(520000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-01T13:56:36.8901705' AS DateTime2), CAST(N'2026-04-01T13:56:36.9153480' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (43, 10, N'INV-1775098064168', 48, CAST(535000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(535000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-02T02:47:44.1678358' AS DateTime2), CAST(N'2026-04-02T02:47:44.2091462' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (44, 8, N'INV-1775099379635', 49, CAST(1215000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(1215000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-02T03:09:39.6492795' AS DateTime2), CAST(N'2026-04-02T03:09:39.6821394' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (45, 7, N'INV-1775186416233', 50, CAST(815000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(815000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-03T03:20:16.2354929' AS DateTime2), CAST(N'2026-04-03T03:20:16.2595627' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (46, 7, N'INV-1775188572673', 51, CAST(2735000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(2735000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-03T03:56:12.6881802' AS DateTime2), CAST(N'2026-04-03T03:56:12.7186234' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (47, 9, N'INV-1775188870633', 52, CAST(835000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(835000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-03T04:01:10.6370975' AS DateTime2), CAST(N'2026-04-03T04:01:10.6631245' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (48, 1, N'INV-1775200284111', 54, CAST(830000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(830000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-03T07:11:24.1140305' AS DateTime2), CAST(N'2026-04-03T07:11:24.1520214' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (49, 10, N'INV-1775207884358', 53, CAST(560000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(560000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-03T09:18:04.3606241' AS DateTime2), CAST(N'2026-04-03T09:18:04.3858265' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (50, 9, N'INV-1775281818744', 56, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(500000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-04T05:50:18.7474184' AS DateTime2), CAST(N'2026-04-04T05:50:18.7880448' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (51, 10, N'INV-1775282414660', 57, CAST(2050000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(2050000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-04T06:00:14.6640130' AS DateTime2), CAST(N'2026-04-04T06:00:14.7163578' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (52, 7, N'INV-1775283196486', 55, CAST(515000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(515000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-04T06:13:16.4909335' AS DateTime2), CAST(N'2026-04-04T06:13:16.5256339' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (53, 8, N'INV-1775283263076', 58, CAST(465000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(465000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-04T06:14:23.0795623' AS DateTime2), CAST(N'2026-04-04T06:14:23.1046719' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (54, 9, N'INV-1775284085908', 59, CAST(415000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(415000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-04T06:28:05.9122894' AS DateTime2), CAST(N'2026-04-04T06:28:05.9365932' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (55, 10, N'INV-1775284415760', 60, CAST(1770000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(1770000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-04T06:33:35.7639430' AS DateTime2), CAST(N'2026-04-04T06:33:35.8056345' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (56, 1, N'INV-1775288679304', 61, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(500000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-04T07:44:39.3069954' AS DateTime2), CAST(N'2026-04-04T07:44:39.3310236' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (57, 10, N'INV-1775293581644', 62, CAST(500000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(500000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-04T09:06:21.6536925' AS DateTime2), CAST(N'2026-04-04T09:06:21.7173827' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (58, 1, N'INV-1775294017748', 63, CAST(750000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(750000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-04T09:13:37.7576367' AS DateTime2), CAST(N'2026-04-04T09:13:37.7908276' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (59, 10, N'INV-1775316975749', 65, CAST(650000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(650000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-04T15:36:15.7530177' AS DateTime2), CAST(N'2026-04-04T15:36:15.7882332' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (60, 10, N'INV-1775316978429', 64, CAST(750000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(750000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-04T15:36:18.4314742' AS DateTime2), CAST(N'2026-04-04T15:36:18.4333861' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (61, 10, N'INV-1775362910550', 66, CAST(650000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(650000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-05T04:21:50.5677159' AS DateTime2), CAST(N'2026-04-05T04:21:50.6055752' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (62, 10, N'INV-1775363615160', 67, CAST(650000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(650000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-05T04:33:35.1682511' AS DateTime2), CAST(N'2026-04-05T04:33:35.1925025' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (63, 10, N'INV-1775363944689', 69, CAST(475000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(475000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-05T04:39:04.6950955' AS DateTime2), CAST(N'2026-04-05T04:39:04.7223785' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (64, 10, N'INV-1775364178480', 70, CAST(650000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(650000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-05T04:42:58.4828768' AS DateTime2), CAST(N'2026-04-05T04:42:58.5183583' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (65, 10, N'INV-1775364418280', 68, CAST(650000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(650000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-05T04:46:58.2832651' AS DateTime2), CAST(N'2026-04-05T04:46:58.3090708' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (66, 10, N'INV-1775364523726', 71, CAST(650000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(650000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-05T04:48:43.7280405' AS DateTime2), CAST(N'2026-04-05T04:48:43.7656534' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (67, 10, N'INV-1775367881050', 72, CAST(585000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(585000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-05T05:44:41.0527542' AS DateTime2), CAST(N'2026-04-05T05:44:41.0893983' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (68, 10, N'INV-1775368143902', 73, CAST(605000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(605000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-05T05:49:03.9050573' AS DateTime2), CAST(N'2026-04-05T05:49:03.9417031' AS DateTime2))
GO
INSERT [dbo].[invoices] ([id], [branch_id], [invoice_no], [booking_group_id], [grand_total], [tax_amount], [paid_amount], [status], [is_deleted], [created_at], [updated_at]) VALUES (69, 10, N'INV-1775368577451', 74, CAST(520000.00 AS Decimal(15, 2)), CAST(0.00 AS Decimal(15, 2)), CAST(520000.00 AS Decimal(15, 2)), 1, 0, CAST(N'2026-04-05T05:56:17.4530352' AS DateTime2), CAST(N'2026-04-05T05:56:17.4793842' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[invoices] OFF
GO
SET IDENTITY_INSERT [dbo].[payments] ON 
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (2, 2, 0, CAST(1000000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-28T08:14:29.4147463' AS DateTime2), 0, CAST(N'2026-03-28T08:14:29.4147463' AS DateTime2), CAST(N'2026-03-28T08:14:29.4147463' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (3, 3, 0, CAST(500000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-28T08:19:18.5546601' AS DateTime2), 0, CAST(N'2026-03-28T08:19:18.5546601' AS DateTime2), CAST(N'2026-03-28T08:19:18.5546601' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (4, 4, 2, CAST(500000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-28T08:41:45.6714144' AS DateTime2), 0, CAST(N'2026-03-28T08:41:45.6714144' AS DateTime2), CAST(N'2026-03-28T08:41:45.6714144' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (5, 5, 0, CAST(820000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-28T15:36:23.5088755' AS DateTime2), 0, CAST(N'2026-03-28T15:36:23.5088755' AS DateTime2), CAST(N'2026-03-28T15:36:23.5088755' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (6, 6, 0, CAST(520000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-28T16:49:18.7664461' AS DateTime2), 0, CAST(N'2026-03-28T16:49:18.7664461' AS DateTime2), CAST(N'2026-03-28T16:49:18.7664461' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (7, 7, 1, CAST(1200000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T04:25:37.1012297' AS DateTime2), 0, CAST(N'2026-03-29T04:25:37.1012297' AS DateTime2), CAST(N'2026-03-29T04:25:37.1012297' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (8, 8, 0, CAST(1200000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T07:09:35.3957247' AS DateTime2), 0, CAST(N'2026-03-29T07:09:35.3957247' AS DateTime2), CAST(N'2026-03-29T07:09:35.3957247' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (9, 9, 1, CAST(550000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T07:15:41.2077410' AS DateTime2), 0, CAST(N'2026-03-29T07:15:41.2077410' AS DateTime2), CAST(N'2026-03-29T07:15:41.2077410' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (10, 10, 0, CAST(300000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T07:59:49.1253199' AS DateTime2), 0, CAST(N'2026-03-29T07:59:49.1253199' AS DateTime2), CAST(N'2026-03-29T07:59:49.1253199' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (11, 11, 0, CAST(300000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T08:09:53.6866695' AS DateTime2), 0, CAST(N'2026-03-29T08:09:53.6866695' AS DateTime2), CAST(N'2026-03-29T08:09:53.6866695' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (12, 12, 0, CAST(300000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T08:12:37.7834323' AS DateTime2), 0, CAST(N'2026-03-29T08:12:37.7834323' AS DateTime2), CAST(N'2026-03-29T08:12:37.7834323' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (13, 13, 0, CAST(500000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T08:24:24.0901773' AS DateTime2), 0, CAST(N'2026-03-29T08:24:24.0901773' AS DateTime2), CAST(N'2026-03-29T08:24:24.0901773' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (14, 14, 0, CAST(350000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T08:46:26.9243032' AS DateTime2), 0, CAST(N'2026-03-29T08:46:26.9243032' AS DateTime2), CAST(N'2026-03-29T08:46:26.9243032' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (15, 15, 0, CAST(300000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T08:46:29.6436087' AS DateTime2), 0, CAST(N'2026-03-29T08:46:29.6436087' AS DateTime2), CAST(N'2026-03-29T08:46:29.6436087' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (16, 16, 0, CAST(300000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T08:46:31.6340618' AS DateTime2), 0, CAST(N'2026-03-29T08:46:31.6340618' AS DateTime2), CAST(N'2026-03-29T08:46:31.6340618' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (17, 17, 0, CAST(300000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T08:46:33.3428639' AS DateTime2), 0, CAST(N'2026-03-29T08:46:33.3428639' AS DateTime2), CAST(N'2026-03-29T08:46:33.3428639' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (18, 18, 0, CAST(300000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T08:46:35.0827916' AS DateTime2), 0, CAST(N'2026-03-29T08:46:35.0827916' AS DateTime2), CAST(N'2026-03-29T08:46:35.0827916' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (19, 19, 0, CAST(300000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T08:46:36.9527937' AS DateTime2), 0, CAST(N'2026-03-29T08:46:36.9527937' AS DateTime2), CAST(N'2026-03-29T08:46:36.9527937' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (20, 20, 0, CAST(500000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T08:46:45.1154723' AS DateTime2), 0, CAST(N'2026-03-29T08:46:45.1154723' AS DateTime2), CAST(N'2026-03-29T08:46:45.1154723' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (21, 21, 0, CAST(2000000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T09:44:50.7325325' AS DateTime2), 0, CAST(N'2026-03-29T09:44:50.7325325' AS DateTime2), CAST(N'2026-03-29T09:44:50.7325325' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (22, 22, 0, CAST(300000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T10:10:07.2741810' AS DateTime2), 0, CAST(N'2026-03-29T10:10:07.2741810' AS DateTime2), CAST(N'2026-03-29T10:10:07.2741810' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (23, 23, 0, CAST(300000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T10:12:31.0926139' AS DateTime2), 0, CAST(N'2026-03-29T10:12:31.0926139' AS DateTime2), CAST(N'2026-03-29T10:12:31.0926139' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (24, 24, 0, CAST(300000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T10:23:24.3865874' AS DateTime2), 0, CAST(N'2026-03-29T10:23:24.3865874' AS DateTime2), CAST(N'2026-03-29T10:23:24.3865874' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (25, 25, 0, CAST(565000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T10:42:17.7595675' AS DateTime2), 0, CAST(N'2026-03-29T10:42:17.7595675' AS DateTime2), CAST(N'2026-03-29T10:42:17.7595675' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (26, 26, 1, CAST(2040000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T14:01:57.0135824' AS DateTime2), 0, CAST(N'2026-03-29T14:01:57.0135824' AS DateTime2), CAST(N'2026-03-29T14:01:57.0135824' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (27, 27, 0, CAST(2000000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T14:03:01.7652403' AS DateTime2), 0, CAST(N'2026-03-29T14:03:01.7652403' AS DateTime2), CAST(N'2026-03-29T14:03:01.7652403' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (28, 28, 0, CAST(2000000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T14:03:04.1380216' AS DateTime2), 0, CAST(N'2026-03-29T14:03:04.1380216' AS DateTime2), CAST(N'2026-03-29T14:03:04.1380216' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (29, 29, 0, CAST(300000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T14:03:05.8850492' AS DateTime2), 0, CAST(N'2026-03-29T14:03:05.8850492' AS DateTime2), CAST(N'2026-03-29T14:03:05.8850492' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (30, 30, 0, CAST(565000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T15:20:11.8181344' AS DateTime2), 0, CAST(N'2026-03-29T15:20:11.8181344' AS DateTime2), CAST(N'2026-03-29T15:20:11.8181344' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (31, 31, 0, CAST(450000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T15:25:28.1247284' AS DateTime2), 0, CAST(N'2026-03-29T15:25:28.1247284' AS DateTime2), CAST(N'2026-03-29T15:25:28.1247284' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (32, 32, 0, CAST(115000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T15:50:49.3266364' AS DateTime2), 0, CAST(N'2026-03-29T15:50:49.3266364' AS DateTime2), CAST(N'2026-03-29T15:50:49.3266364' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (33, 33, 0, CAST(2415000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-29T17:09:16.4259115' AS DateTime2), 0, CAST(N'2026-03-29T17:09:16.4259115' AS DateTime2), CAST(N'2026-03-29T17:09:16.4259115' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (34, 34, 0, CAST(515000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-30T04:47:31.7238297' AS DateTime2), 0, CAST(N'2026-03-30T04:47:31.7238297' AS DateTime2), CAST(N'2026-03-30T04:47:31.7238297' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (35, 35, 0, CAST(550000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-30T16:38:16.5150516' AS DateTime2), 0, CAST(N'2026-03-30T16:38:16.5150516' AS DateTime2), CAST(N'2026-03-30T16:38:16.5150516' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (36, 36, 1, CAST(500000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-30T16:38:24.6932542' AS DateTime2), 0, CAST(N'2026-03-30T16:38:24.6932542' AS DateTime2), CAST(N'2026-03-30T16:38:24.6932542' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (37, 37, 1, CAST(500000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-30T16:38:27.7580350' AS DateTime2), 0, CAST(N'2026-03-30T16:38:27.7580350' AS DateTime2), CAST(N'2026-03-30T16:38:27.7580350' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (38, 38, 1, CAST(500000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-30T16:38:32.6539834' AS DateTime2), 0, CAST(N'2026-03-30T16:38:32.6539834' AS DateTime2), CAST(N'2026-03-30T16:38:32.6539834' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (39, 39, 1, CAST(125000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-31T01:44:32.2150456' AS DateTime2), 0, CAST(N'2026-03-31T01:44:32.2150456' AS DateTime2), CAST(N'2026-03-31T01:44:32.2150456' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (40, 40, 0, CAST(100000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-31T01:45:09.5204602' AS DateTime2), 0, CAST(N'2026-03-31T01:45:09.5204602' AS DateTime2), CAST(N'2026-03-31T01:45:09.5204602' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (41, 41, 0, CAST(100000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-03-31T16:00:20.2767514' AS DateTime2), 0, CAST(N'2026-03-31T16:00:20.2767514' AS DateTime2), CAST(N'2026-03-31T16:00:20.2767514' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (42, 42, 0, CAST(520000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-01T13:56:36.8959423' AS DateTime2), 0, CAST(N'2026-04-01T13:56:36.8959423' AS DateTime2), CAST(N'2026-04-01T13:56:36.8959423' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (43, 43, 0, CAST(535000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-02T02:47:44.1781476' AS DateTime2), 0, CAST(N'2026-04-02T02:47:44.1781476' AS DateTime2), CAST(N'2026-04-02T02:47:44.1781476' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (44, 44, 1, CAST(1215000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-02T03:09:39.6555345' AS DateTime2), 0, CAST(N'2026-04-02T03:09:39.6555345' AS DateTime2), CAST(N'2026-04-02T03:09:39.6555345' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (45, 45, 0, CAST(815000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-03T03:20:16.2390973' AS DateTime2), 0, CAST(N'2026-04-03T03:20:16.2390973' AS DateTime2), CAST(N'2026-04-03T03:20:16.2390973' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (46, 46, 0, CAST(2735000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-03T03:56:12.6969022' AS DateTime2), 0, CAST(N'2026-04-03T03:56:12.6969022' AS DateTime2), CAST(N'2026-04-03T03:56:12.6969022' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (47, 47, 0, CAST(835000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-03T04:01:10.6430346' AS DateTime2), 0, CAST(N'2026-04-03T04:01:10.6430346' AS DateTime2), CAST(N'2026-04-03T04:01:10.6430346' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (48, 48, 0, CAST(830000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-03T07:11:24.1305940' AS DateTime2), 0, CAST(N'2026-04-03T07:11:24.1305940' AS DateTime2), CAST(N'2026-04-03T07:11:24.1305940' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (49, 49, 0, CAST(560000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-03T09:18:04.3643407' AS DateTime2), 0, CAST(N'2026-04-03T09:18:04.3643407' AS DateTime2), CAST(N'2026-04-03T09:18:04.3643407' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (50, 50, 0, CAST(500000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-04T05:50:18.7636262' AS DateTime2), 0, CAST(N'2026-04-04T05:50:18.7636262' AS DateTime2), CAST(N'2026-04-04T05:50:18.7636262' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (51, 51, 0, CAST(2050000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-04T06:00:14.6882292' AS DateTime2), 0, CAST(N'2026-04-04T06:00:14.6882292' AS DateTime2), CAST(N'2026-04-04T06:00:14.6882292' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (52, 52, 0, CAST(515000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-04T06:13:16.5050401' AS DateTime2), 0, CAST(N'2026-04-04T06:13:16.5050401' AS DateTime2), CAST(N'2026-04-04T06:13:16.5050401' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (53, 53, 0, CAST(465000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-04T06:14:23.0845158' AS DateTime2), 0, CAST(N'2026-04-04T06:14:23.0845158' AS DateTime2), CAST(N'2026-04-04T06:14:23.0845158' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (54, 54, 0, CAST(415000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-04T06:28:05.9158641' AS DateTime2), 0, CAST(N'2026-04-04T06:28:05.9158641' AS DateTime2), CAST(N'2026-04-04T06:28:05.9158641' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (55, 55, 1, CAST(1770000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-04T06:33:35.7860844' AS DateTime2), 0, CAST(N'2026-04-04T06:33:35.7860844' AS DateTime2), CAST(N'2026-04-04T06:33:35.7860844' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (56, 56, 0, CAST(500000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-04T07:44:39.3107422' AS DateTime2), 0, CAST(N'2026-04-04T07:44:39.3107422' AS DateTime2), CAST(N'2026-04-04T07:44:39.3107422' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (57, 57, 0, CAST(500000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-04T09:06:21.6738795' AS DateTime2), 0, CAST(N'2026-04-04T09:06:21.6738795' AS DateTime2), CAST(N'2026-04-04T09:06:21.6738795' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (58, 58, 0, CAST(750000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-04T09:13:37.7630611' AS DateTime2), 0, CAST(N'2026-04-04T09:13:37.7630611' AS DateTime2), CAST(N'2026-04-04T09:13:37.7630611' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (59, 59, 0, CAST(650000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-04T15:36:15.7584954' AS DateTime2), 0, CAST(N'2026-04-04T15:36:15.7584954' AS DateTime2), CAST(N'2026-04-04T15:36:15.7584954' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (60, 60, 0, CAST(750000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-04T15:36:18.4326548' AS DateTime2), 0, CAST(N'2026-04-04T15:36:18.4326548' AS DateTime2), CAST(N'2026-04-04T15:36:18.4326548' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (61, 61, 0, CAST(650000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-05T04:21:50.5739547' AS DateTime2), 0, CAST(N'2026-04-05T04:21:50.5739547' AS DateTime2), CAST(N'2026-04-05T04:21:50.5739547' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (62, 62, 0, CAST(650000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-05T04:33:35.1717917' AS DateTime2), 0, CAST(N'2026-04-05T04:33:35.1717917' AS DateTime2), CAST(N'2026-04-05T04:33:35.1717917' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (63, 63, 0, CAST(475000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-05T04:39:04.6997368' AS DateTime2), 0, CAST(N'2026-04-05T04:39:04.6997368' AS DateTime2), CAST(N'2026-04-05T04:39:04.6997368' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (64, 64, 0, CAST(650000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-05T04:42:58.4968615' AS DateTime2), 0, CAST(N'2026-04-05T04:42:58.4968615' AS DateTime2), CAST(N'2026-04-05T04:42:58.4968615' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (65, 65, 0, CAST(650000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-05T04:46:58.2876798' AS DateTime2), 0, CAST(N'2026-04-05T04:46:58.2876798' AS DateTime2), CAST(N'2026-04-05T04:46:58.2876798' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (66, 66, 0, CAST(650000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-05T04:48:43.7425048' AS DateTime2), 0, CAST(N'2026-04-05T04:48:43.7425048' AS DateTime2), CAST(N'2026-04-05T04:48:43.7425048' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (67, 67, 0, CAST(585000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-05T05:44:41.0680147' AS DateTime2), 0, CAST(N'2026-04-05T05:44:41.0680147' AS DateTime2), CAST(N'2026-04-05T05:44:41.0680147' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (68, 68, 0, CAST(605000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-05T05:49:03.9190394' AS DateTime2), 0, CAST(N'2026-04-05T05:49:03.9190394' AS DateTime2), CAST(N'2026-04-05T05:49:03.9190394' AS DateTime2))
GO
INSERT [dbo].[payments] ([id], [invoice_id], [payment_method], [amount], [transaction_id], [payment_time], [is_deleted], [created_at], [updated_at]) VALUES (69, 69, 0, CAST(520000.00 AS Decimal(15, 2)), NULL, CAST(N'2026-04-05T05:56:17.4569088' AS DateTime2), 0, CAST(N'2026-04-05T05:56:17.4569088' AS DateTime2), CAST(N'2026-04-05T05:56:17.4569088' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[payments] OFF
GO
SET IDENTITY_INSERT [dbo].[refresh_tokens] ON 
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (21, 1, N'$2a$10$F40F2xVHEph9zyVsZuoUXe8pWRWhrCLdBYNBCByz3kaycNp7GBns.', CAST(N'2026-04-04T03:26:56.3810000' AS DateTime2), 0, CAST(N'2026-03-28T03:26:56.3841618' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (22, 1, N'$2a$10$pS2VZOF2YpFzXo7kqTQ7R.ZRZQnlUD0E7I01UTcDLGOms.6zTPjjW', CAST(N'2026-04-04T04:01:50.7910000' AS DateTime2), 0, CAST(N'2026-03-28T04:01:50.7957014' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (23, 1, N'$2a$10$yFYzTrUg3s8OPWpQZ/U8j.z59io00b0nrPADHAPh/3DrcnFEEA3u6', CAST(N'2026-04-04T07:01:32.1600000' AS DateTime2), 1, CAST(N'2026-03-28T07:01:32.1602227' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (24, 1, N'$2a$10$4SnZf2AXtaCHb5znFKN6jerUEJ1VGIWU.QQlv4upNYQy0cCH0OHgG', CAST(N'2026-04-04T07:02:05.6050000' AS DateTime2), 1, CAST(N'2026-03-28T07:02:05.6048714' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (25, 1, N'$2a$10$7PZyQaM9vX2nFUB6aUkUYeZvOltf6pVD9VPnEX80KnxQRyWE4NQOa', CAST(N'2026-04-04T07:20:24.6900000' AS DateTime2), 1, CAST(N'2026-03-28T07:20:24.6913817' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (26, 1, N'$2a$10$HT2LNdCnhUIloG5zJIto0ugY8ytduRDU9827QDK2wkuMjnhuYlLBu', CAST(N'2026-04-04T16:40:09.3850000' AS DateTime2), 1, CAST(N'2026-03-28T16:40:09.3888182' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (28, 1, N'$2a$10$NzsBvBkXVuRKZmPupK0VX.5vKL3W0MmmgnAig4ptuB3t4zid.5pOW', CAST(N'2026-04-04T16:57:12.2550000' AS DateTime2), 1, CAST(N'2026-03-28T16:57:12.2574889' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (30, 1, N'$2a$10$VkZze1Ov0m2XOC4K.oeOSeA9gb1fJAubixNMVYtl9CDBiX.Ig8ekC', CAST(N'2026-04-05T04:22:44.0360000' AS DateTime2), 1, CAST(N'2026-03-29T04:22:44.0398454' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (32, 1, N'$2a$10$DJoUeibenucAiJfLvZus.O0/iTe7k1cGMmwk8GGIfouJR65GYyrK6', CAST(N'2026-04-05T07:09:53.4270000' AS DateTime2), 1, CAST(N'2026-03-29T07:09:53.4289695' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (33, 1, N'$2a$10$V6QYXLU7Bkgjgtn4svb8ROF0wP3B.OsF9TXztSzEiaiFqj7P.KuGu', CAST(N'2026-04-05T16:59:17.4050000' AS DateTime2), 1, CAST(N'2026-03-29T16:59:17.4093212' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (35, 1, N'$2a$10$CUtJxxM5ii31s5JM9l.wgeQEt1KeXJ5a58IU9k5bbBpy.4sWhn32W', CAST(N'2026-04-05T17:06:32.8980000' AS DateTime2), 1, CAST(N'2026-03-29T17:06:32.9011723' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (36, 1, N'$2a$10$BSaByV0OjHHz5DThEjSPk.Y3XeQ6JgW8afHZNc5nm9kxOS.4JHtRu', CAST(N'2026-04-05T17:08:06.1790000' AS DateTime2), 1, CAST(N'2026-03-29T17:08:06.1824613' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (38, 1, N'$2a$10$IGpTxL4z6W4hJdeyWV/9gukA57cHcrJoc5FJgVRGYUeB.6ymX8bnm', CAST(N'2026-04-05T17:09:59.5930000' AS DateTime2), 1, CAST(N'2026-03-29T17:09:59.5953273' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (39, 1, N'$2a$10$x0sfSCaVfQu6c0gDeK.m0ue.Y4pCwslQpOElFZi1d.h8nqSKV6vwy', CAST(N'2026-04-05T17:10:16.4560000' AS DateTime2), 1, CAST(N'2026-03-29T17:10:16.4583433' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (42, 1, N'$2a$10$fR0Q2rLMxghEWUEExUsUDeivcL5soOass8EEJI2oDqwypQ6GqMNm.', CAST(N'2026-04-05T17:18:20.0670000' AS DateTime2), 1, CAST(N'2026-03-29T17:18:20.0698669' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (43, 1, N'$2a$10$H023TiF.WhwT/lYcMF/JmudaUbmx5CW5A/Ywt968eNJGN4U63gN/m', CAST(N'2026-04-06T03:51:14.4570000' AS DateTime2), 1, CAST(N'2026-03-30T03:51:14.4605566' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (45, 1, N'$2a$10$76vGmyr4/8lJCjIeaKchS.YQ.JULsGWdB1cBQO0vvfTTLQHGMMgkK', CAST(N'2026-04-06T04:28:17.7460000' AS DateTime2), 1, CAST(N'2026-03-30T04:28:17.7500104' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (47, 1, N'$2a$10$l0t8o/aNuau1lGPvLwqMWeavyLeiPF0Log1kzlwiLyvwDEJ.qDnIm', CAST(N'2026-04-06T04:33:10.2530000' AS DateTime2), 1, CAST(N'2026-03-30T04:33:10.2571083' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (49, 1, N'$2a$10$Dxb2waqo2ZukJsKbiZuKruDGq.4DS0ckxDR.UVuUHlmHbxI43GCrO', CAST(N'2026-04-06T04:49:08.0510000' AS DateTime2), 1, CAST(N'2026-03-30T04:49:08.0535284' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (53, 1, N'$2a$10$HmLfgL7IE.Q6IFBWUhr8CugVTSu3dEWPagxUUqEhoF1fiCHkczXUa', CAST(N'2026-04-06T05:29:51.8990000' AS DateTime2), 1, CAST(N'2026-03-30T05:29:51.9012356' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (55, 1, N'$2a$10$28YxlaXd8WqBEuNSi3ePvehQrWSVA70ulxl.RskzDu5osW.pS83..', CAST(N'2026-04-06T05:44:02.4100000' AS DateTime2), 1, CAST(N'2026-03-30T05:44:02.4115956' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (57, 1, N'$2a$10$Ej3OsZvMTrPr/41V6qn.Z.6EiNkp/a5VnrLpGzmQQfybN3PIK06XO', CAST(N'2026-04-06T16:34:08.4530000' AS DateTime2), 1, CAST(N'2026-03-30T16:34:08.4553165' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (59, 1, N'$2a$10$NDW7z2s6tng6ixGhvePgFeQo8rFLM2AJd./rnRNMRGxvUjFGbJ4WO', CAST(N'2026-04-06T16:37:32.7580000' AS DateTime2), 0, CAST(N'2026-03-30T16:37:32.7612819' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (60, 1, N'$2a$10$Q39QNy.6gKfz5bIsk7f4keBSx1Ln/lHaO4z8EQdwYQLPIzB7/RLkC', CAST(N'2026-04-07T01:13:43.3770000' AS DateTime2), 1, CAST(N'2026-03-31T01:13:43.3834186' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (61, 1, N'$2a$10$4VyzoNvQ706K0vjy3VD6/.v8S3f3oPnbvPfsSlAtjL/GYdm6LrghS', CAST(N'2026-04-07T01:28:21.0570000' AS DateTime2), 1, CAST(N'2026-03-31T01:28:21.0626194' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (62, 1, N'$2a$10$OomV1abeI7MIab0hmOaI0O5V0297Inmmba4nCdsuYGk69PL/Eh1Qi', CAST(N'2026-04-07T01:52:36.1360000' AS DateTime2), 1, CAST(N'2026-03-31T01:52:36.1397544' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (64, 1, N'$2a$10$HGJ/mTaCdX/msbZTW4uCCe7B6ANYlmkor6QpAEsIG/siWdoqhpgY.', CAST(N'2026-04-10T06:19:32.6810000' AS DateTime2), 1, CAST(N'2026-04-03T06:19:32.6820663' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (66, 1, N'$2a$10$HIwn2LTf2XvUHo3wkrbjqOVGDPWRCmsNnBL3iqSqGoumIqThiE9Bi', CAST(N'2026-04-10T06:56:51.0790000' AS DateTime2), 1, CAST(N'2026-04-03T06:56:51.0824019' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (68, 1, N'$2a$10$wXhSIrp.5qY8vSA2.nZiI.ESe3Cve1trdx9oEzNcL1bWm9tfvW6t.', CAST(N'2026-04-10T07:24:02.6030000' AS DateTime2), 1, CAST(N'2026-04-03T07:24:02.6069913' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (70, 27, N'$2a$10$BTHsC4F2uYSr6sYR.gV97.G5SLWgMOgrERF9kucF48BkXMs2rIDx6', CAST(N'2026-04-10T08:03:03.7970000' AS DateTime2), 1, CAST(N'2026-04-03T08:03:03.8056062' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (71, 1, N'$2a$10$yWukFCX7x0p3rP.cs4tLpeB9hFkNK3BZk34zk6CCtU014agCLWu6O', CAST(N'2026-04-10T08:03:29.9660000' AS DateTime2), 1, CAST(N'2026-04-03T08:03:29.9791945' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (72, 1, N'$2a$10$GrdMVE3QFEBzZOcuTou9guZbCM8bOMsYLDmKHSzwShUd.2EqrwX2C', CAST(N'2026-04-10T09:01:35.3530000' AS DateTime2), 1, CAST(N'2026-04-03T09:01:35.3674720' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (73, 44, N'$2a$10$cy1ynuQ2pjRExjx2eaIDM.HlbMdNE7sBaLyY2bNitUJa52Iirr.ym', CAST(N'2026-04-10T09:09:49.6930000' AS DateTime2), 1, CAST(N'2026-04-03T09:09:49.7076777' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (74, 1, N'$2a$10$ZtoH0M3Flx5e2bMO58p.1ezWY7mmXayhRPvgJ1m3nL3T8VhVy6Mze', CAST(N'2026-04-10T09:13:24.8890000' AS DateTime2), 1, CAST(N'2026-04-03T09:13:24.8923946' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (75, 44, N'$2a$10$ER4Nciyo1/D3OgbNU9oeVelKn6UTdzE7FvXsYFjzkbS0prBx.4deO', CAST(N'2026-04-10T09:16:39.4360000' AS DateTime2), 1, CAST(N'2026-04-03T09:16:39.4401228' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (76, 1, N'$2a$10$18KTNpEvOANj3EPjJG7xguLXVWGeHukVErpTfFHN3/mYodzMwsseW', CAST(N'2026-04-10T10:18:30.0510000' AS DateTime2), 1, CAST(N'2026-04-03T10:18:30.0533707' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (77, 44, N'$2a$10$5Tm5BVTS6IOcykVno4MX5eK/tpiUPTzzHo51jG/F3psMHD8oPUQFu', CAST(N'2026-04-11T06:52:47.5430000' AS DateTime2), 1, CAST(N'2026-04-04T06:52:47.5452915' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (78, 29, N'$2a$10$1lTm75w2qCS8IDSlqSPM2ORPtZxq41pmz9200ydq.fnofAgOS5Jfq', CAST(N'2026-04-11T07:10:06.2700000' AS DateTime2), 1, CAST(N'2026-04-04T07:10:06.2730408' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (79, 44, N'$2a$10$LVDAepA.XvMfmfaGgGcgF.4OvscetopWyDsXcjiwK1nLLzgqxY9Yi', CAST(N'2026-04-11T07:10:53.8680000' AS DateTime2), 1, CAST(N'2026-04-04T07:10:53.8690781' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (80, 25, N'$2a$10$PnGYSjmJYEMbIwz.IEOOpe/74As15ZmdvtRzZNmrLKIbQJEWR8Spq', CAST(N'2026-04-11T07:13:26.0490000' AS DateTime2), 1, CAST(N'2026-04-04T07:13:26.0526569' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (81, 1, N'$2a$10$te7lwY/laA.ngIrmzRcJweCEDp1cfUPQgySjutYE0tlwVqg9wm23u', CAST(N'2026-04-11T07:17:47.2050000' AS DateTime2), 1, CAST(N'2026-04-04T07:17:47.2066478' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (82, 34, N'$2a$10$Q5sjNqaPT/Cd.6Q1a80ub.y4PNi4Ly9tUw52DGphmdxFmtnYGi4G.', CAST(N'2026-04-11T07:21:03.2970000' AS DateTime2), 1, CAST(N'2026-04-04T07:21:03.3001739' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (83, 25, N'$2a$10$MUARv9YqUcNw0MHZMrSPWOivUukyNokXhMcjOkeHyeTZuvwvog8ty', CAST(N'2026-04-11T07:21:35.7920000' AS DateTime2), 1, CAST(N'2026-04-04T07:21:35.7934173' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (84, 44, N'$2a$10$bFW2sVKuT.sXhMaTjuxVXuvQlCxCkccCJypsV21nI5ovOIvgv4NYS', CAST(N'2026-04-11T07:23:33.6530000' AS DateTime2), 1, CAST(N'2026-04-04T07:23:33.6562086' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (85, 34, N'$2a$10$Pf0alZdXE4LgR9Lou5P7UuFFTHJdDwCK6z1hHhWiaBQ.5O/Bt1MUa', CAST(N'2026-04-11T07:30:58.4360000' AS DateTime2), 1, CAST(N'2026-04-04T07:30:58.4383457' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (86, 25, N'$2a$10$MeTZtX6nIj1hwlz6Jgl7OuPapTN9UYsT3MFTMJLqM28y2cGCq7YPe', CAST(N'2026-04-11T07:32:22.3830000' AS DateTime2), 1, CAST(N'2026-04-04T07:32:22.3874312' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (87, 44, N'$2a$10$wuWx6imI0g7q00oviQ98yOlDfvb.6coz96WwLdwP1q6Wyv7IYZGBe', CAST(N'2026-04-11T07:45:33.4350000' AS DateTime2), 1, CAST(N'2026-04-04T07:45:33.4384958' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (88, 25, N'$2a$10$Fzih2Y.kjtNwlb9maR7h6OTBF6x22.AxvoN75dUvfTHaulxVgV7jO', CAST(N'2026-04-11T09:07:44.2750000' AS DateTime2), 1, CAST(N'2026-04-04T09:07:44.2786445' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (89, 31, N'$2a$10$f3QGRgTp6q9cXlSW5EssAeLikl/IjIo1a3YvR.OpddcgmMUdAT06K', CAST(N'2026-04-11T09:11:45.2780000' AS DateTime2), 1, CAST(N'2026-04-04T09:11:45.2807414' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (90, 25, N'$2a$10$auWfryV2WWT.93VLc0zSReSl28dYuM30BRwojt8VY64MjrtXI6p/2', CAST(N'2026-04-11T09:12:44.2160000' AS DateTime2), 1, CAST(N'2026-04-04T09:12:44.2184216' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (91, 44, N'$2a$10$lnyrvLLABUvADpu/Od70guoobsvpe3.r6A8egH3tDDi85RA/LA7Am', CAST(N'2026-04-11T09:14:14.3020000' AS DateTime2), 1, CAST(N'2026-04-04T09:14:14.3042891' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (92, 1, N'$2a$10$pdDrkpm0GCryVa4gwesSHOKUiyOJeWngj6auWEwu9CPQWjhot0F1.', CAST(N'2026-04-11T09:16:07.1500000' AS DateTime2), 1, CAST(N'2026-04-04T09:16:07.1527668' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (93, 44, N'$2a$10$QsGsiajI3pHmEM9gZzGifOmnE9doc5fqygJR4P8wihh.IJe7aMsCu', CAST(N'2026-04-11T09:23:58.1420000' AS DateTime2), 1, CAST(N'2026-04-04T09:23:58.1447404' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (94, 1, N'$2a$10$k40PWfCuTcY0UGvnEsZBKur6gQpwb3GkBu0Ss62gMP0S6bifNJnnm', CAST(N'2026-04-11T09:25:39.8410000' AS DateTime2), 1, CAST(N'2026-04-04T09:25:39.8440311' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (95, 44, N'$2a$10$Bc1LpmPFqkP/S2kHpAxg7eTKnzcBqXEhANMArO71p9FRF/xR5yQoi', CAST(N'2026-04-11T09:31:42.5180000' AS DateTime2), 1, CAST(N'2026-04-04T09:31:42.5207939' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (96, 25, N'$2a$10$.IspR4LxuSFE84XXKafIluJ7SrKCfEYsNaPLklc/PxXHDXgbSedfG', CAST(N'2026-04-11T09:31:58.8300000' AS DateTime2), 1, CAST(N'2026-04-04T09:31:58.8371762' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (97, 39, N'$2a$10$p3pgNZC3ZpGL30Ohsy/JQOANrko15VRq9Nwabfw9ho06VWlgevTdm', CAST(N'2026-04-11T09:35:29.3960000' AS DateTime2), 1, CAST(N'2026-04-04T09:35:29.3986679' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (98, 44, N'$2a$10$el62s8pBx1bTewH.zG2aiezPLyAWhr4XX02pOUlcEhP7wTCRi4hg2', CAST(N'2026-04-11T09:37:10.7820000' AS DateTime2), 1, CAST(N'2026-04-04T09:37:10.7845996' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (99, 1, N'$2a$10$6eIE.OGGL2b80U1jUDKbDuueNiU9MnOguy6T6FXcrIBODJLOYBp6G', CAST(N'2026-04-11T14:37:21.7870000' AS DateTime2), 1, CAST(N'2026-04-04T14:37:21.8012671' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (100, 44, N'$2a$10$iclSndgnyQq9Fu/I9IHeK.5YYggrnI/CbS6fmeqizdT.RKfD8TBnG', CAST(N'2026-04-11T14:42:57.0940000' AS DateTime2), 1, CAST(N'2026-04-04T14:42:57.0974482' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (101, 39, N'$2a$10$6OxzXHk69X/76LnVYJr/1eDXg.WPuLNjm3.g8RMHVGO36n7SzOvNK', CAST(N'2026-04-12T05:30:05.7030000' AS DateTime2), 1, CAST(N'2026-04-05T05:30:05.7058892' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (102, 44, N'$2a$10$nIyWdTo6.nKbJwaw7W3X4e1g1NiIsVLV6NHGZHv74Fu9axDibcN2q', CAST(N'2026-04-12T05:31:46.2580000' AS DateTime2), 1, CAST(N'2026-04-05T05:31:46.2609396' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (103, 39, N'$2a$10$IBlD6dbX25YzWo2SLfb7kOILK0hn5xKCq2kI.bsLBlEoIkrMArF6K', CAST(N'2026-04-12T05:32:04.9020000' AS DateTime2), 1, CAST(N'2026-04-05T05:32:04.9034424' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (104, 44, N'$2a$10$ccvynBJHICm/rmE6Ajkv5uthffCpxOZdwyl1mhWcmxVUcBUZtRQiG', CAST(N'2026-04-12T05:36:15.1620000' AS DateTime2), 1, CAST(N'2026-04-05T05:36:15.1658826' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (105, 39, N'$2a$10$S4CCEfKwufKQjl75guSU7OPE07UC1AtrVms/hb4V3eSYdmV6qYVOC', CAST(N'2026-04-12T05:38:13.4590000' AS DateTime2), 1, CAST(N'2026-04-05T05:38:13.4639557' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (106, 30, N'$2a$10$95xuVpxhRqcdovdkGFclqepdh9yTlvUc6PcFs7nW/0vNOe0gZxd42', CAST(N'2026-04-12T05:39:21.4150000' AS DateTime2), 1, CAST(N'2026-04-05T05:39:21.4184119' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (107, 29, N'$2a$10$gChi8iJQbtZ4dMwV6In.JeJbXGpSobrdQlaHntIwIZHtsnwb611IW', CAST(N'2026-04-12T05:40:01.3690000' AS DateTime2), 1, CAST(N'2026-04-05T05:40:01.3704932' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (108, 44, N'$2a$10$O68RMjF67LHCux8Hi6TTl.S0VXX4c9v0t.eXnaONFGxCBL7ak8GH.', CAST(N'2026-04-12T05:45:14.5320000' AS DateTime2), 1, CAST(N'2026-04-05T05:45:14.5362589' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (109, 29, N'$2a$10$vjf94xu5MmQTDB3sPftENu1W2XbAN2VjXkyFFWod/n3gq48n8stKa', CAST(N'2026-04-12T05:46:27.6640000' AS DateTime2), 1, CAST(N'2026-04-05T05:46:27.6676769' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (110, 44, N'$2a$10$GIvPNDepncgpJDSubHsH7.cGtTenxzD/UtiKRIwRJojaeHShuxxgu', CAST(N'2026-04-12T05:49:18.0200000' AS DateTime2), 1, CAST(N'2026-04-05T05:49:18.0243957' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (111, 39, N'$2a$10$nWiTAKm1lGQOf7A4Ez70oOiKZxim64Up2KprAa5xYzSeK96dMxvU2', CAST(N'2026-04-12T05:49:55.3740000' AS DateTime2), 1, CAST(N'2026-04-05T05:49:55.3752907' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (112, 44, N'$2a$10$qQmWNyOi//KlDcD09DHIzOvXDyqOOPPNwiWs8NNPRWvX28.WxGmfa', CAST(N'2026-04-12T05:50:47.3790000' AS DateTime2), 1, CAST(N'2026-04-05T05:50:47.3820668' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (113, 30, N'$2a$10$Hmk2xGKdaaTw03kUo2iVKOLyoint1VRHbE6ENoOdIoki2vKkfu7Tq', CAST(N'2026-04-12T05:56:38.1310000' AS DateTime2), 1, CAST(N'2026-04-05T05:56:38.1338302' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (114, 1, N'$2a$10$dLPctRtx.4GIcxcMtKHPM.3GqGY3v1oH0DlHkTHHFkjr5ECjfys4S', CAST(N'2026-04-12T05:57:12.5450000' AS DateTime2), 0, CAST(N'2026-04-05T05:57:12.5482481' AS DateTime2))
GO
INSERT [dbo].[refresh_tokens] ([id], [user_id], [token_hash], [expires_at], [is_revoked], [created_at]) VALUES (115, 1, N'$2a$10$G1aQb/9B7oIyhClxvflvX.g/XXvdBpwWZXzp1907wGrS4JWluL4XS', CAST(N'2026-04-12T06:02:37.1360000' AS DateTime2), 0, CAST(N'2026-04-05T06:02:37.1406426' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[refresh_tokens] OFF
GO
SET IDENTITY_INSERT [dbo].[room_status_logs] ON 
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (5, 1, 0, 1, CAST(N'2026-03-28T04:04:34.6524948' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (6, 12, 0, 1, CAST(N'2026-03-28T08:07:01.5025229' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (7, 12, 1, 0, CAST(N'2026-03-28T08:11:16.5810708' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (8, 1, 1, 0, CAST(N'2026-03-28T08:11:21.6349935' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (9, 16, 0, 1, CAST(N'2026-03-28T08:14:09.2747675' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (10, 20, 0, 1, CAST(N'2026-03-28T08:14:09.2757691' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (11, 1, 0, 1, CAST(N'2026-03-28T08:14:12.9179411' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (12, 16, 1, 0, CAST(N'2026-03-28T08:14:22.5891257' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (13, 20, 1, 0, CAST(N'2026-03-28T08:14:22.5901230' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (14, 1, 1, 0, CAST(N'2026-03-28T08:18:32.7702511' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (15, 15, 0, 1, CAST(N'2026-03-28T08:40:21.6468568' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (16, 15, 1, 0, CAST(N'2026-03-28T08:40:34.0415169' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (17, 20, 0, 1, CAST(N'2026-03-28T15:07:03.3163236' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (18, 19, 0, 1, CAST(N'2026-03-28T15:07:31.0846993' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (19, 19, 1, 0, CAST(N'2026-03-28T15:36:01.9956610' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (20, 1, 0, 3, CAST(N'2026-03-28T15:48:57.7512995' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (21, 1, 3, 0, CAST(N'2026-03-28T15:49:11.4348461' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (22, 20, 1, 0, CAST(N'2026-03-28T16:42:19.3507514' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (23, 40, 0, 1, CAST(N'2026-03-28T16:51:26.2767956' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (24, 40, 1, 0, CAST(N'2026-03-28T16:52:19.2511899' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (25, 61, 0, 1, CAST(N'2026-03-29T04:25:48.5486144' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (26, 12, 0, 1, CAST(N'2026-03-29T04:52:05.7809654' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (27, 70, 0, 1, CAST(N'2026-03-29T07:09:28.7068021' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (28, 70, 1, 0, CAST(N'2026-03-29T07:09:32.9474947' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (29, 61, 1, 0, CAST(N'2026-03-29T07:15:35.0528152' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (30, 12, 1, 0, CAST(N'2026-03-29T07:16:25.3656168' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (31, 1, 0, 1, CAST(N'2026-03-29T07:17:18.5176875' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (32, 71, 0, 1, CAST(N'2026-03-29T07:48:24.2613959' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (33, 1, 1, 0, CAST(N'2026-03-29T07:48:59.2632175' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (34, 1, 0, 1, CAST(N'2026-03-29T07:52:49.7625777' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (35, 72, 0, 1, CAST(N'2026-03-29T07:59:14.5114569' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (36, 72, 1, 0, CAST(N'2026-03-29T07:59:34.5354492' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (37, 72, 0, 1, CAST(N'2026-03-29T08:08:57.2416471' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (38, 72, 1, 0, CAST(N'2026-03-29T08:09:32.8116514' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (39, 72, 0, 1, CAST(N'2026-03-29T08:12:23.5202436' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (40, 72, 1, 0, CAST(N'2026-03-29T08:12:29.4152542' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (41, 72, 0, 1, CAST(N'2026-03-29T08:21:12.4562876' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (42, 72, 1, 0, CAST(N'2026-03-29T08:21:18.4552674' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (43, 1, 1, 0, CAST(N'2026-03-29T08:24:18.8902357' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (44, 72, 0, 1, CAST(N'2026-03-29T08:25:42.7446616' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (45, 72, 1, 0, CAST(N'2026-03-29T08:25:53.2602836' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (46, 72, 0, 1, CAST(N'2026-03-29T08:32:19.1397962' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (47, 72, 1, 0, CAST(N'2026-03-29T08:32:23.1035355' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (48, 72, 0, 1, CAST(N'2026-03-29T08:41:18.1875311' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (49, 72, 1, 0, CAST(N'2026-03-29T08:41:22.8268520' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (50, 72, 0, 1, CAST(N'2026-03-29T08:43:14.9075732' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (51, 72, 1, 0, CAST(N'2026-03-29T08:43:20.1251508' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (52, 72, 0, 1, CAST(N'2026-03-29T08:46:06.9262276' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (53, 72, 1, 0, CAST(N'2026-03-29T08:46:10.0251414' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (54, 71, 1, 0, CAST(N'2026-03-29T08:46:42.5195358' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (55, 72, 0, 1, CAST(N'2026-03-29T09:44:39.8978687' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (56, 72, 1, 0, CAST(N'2026-03-29T09:44:44.0508036' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (57, 72, 0, 1, CAST(N'2026-03-29T10:04:33.9426147' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (58, 72, 1, 0, CAST(N'2026-03-29T10:05:41.0154360' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (59, 72, 0, 1, CAST(N'2026-03-29T10:10:32.6672715' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (60, 72, 1, 0, CAST(N'2026-03-29T10:12:15.5761662' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (61, 72, 0, 1, CAST(N'2026-03-29T10:12:55.7541787' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (62, 72, 1, 0, CAST(N'2026-03-29T10:13:21.8179484' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (63, 72, 0, 1, CAST(N'2026-03-29T10:24:00.1624130' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (64, 72, 1, 0, CAST(N'2026-03-29T10:24:41.5925540' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (65, 72, 0, 1, CAST(N'2026-03-29T10:26:25.4630568' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (66, 72, 1, 0, CAST(N'2026-03-29T10:27:06.9417863' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (67, 72, 0, 1, CAST(N'2026-03-29T10:31:17.4099722' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (68, 72, 1, 0, CAST(N'2026-03-29T10:31:45.7309788' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (69, 72, 0, 1, CAST(N'2026-03-29T10:32:29.6444811' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (70, 20, 0, 1, CAST(N'2026-03-29T10:40:07.8790825' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (71, 20, 1, 0, CAST(N'2026-03-29T10:42:11.8659647' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (72, 72, 1, 0, CAST(N'2026-03-29T14:01:45.5299118' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (73, 41, 0, 1, CAST(N'2026-03-29T14:03:40.2840805' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (74, 16, 0, 1, CAST(N'2026-03-29T15:19:21.6176528' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (75, 16, 1, 0, CAST(N'2026-03-29T15:20:09.1585557' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (76, 41, 1, 0, CAST(N'2026-03-29T15:25:18.6300918' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (77, 59, 0, 1, CAST(N'2026-03-29T15:25:52.6960132' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (78, 51, 0, 1, CAST(N'2026-03-29T15:48:18.2949588' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (79, 51, 1, 0, CAST(N'2026-03-29T15:50:25.2080307' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (80, 59, 1, 0, CAST(N'2026-03-29T17:09:13.7038379' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (81, 16, 0, 1, CAST(N'2026-03-30T03:14:07.4000231' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (82, 16, 1, 0, CAST(N'2026-03-30T03:54:04.9142293' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (83, 1, 0, 1, CAST(N'2026-03-30T04:18:46.6048259' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (84, 1, 1, 0, CAST(N'2026-03-30T04:18:49.9196684' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (85, 61, 0, 1, CAST(N'2026-03-30T04:30:48.6266546' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (86, 12, 0, 1, CAST(N'2026-03-30T05:22:41.4427060' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (87, 1, 0, 1, CAST(N'2026-03-30T16:38:02.8121737' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (88, 41, 0, 1, CAST(N'2026-03-30T16:38:05.0791959' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (89, 41, 1, 0, CAST(N'2026-03-30T16:38:07.2379498' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (90, 1, 1, 0, CAST(N'2026-03-30T16:38:09.4989338' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (91, 61, 1, 0, CAST(N'2026-03-30T16:38:11.6360696' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (92, 12, 1, 0, CAST(N'2026-03-30T16:38:13.8627797' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (93, 51, 0, 1, CAST(N'2026-03-30T16:43:52.3425269' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (94, 51, 1, 0, CAST(N'2026-03-30T16:43:56.5650184' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (95, 1, 0, 1, CAST(N'2026-03-31T01:35:11.1853299' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (96, 1, 1, 0, CAST(N'2026-03-31T01:39:27.5961339' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (97, 12, 0, 1, CAST(N'2026-03-31T16:00:14.4779361' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (98, 12, 1, 0, CAST(N'2026-03-31T16:00:16.1761459' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (99, 61, 0, 1, CAST(N'2026-04-01T13:54:42.4342811' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (100, 61, 1, 0, CAST(N'2026-04-01T13:56:23.6944373' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (101, 61, 0, 1, CAST(N'2026-04-02T02:13:14.4727314' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (102, 61, 1, 0, CAST(N'2026-04-02T02:47:40.4385250' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (103, 50, 0, 1, CAST(N'2026-04-02T03:08:49.6906681' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (104, 50, 1, 0, CAST(N'2026-04-02T03:09:32.9306351' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (105, 38, 0, 1, CAST(N'2026-04-03T03:17:31.4630971' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (106, 38, 1, 0, CAST(N'2026-04-03T03:20:13.5483612' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (107, 31, 0, 1, CAST(N'2026-04-03T03:55:02.5848529' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (108, 31, 1, 0, CAST(N'2026-04-03T03:56:10.3516393' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (109, 51, 0, 1, CAST(N'2026-04-03T04:00:25.9967773' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (110, 51, 1, 0, CAST(N'2026-04-03T04:01:08.0521111' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (111, 61, 0, 1, CAST(N'2026-04-03T04:24:08.4830271' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (112, 1, 0, 1, CAST(N'2026-04-03T04:25:52.9744534' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (113, 1, 1, 0, CAST(N'2026-04-03T07:11:20.9534474' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (114, 61, 1, 0, CAST(N'2026-04-03T09:17:55.8446118' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (115, 31, 0, 1, CAST(N'2026-04-03T10:44:37.3932478' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (116, 51, 0, 1, CAST(N'2026-04-04T05:49:20.9767421' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (117, 51, 1, 0, CAST(N'2026-04-04T05:50:15.1350802' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (118, 61, 0, 1, CAST(N'2026-04-04T06:00:05.1990583' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (119, 61, 1, 0, CAST(N'2026-04-04T06:00:08.8514878' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (120, 31, 1, 0, CAST(N'2026-04-04T06:01:49.4248605' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (121, 41, 0, 1, CAST(N'2026-04-04T06:04:46.5701879' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (122, 51, 0, 1, CAST(N'2026-04-04T06:10:15.6364279' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (123, 41, 1, 0, CAST(N'2026-04-04T06:13:59.9970713' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (124, 51, 1, 0, CAST(N'2026-04-04T06:28:02.5963299' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (125, 61, 0, 1, CAST(N'2026-04-04T06:32:22.0540502' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (126, 61, 1, 0, CAST(N'2026-04-04T06:33:01.9432235' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (127, 1, 0, 1, CAST(N'2026-04-04T07:34:39.6530926' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (128, 1, 1, 0, CAST(N'2026-04-04T07:34:48.9377497' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (129, 1, 0, 2, CAST(N'2026-04-04T07:36:19.8288680' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (130, 1, 2, 0, CAST(N'2026-04-04T07:36:55.0177952' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (131, 61, 0, 1, CAST(N'2026-04-04T09:05:55.7801985' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (132, 61, 1, 4, CAST(N'2026-04-04T09:06:07.0451534' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (133, 61, 4, 0, CAST(N'2026-04-04T09:06:25.8123337' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (134, 1, 0, 1, CAST(N'2026-04-04T09:10:57.3010350' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (135, 1, 1, 4, CAST(N'2026-04-04T09:13:23.8817172' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (136, 1, 4, 0, CAST(N'2026-04-04T09:14:00.9720769' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (137, 61, 0, 1, CAST(N'2026-04-04T15:34:15.7815404' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (138, 61, 1, 4, CAST(N'2026-04-04T15:36:00.5343397' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (139, 62, 0, 1, CAST(N'2026-04-04T15:36:07.9583449' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (140, 62, 1, 4, CAST(N'2026-04-04T15:36:12.7005571' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (141, 62, 4, 0, CAST(N'2026-04-04T15:36:36.5105132' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (142, 61, 4, 0, CAST(N'2026-04-04T15:36:40.0908229' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (143, 61, 0, 1, CAST(N'2026-04-05T04:21:19.4388302' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (144, 61, 1, 4, CAST(N'2026-04-05T04:21:45.1176827' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (145, 61, 4, 0, CAST(N'2026-04-05T04:22:44.8053355' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (146, 61, 0, 1, CAST(N'2026-04-05T04:33:21.5309439' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (147, 61, 1, 4, CAST(N'2026-04-05T04:33:25.1615872' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (148, 62, 0, 1, CAST(N'2026-04-05T04:35:28.9056942' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (149, 62, 1, 4, CAST(N'2026-04-05T04:35:32.5147528' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (150, 63, 0, 1, CAST(N'2026-04-05T04:38:33.6355521' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (151, 63, 1, 4, CAST(N'2026-04-05T04:38:53.4101338' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (152, 64, 0, 1, CAST(N'2026-04-05T04:42:24.2250317' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (153, 64, 1, 4, CAST(N'2026-04-05T04:42:52.2830323' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (154, 65, 0, 1, CAST(N'2026-04-05T04:48:29.7547565' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (155, 65, 1, 4, CAST(N'2026-04-05T04:48:39.2267326' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (156, 61, 4, 0, CAST(N'2026-04-05T05:02:31.4678916' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (157, 62, 4, 0, CAST(N'2026-04-05T05:02:32.1388642' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (158, 63, 4, 0, CAST(N'2026-04-05T05:02:32.7704980' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (159, 64, 4, 0, CAST(N'2026-04-05T05:02:33.3833695' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (160, 65, 4, 0, CAST(N'2026-04-05T05:02:34.3068938' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (161, 61, 0, 1, CAST(N'2026-04-05T05:44:26.6450797' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (162, 61, 1, 4, CAST(N'2026-04-05T05:44:29.7328555' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (163, 61, 4, 0, CAST(N'2026-04-05T05:44:50.3916404' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (164, 61, 0, 1, CAST(N'2026-04-05T05:48:29.6930423' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (165, 61, 1, 4, CAST(N'2026-04-05T05:49:01.4978953' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (166, 61, 4, 0, CAST(N'2026-04-05T05:54:38.0465269' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (167, 61, 0, 1, CAST(N'2026-04-05T05:55:43.6769401' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (168, 61, 1, 4, CAST(N'2026-04-05T05:56:12.8897924' AS DateTime2), NULL)
GO
INSERT [dbo].[room_status_logs] ([id], [room_id], [old_status], [new_status], [changed_at], [changed_by]) VALUES (169, 61, 4, 0, CAST(N'2026-04-05T05:56:45.6024289' AS DateTime2), NULL)
GO
SET IDENTITY_INSERT [dbo].[room_status_logs] OFF
GO
SET IDENTITY_INSERT [dbo].[room_types] ON 
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (1, 1, N'STD', N'Phòng Standard', CAST(500000.00 AS Decimal(15, 2)), 2, NULL, 1, 0, CAST(N'2026-03-28T03:25:07.8584007' AS DateTime2), CAST(N'2026-03-28T03:25:07.8584007' AS DateTime2), CAST(80000.00 AS Decimal(18, 2)), CAST(20000.00 AS Decimal(18, 2)), N'Single', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (10, 7, N'STD', N'Phòng Standard', CAST(500000.00 AS Decimal(15, 2)), 2, NULL, 1, 0, CAST(N'2026-03-28T23:33:13.5466667' AS DateTime2), CAST(N'2026-03-28T16:33:13.5482123' AS DateTime2), CAST(80000.00 AS Decimal(18, 2)), CAST(20000.00 AS Decimal(18, 2)), N'Single', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (11, 7, N'DLX', N'Phòng Deluxe', CAST(800000.00 AS Decimal(15, 2)), 2, NULL, 1, 0, CAST(N'2026-03-28T23:33:13.5466667' AS DateTime2), CAST(N'2026-03-28T16:33:13.5482123' AS DateTime2), CAST(150000.00 AS Decimal(18, 2)), CAST(40000.00 AS Decimal(18, 2)), N'Double', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (12, 7, N'VIP', N'Phòng VIP', CAST(1200000.00 AS Decimal(15, 2)), 4, NULL, 1, 0, CAST(N'2026-03-28T23:33:13.5466667' AS DateTime2), CAST(N'2026-03-28T16:33:13.5482123' AS DateTime2), CAST(250000.00 AS Decimal(18, 2)), CAST(60000.00 AS Decimal(18, 2)), N'King Size', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (13, 8, N'STD', N'Phòng Standard', CAST(500000.00 AS Decimal(15, 2)), 2, NULL, 1, 0, CAST(N'2026-03-28T23:33:13.5466667' AS DateTime2), CAST(N'2026-03-28T16:33:13.5482123' AS DateTime2), CAST(80000.00 AS Decimal(18, 2)), CAST(20000.00 AS Decimal(18, 2)), N'Single', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (14, 8, N'DLX', N'Phòng Deluxe', CAST(800000.00 AS Decimal(15, 2)), 2, NULL, 1, 0, CAST(N'2026-03-28T23:33:13.5466667' AS DateTime2), CAST(N'2026-03-28T16:33:13.5482123' AS DateTime2), CAST(150000.00 AS Decimal(18, 2)), CAST(40000.00 AS Decimal(18, 2)), N'Double', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (15, 8, N'VIP', N'Phòng VIP', CAST(1200000.00 AS Decimal(15, 2)), 4, NULL, 1, 0, CAST(N'2026-03-28T23:33:13.5466667' AS DateTime2), CAST(N'2026-03-28T16:33:13.5482123' AS DateTime2), CAST(250000.00 AS Decimal(18, 2)), CAST(60000.00 AS Decimal(18, 2)), N'King Size', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (16, 9, N'STD', N'Phòng Standard', CAST(500000.00 AS Decimal(15, 2)), 2, NULL, 1, 0, CAST(N'2026-03-28T23:33:13.5466667' AS DateTime2), CAST(N'2026-03-28T16:33:13.5482123' AS DateTime2), CAST(80000.00 AS Decimal(18, 2)), CAST(20000.00 AS Decimal(18, 2)), N'Single', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (17, 9, N'DLX', N'Phòng Deluxe', CAST(800000.00 AS Decimal(15, 2)), 2, NULL, 1, 0, CAST(N'2026-03-28T23:33:13.5466667' AS DateTime2), CAST(N'2026-03-28T16:33:13.5482123' AS DateTime2), CAST(150000.00 AS Decimal(18, 2)), CAST(40000.00 AS Decimal(18, 2)), N'Double', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (18, 9, N'VIP', N'Phòng VIP', CAST(1200000.00 AS Decimal(15, 2)), 4, NULL, 1, 0, CAST(N'2026-03-28T23:33:13.5466667' AS DateTime2), CAST(N'2026-03-28T16:33:13.5482123' AS DateTime2), CAST(250000.00 AS Decimal(18, 2)), CAST(60000.00 AS Decimal(18, 2)), N'King Size', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (19, 10, N'STD', N'Phòng Standard', CAST(500000.00 AS Decimal(15, 2)), 2, NULL, 1, 0, CAST(N'2026-03-28T23:33:13.5466667' AS DateTime2), CAST(N'2026-03-28T16:33:13.5482123' AS DateTime2), CAST(80000.00 AS Decimal(18, 2)), CAST(20000.00 AS Decimal(18, 2)), N'Single', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (20, 10, N'DLX', N'Phòng Deluxe', CAST(800000.00 AS Decimal(15, 2)), 2, NULL, 1, 0, CAST(N'2026-03-28T23:33:13.5466667' AS DateTime2), CAST(N'2026-03-28T16:33:13.5482123' AS DateTime2), CAST(150000.00 AS Decimal(18, 2)), CAST(40000.00 AS Decimal(18, 2)), N'Double', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (21, 10, N'VIP', N'Phòng VIP', CAST(1200000.00 AS Decimal(15, 2)), 4, NULL, 1, 0, CAST(N'2026-03-28T23:33:13.5466667' AS DateTime2), CAST(N'2026-03-28T16:33:13.5482123' AS DateTime2), CAST(250000.00 AS Decimal(18, 2)), CAST(60000.00 AS Decimal(18, 2)), N'King Size', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (22, 1, N'THUONG', N'Phòng thường', CAST(300000.00 AS Decimal(15, 2)), 1, N'có view biển', 1, 0, CAST(N'2026-03-29T04:37:10.9536387' AS DateTime2), CAST(N'2026-03-29T04:37:10.9536387' AS DateTime2), CAST(80000.00 AS Decimal(18, 2)), CAST(20000.00 AS Decimal(18, 2)), N'Single', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (23, 1, N'LUXYRY', N'phòng luxury', CAST(2000000.00 AS Decimal(15, 2)), 4, N'view biển', 1, 0, CAST(N'2026-03-29T07:54:56.4848419' AS DateTime2), CAST(N'2026-03-29T07:54:56.4848419' AS DateTime2), CAST(300000.00 AS Decimal(18, 2)), CAST(50000.00 AS Decimal(18, 2)), N'Double', 1)
GO
INSERT [dbo].[room_types] ([id], [branch_id], [code], [name], [base_price], [max_occupancy], [description], [is_active], [is_deleted], [created_at], [updated_at], [hourly_rate_first], [hourly_rate_extra], [bed_type], [bed_count]) VALUES (24, 10, N'THUONG', N'Phòng thường', CAST(250000.00 AS Decimal(15, 2)), 1, NULL, 1, 0, CAST(N'2026-03-29T14:09:35.8572698' AS DateTime2), CAST(N'2026-03-29T14:09:35.8572698' AS DateTime2), CAST(60000.00 AS Decimal(18, 2)), CAST(20000.00 AS Decimal(18, 2)), N'single', 1)
GO
SET IDENTITY_INSERT [dbo].[room_types] OFF
GO
SET IDENTITY_INSERT [dbo].[rooms] ON 
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (1, 1, 1, N'101', 1, 0, 28, NULL, 1, 0, CAST(N'2026-03-28T03:25:07.8597381' AS DateTime2), CAST(N'2026-04-04T09:14:00.9720769' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (12, 1, 1, N'102', 1, 0, 8, NULL, 1, 0, CAST(N'2026-03-28T08:02:31.5479632' AS DateTime2), CAST(N'2026-03-31T16:00:16.1761459' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (15, 1, 1, N'201', 2, 0, 2, NULL, 1, 0, CAST(N'2026-03-28T08:02:31.5603185' AS DateTime2), CAST(N'2026-03-28T08:40:34.0415169' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (16, 1, 1, N'202', 2, 0, 6, NULL, 1, 0, CAST(N'2026-03-28T08:02:31.5603185' AS DateTime2), CAST(N'2026-03-30T03:54:04.9013480' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (19, 1, 1, N'301', 3, 0, 2, NULL, 1, 0, CAST(N'2026-03-28T08:02:31.5613159' AS DateTime2), CAST(N'2026-03-28T15:36:01.9937084' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (20, 1, 1, N'302', 3, 0, 6, NULL, 1, 0, CAST(N'2026-03-28T08:02:31.5613159' AS DateTime2), CAST(N'2026-03-29T10:42:11.8649629' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (31, 7, 10, N'101', 1, 0, 6, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6800000' AS DateTime2), CAST(N'2026-04-04T06:13:07.5461546' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (32, 7, 10, N'102', 1, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6800000' AS DateTime2), CAST(N'2026-03-28T16:33:26.6812388' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (33, 7, 10, N'201', 2, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6800000' AS DateTime2), CAST(N'2026-03-28T16:33:26.6825114' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (34, 7, 10, N'202', 2, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6800000' AS DateTime2), CAST(N'2026-03-28T16:33:26.6825114' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (35, 7, 10, N'301', 3, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6800000' AS DateTime2), CAST(N'2026-03-28T16:33:26.6825114' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (36, 7, 10, N'302', 3, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6800000' AS DateTime2), CAST(N'2026-03-28T16:33:26.6825114' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (37, 7, 11, N'401', 4, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6800000' AS DateTime2), CAST(N'2026-03-28T16:33:26.6825114' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (38, 7, 11, N'402', 4, 0, 3, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6800000' AS DateTime2), CAST(N'2026-04-03T03:20:13.5447532' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (39, 7, 12, N'501', 5, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6800000' AS DateTime2), CAST(N'2026-03-28T16:33:26.6825114' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (40, 7, 12, N'502', 5, 0, 3, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6800000' AS DateTime2), CAST(N'2026-03-28T16:52:19.2487831' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (41, 8, 13, N'101', 1, 0, 7, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6800000' AS DateTime2), CAST(N'2026-04-04T06:13:59.9958087' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (42, 8, 13, N'102', 1, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6800000' AS DateTime2), CAST(N'2026-03-28T16:33:26.6835138' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (43, 8, 13, N'201', 2, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6835138' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (44, 8, 13, N'202', 2, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6835138' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (45, 8, 13, N'301', 3, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6835138' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (46, 8, 13, N'302', 3, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6835138' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (47, 8, 14, N'401', 4, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6845299' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (48, 8, 14, N'402', 4, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6845299' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (49, 8, 15, N'501', 5, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6845299' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (50, 8, 15, N'502', 5, 0, 3, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-04-02T03:09:32.9288986' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (51, 9, 16, N'101', 1, 0, 11, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-04-04T06:28:02.5868549' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (52, 9, 16, N'102', 1, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6845299' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (53, 9, 16, N'201', 2, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6845299' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (54, 9, 16, N'202', 2, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6845299' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (55, 9, 16, N'301', 3, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6855315' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (56, 9, 16, N'302', 3, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6855315' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (57, 9, 17, N'401', 4, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6855315' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (58, 9, 17, N'402', 4, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6855315' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (59, 9, 18, N'501', 5, 0, 3, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-29T17:09:13.6998985' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (60, 9, 18, N'502', 5, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-03-28T16:33:26.6855315' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (61, 10, 19, N'101', 1, 0, 36, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-04-05T05:56:45.6024289' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (62, 10, 19, N'102', 1, 0, 7, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-04-05T05:02:32.1388642' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (63, 10, 19, N'201', 2, 0, 4, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6833333' AS DateTime2), CAST(N'2026-04-05T05:02:32.7704980' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (64, 10, 19, N'202', 2, 0, 4, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6866667' AS DateTime2), CAST(N'2026-04-05T05:02:33.3833695' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (65, 10, 19, N'301', 3, 0, 4, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6866667' AS DateTime2), CAST(N'2026-04-05T05:02:34.3068938' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (66, 10, 19, N'302', 3, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6866667' AS DateTime2), CAST(N'2026-03-28T16:33:26.6865334' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (67, 10, 20, N'401', 4, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6866667' AS DateTime2), CAST(N'2026-03-28T16:33:26.6865334' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (68, 10, 20, N'402', 4, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6866667' AS DateTime2), CAST(N'2026-03-28T16:33:26.6865334' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (69, 10, 21, N'501', 5, 0, 1, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6866667' AS DateTime2), CAST(N'2026-03-28T16:33:26.6865334' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (70, 10, 21, N'502', 5, 0, 3, NULL, 1, 0, CAST(N'2026-03-28T23:33:26.6866667' AS DateTime2), CAST(N'2026-03-29T07:09:32.9474947' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (71, 1, 13, N'103', 1, 0, 2, N'có ban công', 1, 0, CAST(N'2026-03-29T04:42:27.0614105' AS DateTime2), CAST(N'2026-03-29T08:46:42.5195358' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (72, 1, 23, N'501', 5, 0, 34, N'view biển', 1, 0, CAST(N'2026-03-29T07:55:53.7871432' AS DateTime2), CAST(N'2026-03-29T14:01:45.5175287' AS DateTime2))
GO
INSERT [dbo].[rooms] ([id], [branch_id], [type_id], [room_number], [floor], [status], [version], [description], [is_active], [is_deleted], [created_at], [updated_at]) VALUES (73, 8, 24, N'109', 1, 0, 0, N'view rừng núi', 1, 0, CAST(N'2026-03-29T14:10:38.5604483' AS DateTime2), CAST(N'2026-03-29T14:10:38.5604483' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[rooms] OFF
GO
SET IDENTITY_INSERT [dbo].[service_usages] ON 
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (2, 6, 1, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-03-28T15:17:21.9376513' AS DateTime2), 0, CAST(N'2026-03-28T15:17:21.9376513' AS DateTime2), CAST(N'2026-03-28T15:17:21.9376513' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (3, 11, 8, 1, CAST(300000.00 AS Decimal(15, 2)), CAST(N'2026-03-28T15:34:11.8665209' AS DateTime2), 0, CAST(N'2026-03-28T15:34:11.8665209' AS DateTime2), CAST(N'2026-03-28T15:34:11.8665209' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (4, 11, 1, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-03-28T15:34:38.2048933' AS DateTime2), 0, CAST(N'2026-03-28T15:34:38.2048933' AS DateTime2), CAST(N'2026-03-28T15:34:38.2048933' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (5, 10, 1, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-03-28T15:46:21.1041547' AS DateTime2), 0, CAST(N'2026-03-28T15:46:21.1041547' AS DateTime2), CAST(N'2026-03-28T15:46:21.1041547' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (6, 12, 7, 1, CAST(50000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T04:56:26.6960105' AS DateTime2), 0, CAST(N'2026-03-29T04:56:26.6960105' AS DateTime2), CAST(N'2026-03-29T04:56:26.6960105' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (7, 27, 8, 2, CAST(300000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:05:13.1130961' AS DateTime2), 0, CAST(N'2026-03-29T10:05:13.1130961' AS DateTime2), CAST(N'2026-03-29T10:05:13.1130961' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (8, 27, 9, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:05:29.2983931' AS DateTime2), 0, CAST(N'2026-03-29T10:05:29.2983931' AS DateTime2), CAST(N'2026-03-29T10:05:29.2983931' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (9, 28, 7, 1, CAST(50000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:10:43.8747392' AS DateTime2), 0, CAST(N'2026-03-29T10:10:43.8747392' AS DateTime2), CAST(N'2026-03-29T10:10:43.8747392' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (10, 28, 9, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:10:47.7046453' AS DateTime2), 0, CAST(N'2026-03-29T10:10:47.7046453' AS DateTime2), CAST(N'2026-03-29T10:10:47.7046453' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (11, 29, 8, 1, CAST(300000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:13:02.7432353' AS DateTime2), 0, CAST(N'2026-03-29T10:13:02.7432353' AS DateTime2), CAST(N'2026-03-29T10:13:02.7432353' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (12, 29, 6, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:13:07.5059389' AS DateTime2), 0, CAST(N'2026-03-29T10:13:07.5059389' AS DateTime2), CAST(N'2026-03-29T10:13:07.5059389' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (13, 30, 6, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:24:14.3655757' AS DateTime2), 0, CAST(N'2026-03-29T10:24:14.3655757' AS DateTime2), CAST(N'2026-03-29T10:24:14.3655757' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (14, 30, 1, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:24:20.0573323' AS DateTime2), 0, CAST(N'2026-03-29T10:24:20.0573323' AS DateTime2), CAST(N'2026-03-29T10:24:20.0573323' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (15, 31, 9, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:26:42.0743639' AS DateTime2), 0, CAST(N'2026-03-29T10:26:42.0743639' AS DateTime2), CAST(N'2026-03-29T10:26:42.0743639' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (16, 31, 1, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:26:46.3628480' AS DateTime2), 0, CAST(N'2026-03-29T10:26:46.3628480' AS DateTime2), CAST(N'2026-03-29T10:26:46.3628480' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (17, 31, 7, 1, CAST(50000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:26:50.9514031' AS DateTime2), 0, CAST(N'2026-03-29T10:26:50.9514031' AS DateTime2), CAST(N'2026-03-29T10:26:50.9514031' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (18, 32, 5, 1, CAST(10000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:31:23.5869733' AS DateTime2), 0, CAST(N'2026-03-29T10:31:23.5869733' AS DateTime2), CAST(N'2026-03-29T10:31:23.5869733' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (19, 32, 1, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:31:25.9882551' AS DateTime2), 0, CAST(N'2026-03-29T10:31:25.9882551' AS DateTime2), CAST(N'2026-03-29T10:31:25.9882551' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (20, 32, 9, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:31:27.7565988' AS DateTime2), 0, CAST(N'2026-03-29T10:31:27.7565988' AS DateTime2), CAST(N'2026-03-29T10:31:27.7565988' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (21, 33, 1, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:32:44.4451151' AS DateTime2), 0, CAST(N'2026-03-29T10:32:44.4451151' AS DateTime2), CAST(N'2026-03-29T10:32:44.4451151' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (22, 34, 7, 1, CAST(50000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:41:55.7957908' AS DateTime2), 0, CAST(N'2026-03-29T10:41:55.7957908' AS DateTime2), CAST(N'2026-03-29T10:41:55.7957908' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (23, 34, 9, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T10:41:59.9191696' AS DateTime2), 0, CAST(N'2026-03-29T10:41:59.9191696' AS DateTime2), CAST(N'2026-03-29T10:41:59.9191696' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (24, 33, 1, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T14:01:27.0804641' AS DateTime2), 0, CAST(N'2026-03-29T14:01:27.0804641' AS DateTime2), CAST(N'2026-03-29T14:01:27.0804641' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (25, 35, 8, 1, CAST(300000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T14:03:52.9902731' AS DateTime2), 0, CAST(N'2026-03-29T14:03:52.9902731' AS DateTime2), CAST(N'2026-03-29T14:03:52.9902731' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (26, 35, 7, 1, CAST(50000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T14:06:01.8626507' AS DateTime2), 0, CAST(N'2026-03-29T14:06:01.8626507' AS DateTime2), CAST(N'2026-03-29T14:06:01.8626507' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (27, 36, 7, 1, CAST(50000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T15:19:46.5484022' AS DateTime2), 0, CAST(N'2026-03-29T15:19:46.5484022' AS DateTime2), CAST(N'2026-03-29T15:19:46.5484022' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (28, 36, 9, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T15:19:51.4565885' AS DateTime2), 0, CAST(N'2026-03-29T15:19:51.4565885' AS DateTime2), CAST(N'2026-03-29T15:19:51.4565885' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (29, 37, 6, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T15:26:36.2046745' AS DateTime2), 0, CAST(N'2026-03-29T15:26:36.2046745' AS DateTime2), CAST(N'2026-03-29T15:26:36.2046745' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (30, 38, 6, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-03-29T15:50:13.4424062' AS DateTime2), 0, CAST(N'2026-03-29T15:50:13.4424062' AS DateTime2), CAST(N'2026-03-29T15:50:13.4424062' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (31, 39, 9, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-03-30T03:53:34.8753302' AS DateTime2), 0, CAST(N'2026-03-30T03:53:34.8753302' AS DateTime2), CAST(N'2026-03-30T03:53:34.8753302' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (32, 43, 7, 1, CAST(50000.00 AS Decimal(15, 2)), CAST(N'2026-03-30T05:23:00.8598485' AS DateTime2), 0, CAST(N'2026-03-30T05:23:00.8598485' AS DateTime2), CAST(N'2026-03-30T05:23:00.8598485' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (33, 45, 6, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-03-31T01:38:28.1690939' AS DateTime2), 0, CAST(N'2026-03-31T01:38:28.1690939' AS DateTime2), CAST(N'2026-03-31T01:38:28.1690939' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (34, 45, 5, 1, CAST(10000.00 AS Decimal(15, 2)), CAST(N'2026-03-31T01:39:08.0943443' AS DateTime2), 0, CAST(N'2026-03-31T01:39:08.0943443' AS DateTime2), CAST(N'2026-03-31T01:39:08.0943443' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (35, 47, 1, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-04-01T13:55:21.0687240' AS DateTime2), 0, CAST(N'2026-04-01T13:55:21.0687240' AS DateTime2), CAST(N'2026-04-01T13:55:21.0687240' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (36, 48, 10, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-04-02T02:42:06.0826757' AS DateTime2), 0, CAST(N'2026-04-02T02:42:06.0826757' AS DateTime2), CAST(N'2026-04-02T02:42:06.0826757' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (37, 48, 6, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-04-02T02:44:49.6465535' AS DateTime2), 0, CAST(N'2026-04-02T02:44:49.6465535' AS DateTime2), CAST(N'2026-04-02T02:44:49.6465535' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (38, 49, 9, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-04-02T03:09:24.0595949' AS DateTime2), 0, CAST(N'2026-04-02T03:09:24.0595949' AS DateTime2), CAST(N'2026-04-02T03:09:24.0595949' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (39, 50, 9, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:20:06.7295943' AS DateTime2), 0, CAST(N'2026-04-03T03:20:06.7295943' AS DateTime2), CAST(N'2026-04-03T03:20:06.7295943' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (40, 51, 8, 1, CAST(300000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:55:15.6757644' AS DateTime2), 0, CAST(N'2026-04-03T03:55:15.6757644' AS DateTime2), CAST(N'2026-04-03T03:55:15.6757644' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (41, 51, 6, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:55:20.3494551' AS DateTime2), 0, CAST(N'2026-04-03T03:55:20.3494551' AS DateTime2), CAST(N'2026-04-03T03:55:20.3494551' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (42, 51, 1, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:55:22.4559584' AS DateTime2), 0, CAST(N'2026-04-03T03:55:22.4559584' AS DateTime2), CAST(N'2026-04-03T03:55:22.4559584' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (43, 51, 8, 1, CAST(300000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:55:27.6254076' AS DateTime2), 0, CAST(N'2026-04-03T03:55:27.6254076' AS DateTime2), CAST(N'2026-04-03T03:55:27.6254076' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (44, 51, 9, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:55:31.1366679' AS DateTime2), 0, CAST(N'2026-04-03T03:55:31.1366679' AS DateTime2), CAST(N'2026-04-03T03:55:31.1366679' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (45, 51, 5, 1, CAST(10000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:55:34.3556972' AS DateTime2), 0, CAST(N'2026-04-03T03:55:34.3556972' AS DateTime2), CAST(N'2026-04-03T03:55:34.3556972' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (46, 51, 10, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:55:37.6216111' AS DateTime2), 0, CAST(N'2026-04-03T03:55:37.6216111' AS DateTime2), CAST(N'2026-04-03T03:55:37.6216111' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (47, 51, 6, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:55:41.3408183' AS DateTime2), 0, CAST(N'2026-04-03T03:55:41.3408183' AS DateTime2), CAST(N'2026-04-03T03:55:41.3408183' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (48, 51, 1, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:55:43.4790827' AS DateTime2), 0, CAST(N'2026-04-03T03:55:43.4790827' AS DateTime2), CAST(N'2026-04-03T03:55:43.4790827' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (49, 51, 10, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:55:50.0678862' AS DateTime2), 0, CAST(N'2026-04-03T03:55:50.0678862' AS DateTime2), CAST(N'2026-04-03T03:55:50.0678862' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (50, 51, 8, 1, CAST(300000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:55:52.7996520' AS DateTime2), 0, CAST(N'2026-04-03T03:55:52.7996520' AS DateTime2), CAST(N'2026-04-03T03:55:52.7996520' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (51, 51, 8, 1, CAST(300000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:55:55.2858694' AS DateTime2), 0, CAST(N'2026-04-03T03:55:55.2858694' AS DateTime2), CAST(N'2026-04-03T03:55:55.2858694' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (52, 51, 8, 1, CAST(300000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:55:59.5751520' AS DateTime2), 0, CAST(N'2026-04-03T03:55:59.5751520' AS DateTime2), CAST(N'2026-04-03T03:55:59.5751520' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (53, 51, 8, 1, CAST(300000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:56:01.2303441' AS DateTime2), 0, CAST(N'2026-04-03T03:56:01.2303441' AS DateTime2), CAST(N'2026-04-03T03:56:01.2303441' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (54, 51, 8, 1, CAST(300000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T03:56:03.1895862' AS DateTime2), 0, CAST(N'2026-04-03T03:56:03.1895862' AS DateTime2), CAST(N'2026-04-03T03:56:03.1895862' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (55, 52, 8, 1, CAST(300000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T04:00:58.8780939' AS DateTime2), 0, CAST(N'2026-04-03T04:00:58.8780939' AS DateTime2), CAST(N'2026-04-03T04:00:58.8780939' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (56, 52, 9, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T04:01:02.7839306' AS DateTime2), 0, CAST(N'2026-04-03T04:01:02.7839306' AS DateTime2), CAST(N'2026-04-03T04:01:02.7839306' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (57, 52, 10, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T04:01:04.8618841' AS DateTime2), 0, CAST(N'2026-04-03T04:01:04.8618841' AS DateTime2), CAST(N'2026-04-03T04:01:04.8618841' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (58, 53, 10, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T04:25:12.8188350' AS DateTime2), 0, CAST(N'2026-04-03T04:25:12.8188350' AS DateTime2), CAST(N'2026-04-03T04:25:12.8188350' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (59, 54, 6, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T04:26:07.9804066' AS DateTime2), 0, CAST(N'2026-04-03T04:26:07.9804066' AS DateTime2), CAST(N'2026-04-03T04:26:07.9804066' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (60, 54, 6, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T04:26:34.5899438' AS DateTime2), 0, CAST(N'2026-04-03T04:26:34.5899438' AS DateTime2), CAST(N'2026-04-03T04:26:34.5899438' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (61, 53, 10, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T04:27:11.0971150' AS DateTime2), 0, CAST(N'2026-04-03T04:27:11.0971150' AS DateTime2), CAST(N'2026-04-03T04:27:11.0971150' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (62, 53, 10, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T04:28:02.9156999' AS DateTime2), 0, CAST(N'2026-04-03T04:28:02.9156999' AS DateTime2), CAST(N'2026-04-03T04:28:02.9156999' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (63, 54, 8, 1, CAST(300000.00 AS Decimal(15, 2)), CAST(N'2026-04-03T05:11:20.1162021' AS DateTime2), 0, CAST(N'2026-04-03T05:11:20.1162021' AS DateTime2), CAST(N'2026-04-03T05:11:20.1162021' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (64, 55, 11, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-04-04T05:59:05.5752579' AS DateTime2), 0, CAST(N'2026-04-04T05:59:05.5752579' AS DateTime2), CAST(N'2026-04-04T05:59:05.5752579' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (65, 58, 12, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-04-04T06:05:15.1921064' AS DateTime2), 0, CAST(N'2026-04-04T06:05:15.1921064' AS DateTime2), CAST(N'2026-04-04T06:05:15.1921064' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (66, 59, 13, 1, CAST(15000.00 AS Decimal(15, 2)), CAST(N'2026-04-04T06:11:06.9145239' AS DateTime2), 0, CAST(N'2026-04-04T06:11:06.9145239' AS DateTime2), CAST(N'2026-04-04T06:11:06.9145239' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (67, 60, 10, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-04-04T06:32:40.2293399' AS DateTime2), 0, CAST(N'2026-04-04T06:32:40.2293399' AS DateTime2), CAST(N'2026-04-04T06:32:40.2293399' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (68, 63, 8, 1, CAST(300000.00 AS Decimal(15, 2)), CAST(N'2026-04-04T09:11:11.6615681' AS DateTime2), 0, CAST(N'2026-04-04T09:11:11.6615681' AS DateTime2), CAST(N'2026-04-04T09:11:11.6615681' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (69, 73, 10, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-04-05T05:48:47.9096153' AS DateTime2), 0, CAST(N'2026-04-05T05:48:47.9096153' AS DateTime2), CAST(N'2026-04-05T05:48:47.9096153' AS DateTime2))
GO
INSERT [dbo].[service_usages] ([id], [booking_detail_id], [service_id], [quantity], [unit_price], [used_at], [is_deleted], [created_at], [updated_at]) VALUES (70, 74, 10, 1, CAST(20000.00 AS Decimal(15, 2)), CAST(N'2026-04-05T05:56:07.2380527' AS DateTime2), 0, CAST(N'2026-04-05T05:56:07.2380527' AS DateTime2), CAST(N'2026-04-05T05:56:07.2380527' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[service_usages] OFF
GO
SET IDENTITY_INSERT [dbo].[services] ON 
GO
INSERT [dbo].[services] ([id], [branch_id], [code], [name], [price], [unit], [is_active], [is_deleted], [created_at], [updated_at], [stock]) VALUES (1, 1, N'COKE', N'Coca Cola', CAST(20000.00 AS Decimal(15, 2)), N'Lon', 1, 0, CAST(N'2026-03-28T03:25:07.8606072' AS DateTime2), CAST(N'2026-04-03T05:10:33.5610299' AS DateTime2), 10)
GO
INSERT [dbo].[services] ([id], [branch_id], [code], [name], [price], [unit], [is_active], [is_deleted], [created_at], [updated_at], [stock]) VALUES (4, 1, N'PEPSI', N'Pepsi', CAST(20000.00 AS Decimal(15, 2)), N'Lon', 1, 1, CAST(N'2026-03-28T08:05:03.6622322' AS DateTime2), CAST(N'2026-04-02T02:40:27.9569243' AS DateTime2), NULL)
GO
INSERT [dbo].[services] ([id], [branch_id], [code], [name], [price], [unit], [is_active], [is_deleted], [created_at], [updated_at], [stock]) VALUES (5, 1, N'WATER', N'Nước suối', CAST(10000.00 AS Decimal(15, 2)), N'Chai', 1, 0, CAST(N'2026-03-28T08:05:03.6622322' AS DateTime2), CAST(N'2026-04-03T10:46:20.6847398' AS DateTime2), 10)
GO
INSERT [dbo].[services] ([id], [branch_id], [code], [name], [price], [unit], [is_active], [is_deleted], [created_at], [updated_at], [stock]) VALUES (6, 1, N'SNACK', N'Bánh Snack', CAST(15000.00 AS Decimal(15, 2)), N'Gói', 1, 0, CAST(N'2026-03-28T08:05:03.6622322' AS DateTime2), CAST(N'2026-04-03T04:23:27.1535162' AS DateTime2), 8)
GO
INSERT [dbo].[services] ([id], [branch_id], [code], [name], [price], [unit], [is_active], [is_deleted], [created_at], [updated_at], [stock]) VALUES (7, 1, N'LAUNDRY', N'Giặt ủi', CAST(50000.00 AS Decimal(15, 2)), N'Kg', 1, 0, CAST(N'2026-03-28T08:05:03.6622322' AS DateTime2), CAST(N'2026-04-03T05:10:38.8558021' AS DateTime2), 10)
GO
INSERT [dbo].[services] ([id], [branch_id], [code], [name], [price], [unit], [is_active], [is_deleted], [created_at], [updated_at], [stock]) VALUES (8, 1, N'SPA', N'Massage/Spa', CAST(300000.00 AS Decimal(15, 2)), N'Suất', 1, 0, CAST(N'2026-03-28T08:05:03.6622322' AS DateTime2), CAST(N'2026-04-03T10:46:01.4346943' AS DateTime2), 9)
GO
INSERT [dbo].[services] ([id], [branch_id], [code], [name], [price], [unit], [is_active], [is_deleted], [created_at], [updated_at], [stock]) VALUES (9, 1, N'NOODLE', N'Mì ly', CAST(15000.00 AS Decimal(15, 2)), N'Ly', 1, 0, CAST(N'2026-03-28T08:05:03.6622322' AS DateTime2), CAST(N'2026-04-03T10:46:13.6905094' AS DateTime2), 10)
GO
INSERT [dbo].[services] ([id], [branch_id], [code], [name], [price], [unit], [is_active], [is_deleted], [created_at], [updated_at], [stock]) VALUES (10, 10, N'PEPSI', N'Pepssi', CAST(20000.00 AS Decimal(15, 2)), N'lon', 1, 0, CAST(N'2026-04-02T02:41:20.9249047' AS DateTime2), CAST(N'2026-04-03T04:27:01.5469666' AS DateTime2), 5)
GO
INSERT [dbo].[services] ([id], [branch_id], [code], [name], [price], [unit], [is_active], [is_deleted], [created_at], [updated_at], [stock]) VALUES (11, 7, N'SNACK', N'Bánh Snack', CAST(15000.00 AS Decimal(15, 2)), N'bịch', 1, 0, CAST(N'2026-04-04T05:58:53.9403626' AS DateTime2), CAST(N'2026-04-04T05:58:53.9403626' AS DateTime2), 9)
GO
INSERT [dbo].[services] ([id], [branch_id], [code], [name], [price], [unit], [is_active], [is_deleted], [created_at], [updated_at], [stock]) VALUES (12, 8, N'SNACK', N'Bánh Snack', CAST(15000.00 AS Decimal(15, 2)), N'bịch', 1, 0, CAST(N'2026-04-04T06:04:26.2788208' AS DateTime2), CAST(N'2026-04-04T06:04:26.2788208' AS DateTime2), 9)
GO
INSERT [dbo].[services] ([id], [branch_id], [code], [name], [price], [unit], [is_active], [is_deleted], [created_at], [updated_at], [stock]) VALUES (13, 9, N'SNACK', N'Bánh Snack', CAST(15000.00 AS Decimal(15, 2)), N'bịch', 1, 0, CAST(N'2026-04-04T06:10:57.5861723' AS DateTime2), CAST(N'2026-04-04T06:10:57.5861723' AS DateTime2), 9)
GO
SET IDENTITY_INSERT [dbo].[services] OFF
GO
SET IDENTITY_INSERT [dbo].[users] ON 
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (1, 1, N'admin', N'$2a$10$YoH8T1Oi95w6ma/WolUjh.Xr4khcxiqFuyze/GEY8owIbpLnHwEDG', 0, 1, CAST(N'2026-04-05T06:02:37.1423556' AS DateTime2), 0, CAST(N'2026-03-28T03:25:07.8603007' AS DateTime2), CAST(N'2026-03-28T03:25:07.8603007' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (25, 32, N'letanQuangNgai', N'$2a$10$25e0JrIPzJf5zTLST.lh6eX1zKZ8/RJqKw0GjIV7zXotDPVSyf.zW', 2, 1, CAST(N'2026-04-04T09:31:58.8393982' AS DateTime2), 0, CAST(N'2026-04-03T07:45:53.0319867' AS DateTime2), CAST(N'2026-04-03T07:45:53.0319867' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (26, 33, N'letanQuan7', N'$2a$10$tCzLArTA861NJEVsX1cKxuA36jBk6OHZLPK2MeqEVkpPc2tjfSS3G', 2, 1, NULL, 0, CAST(N'2026-04-03T07:57:35.4213149' AS DateTime2), CAST(N'2026-04-03T07:57:35.4213149' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (27, 34, N'letanDaLat', N'$2a$10$UvI6IpXQFL2AFEADK7OjDOeqTBzidZa4a/9IcAkt7YrOfDGVHQgna', 2, 1, CAST(N'2026-04-03T08:03:03.8081902' AS DateTime2), 0, CAST(N'2026-04-03T08:00:18.5451254' AS DateTime2), CAST(N'2026-04-03T08:00:18.5451254' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (28, 35, N'letanVungTau', N'$2a$10$dJy9qX2VcZKfIULZp.42Xeok8YfWNoPNgsYXyah.pnClYMFcD28Yu', 2, 1, NULL, 0, CAST(N'2026-04-03T08:52:04.8508663' AS DateTime2), CAST(N'2026-04-03T08:52:04.8508663' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (29, 36, N'letanHaNoi', N'$2a$10$zRcWD.jElcbN.jqWzF5gJ.pmbdh1er3Sk6PU7U4QR20JdqpqBxZlK', 2, 1, CAST(N'2026-04-05T05:46:27.6692918' AS DateTime2), 0, CAST(N'2026-04-03T08:53:26.4437029' AS DateTime2), CAST(N'2026-04-03T08:53:26.4437029' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (30, 37, N'buongphongHaNoi', N'$2a$10$VTOztII4Ql3ZgpfrsyFkt.Uk9PJN7oKDbbC4xsJWsP0LPHE8RQbD2', 3, 1, CAST(N'2026-04-05T05:56:38.1362002' AS DateTime2), 0, CAST(N'2026-04-03T08:55:14.3729233' AS DateTime2), CAST(N'2026-04-03T08:55:14.3729233' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (31, 38, N'buongphongQuangNgai', N'$2a$10$eiVrQW3cvePWthEPzW2/ROuieni3v69x7iH8SyYOOOOCFCfXIzOEK', 3, 1, CAST(N'2026-04-04T09:11:45.2937423' AS DateTime2), 0, CAST(N'2026-04-03T08:56:22.3162029' AS DateTime2), CAST(N'2026-04-03T08:56:22.3162029' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (32, 39, N'buongphongQuan7', N'$2a$10$kLxWWQS9bN8TrJrva81Q4OScVgPqPIvlliO9AznyRaEVikr5n8Kxq', 3, 1, NULL, 0, CAST(N'2026-04-03T08:57:01.1438455' AS DateTime2), CAST(N'2026-04-03T08:57:01.1438455' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (33, 40, N'buongphongDaLat', N'$2a$10$RRQJzSdt1ZnYRL2IE0mjoenp4VTTvSEJZWdDYqYAmM5jYC8QWjUx.', 3, 1, NULL, 0, CAST(N'2026-04-03T08:57:43.2500041' AS DateTime2), CAST(N'2026-04-03T08:57:43.2500041' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (34, 41, N'buongphongVungTau', N'$2a$10$KL2y6dyN5aK21TjisbcooeZ3BYZ0GL4aBoGXUFBrJqQ2Y4SFDVlci', 3, 1, CAST(N'2026-04-04T07:30:58.4406606' AS DateTime2), 0, CAST(N'2026-04-03T08:58:28.9879288' AS DateTime2), CAST(N'2026-04-03T08:58:28.9879288' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (35, 42, N'ketoanQuangNgai', N'$2a$10$WPbhhECwUqbRFhdD/oqnKux.juY87EaFTcvj3zWqy17Vr46i/oWGO', 4, 1, NULL, 0, CAST(N'2026-04-03T09:01:21.0577701' AS DateTime2), CAST(N'2026-04-03T09:01:21.0577701' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (36, 43, N'ketoanQuan7', N'$2a$10$3V8fXHjtNByPBXgTUwOK4.135WJL.AbWSsVFp8H7l3p5TRFOvobaG', 4, 1, NULL, 0, CAST(N'2026-04-03T09:02:29.8789006' AS DateTime2), CAST(N'2026-04-03T09:02:29.8789006' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (37, 44, N'ketoanDaLat', N'$2a$10$ldUg8pplfIVmQ9u0S4rgKuvjxcsC8/80empW97g.axV4z11Qlo4Ji', 4, 1, NULL, 0, CAST(N'2026-04-03T09:03:46.8890557' AS DateTime2), CAST(N'2026-04-03T09:03:46.8890557' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (38, 45, N'ketoanVungTau', N'$2a$10$9WSfI/PDVJ1YYHEOAocrtOve3iVPos0FNkQLGwnTstfty14hLK5Zi', 4, 1, NULL, 0, CAST(N'2026-04-03T09:04:20.6949128' AS DateTime2), CAST(N'2026-04-03T09:04:20.6949128' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (39, 46, N'ketoanHaNoi', N'$2a$10$ASW4h3pRPAbN1Nv9C2PMg.66.eO55taACfBKUkRHfXHi7jQMxQemm', 4, 1, CAST(N'2026-04-05T05:49:55.3877387' AS DateTime2), 0, CAST(N'2026-04-03T09:05:00.4730351' AS DateTime2), CAST(N'2026-04-03T09:05:00.4730351' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (40, 47, N'quanliQuangNgai', N'$2a$10$WafjY.xGlGCvSz8fbBxTA.4I03BQM71yTxdmfQv8aPZPq2ULOoRsW', 1, 1, NULL, 0, CAST(N'2026-04-03T09:06:15.9011826' AS DateTime2), CAST(N'2026-04-03T09:06:15.9011826' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (41, 48, N'quanliQuan7', N'$2a$10$MxQylltfbphmhGq.zSCyK./HqluuPwvkGAfsoo0pewxQKLtQDY2YG', 1, 1, NULL, 0, CAST(N'2026-04-03T09:07:41.7233055' AS DateTime2), CAST(N'2026-04-03T09:07:41.7233055' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (42, 49, N'quanliDaLat', N'$2a$10$BMT7N9NVCxiVXPk5GL.Z2eMXNiLzRvoVFFt07JOq70kep0oFnIY2y', 1, 1, NULL, 0, CAST(N'2026-04-03T09:08:36.6942133' AS DateTime2), CAST(N'2026-04-03T09:08:36.6942133' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (43, 50, N'quanliVungTau', N'$2a$10$vh.CDtyDjLeMutIQ88Vfo.C/t7sy6KULBJhd4XrSbD3OPVftEzJoS', 1, 1, NULL, 0, CAST(N'2026-04-03T09:09:07.5461571' AS DateTime2), CAST(N'2026-04-03T09:09:07.5461571' AS DateTime2))
GO
INSERT [dbo].[users] ([id], [employee_id], [username], [password_hash], [role], [is_active], [last_login], [is_deleted], [created_at], [updated_at]) VALUES (44, 51, N'quanliHaNoi', N'$2a$10$8MALJ/guq45JgeSnnloYO..HacAG4Qf5.xpHMqGdAsXkxRUqSDQva', 1, 1, CAST(N'2026-04-05T05:50:47.3847028' AS DateTime2), 0, CAST(N'2026-04-03T09:09:36.7217567' AS DateTime2), CAST(N'2026-04-03T09:09:36.7217567' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[users] OFF
GO
/****** Object:  Index [IX_bd_room_dates]    Script Date: 05/04/2026 1:15:39 CH ******/
CREATE NONCLUSTERED INDEX [IX_bd_room_dates] ON [dbo].[booking_details]
(
	[room_id] ASC,
	[checkin_date] ASC,
	[checkout_date] ASC
)
INCLUDE([status]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__booking___5DE3EC82723092D6]    Script Date: 05/04/2026 1:15:39 CH ******/
ALTER TABLE [dbo].[booking_groups] ADD UNIQUE NONCLUSTERED 
(
	[booking_no] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_booking_groups_status]    Script Date: 05/04/2026 1:15:39 CH ******/
CREATE NONCLUSTERED INDEX [IX_booking_groups_status] ON [dbo].[booking_groups]
(
	[status] ASC,
	[branch_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__branches__357D4CF97992844C]    Script Date: 05/04/2026 1:15:39 CH ******/
ALTER TABLE [dbo].[branches] ADD UNIQUE NONCLUSTERED 
(
	[code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__customer__490B7A20C925D0F4]    Script Date: 05/04/2026 1:15:39 CH ******/
ALTER TABLE [dbo].[customers] ADD UNIQUE NONCLUSTERED 
(
	[id_card] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_customers_id_doc]    Script Date: 05/04/2026 1:15:39 CH ******/
CREATE NONCLUSTERED INDEX [IX_customers_id_doc] ON [dbo].[customers]
(
	[id_card] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_dr_type_active]    Script Date: 05/04/2026 1:15:39 CH ******/
CREATE NONCLUSTERED INDEX [IX_dr_type_active] ON [dbo].[discount_rules]
(
	[type] ASC,
	[is_active] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_employee_no_active]    Script Date: 05/04/2026 1:15:39 CH ******/
CREATE UNIQUE NONCLUSTERED INDEX [UQ_employee_no_active] ON [dbo].[employees]
(
	[employee_no] ASC
)
WHERE ([is_deleted]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_ii_invoice]    Script Date: 05/04/2026 1:15:39 CH ******/
CREATE NONCLUSTERED INDEX [IX_ii_invoice] ON [dbo].[invoice_items]
(
	[invoice_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__invoices__F58CA1E2C38BF838]    Script Date: 05/04/2026 1:15:39 CH ******/
ALTER TABLE [dbo].[invoices] ADD UNIQUE NONCLUSTERED 
(
	[invoice_no] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_payments_invoice]    Script Date: 05/04/2026 1:15:39 CH ******/
CREATE NONCLUSTERED INDEX [IX_payments_invoice] ON [dbo].[payments]
(
	[invoice_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_rt_user]    Script Date: 05/04/2026 1:15:39 CH ******/
CREATE NONCLUSTERED INDEX [IX_rt_user] ON [dbo].[refresh_tokens]
(
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_rt_code_branch]    Script Date: 05/04/2026 1:15:39 CH ******/
ALTER TABLE [dbo].[room_types] ADD  CONSTRAINT [UQ_rt_code_branch] UNIQUE NONCLUSTERED 
(
	[branch_id] ASC,
	[code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_room_num]    Script Date: 05/04/2026 1:15:39 CH ******/
ALTER TABLE [dbo].[rooms] ADD  CONSTRAINT [UQ_room_num] UNIQUE NONCLUSTERED 
(
	[branch_id] ASC,
	[room_number] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_rooms_status]    Script Date: 05/04/2026 1:15:39 CH ******/
CREATE NONCLUSTERED INDEX [IX_rooms_status] ON [dbo].[rooms]
(
	[branch_id] ASC,
	[status] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_service_code_branch]    Script Date: 05/04/2026 1:15:39 CH ******/
ALTER TABLE [dbo].[services] ADD  CONSTRAINT [UQ_service_code_branch] UNIQUE NONCLUSTERED 
(
	[branch_id] ASC,
	[code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [UQ__users__C52E0BA9F8D7CB34]    Script Date: 05/04/2026 1:15:39 CH ******/
ALTER TABLE [dbo].[users] ADD UNIQUE NONCLUSTERED 
(
	[employee_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__users__F3DBC5727E5EBA59]    Script Date: 05/04/2026 1:15:39 CH ******/
ALTER TABLE [dbo].[users] ADD UNIQUE NONCLUSTERED 
(
	[username] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[booking_details] ADD  DEFAULT ((1)) FOR [number_of_guests]
GO
ALTER TABLE [dbo].[booking_details] ADD  DEFAULT ((1)) FOR [adult_count]
GO
ALTER TABLE [dbo].[booking_details] ADD  DEFAULT ((0)) FOR [child_count]
GO
ALTER TABLE [dbo].[booking_details] ADD  DEFAULT ((1)) FOR [status]
GO
ALTER TABLE [dbo].[booking_details] ADD  DEFAULT ((0)) FOR [version]
GO
ALTER TABLE [dbo].[booking_details] ADD  DEFAULT ((0)) FOR [is_deleted]
GO
ALTER TABLE [dbo].[booking_details] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[booking_details] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[booking_groups] ADD  DEFAULT ((0)) FOR [status]
GO
ALTER TABLE [dbo].[booking_groups] ADD  DEFAULT ((0)) FOR [total_amount]
GO
ALTER TABLE [dbo].[booking_groups] ADD  DEFAULT ((0)) FOR [discount_amount]
GO
ALTER TABLE [dbo].[booking_groups] ADD  DEFAULT ((0)) FOR [is_deleted]
GO
ALTER TABLE [dbo].[booking_groups] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[booking_groups] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[branches] ADD  DEFAULT ((3)) FOR [star_rating]
GO
ALTER TABLE [dbo].[branches] ADD  DEFAULT ((1)) FOR [is_active]
GO
ALTER TABLE [dbo].[branches] ADD  DEFAULT ((0)) FOR [is_deleted]
GO
ALTER TABLE [dbo].[branches] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[branches] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[customers] ADD  DEFAULT ((0)) FOR [gender]
GO
ALTER TABLE [dbo].[customers] ADD  DEFAULT (N'Việt Nam') FOR [nationality]
GO
ALTER TABLE [dbo].[customers] ADD  DEFAULT ((0)) FOR [customer_type]
GO
ALTER TABLE [dbo].[customers] ADD  DEFAULT ((0)) FOR [is_deleted]
GO
ALTER TABLE [dbo].[customers] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[customers] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[discount_rules] ADD  DEFAULT ((1)) FOR [is_active]
GO
ALTER TABLE [dbo].[discount_rules] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[discount_rules] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[employees] ADD  DEFAULT ((1)) FOR [is_active]
GO
ALTER TABLE [dbo].[employees] ADD  DEFAULT ((0)) FOR [is_deleted]
GO
ALTER TABLE [dbo].[employees] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[employees] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[invoice_items] ADD  DEFAULT ((1)) FOR [quantity]
GO
ALTER TABLE [dbo].[invoice_items] ADD  DEFAULT ((0)) FOR [is_deleted]
GO
ALTER TABLE [dbo].[invoice_items] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[invoice_items] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[invoices] ADD  DEFAULT ((0)) FOR [grand_total]
GO
ALTER TABLE [dbo].[invoices] ADD  DEFAULT ((0)) FOR [tax_amount]
GO
ALTER TABLE [dbo].[invoices] ADD  DEFAULT ((0)) FOR [paid_amount]
GO
ALTER TABLE [dbo].[invoices] ADD  DEFAULT ((0)) FOR [status]
GO
ALTER TABLE [dbo].[invoices] ADD  DEFAULT ((0)) FOR [is_deleted]
GO
ALTER TABLE [dbo].[invoices] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[invoices] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[payments] ADD  DEFAULT (sysutcdatetime()) FOR [payment_time]
GO
ALTER TABLE [dbo].[payments] ADD  DEFAULT ((0)) FOR [is_deleted]
GO
ALTER TABLE [dbo].[payments] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[payments] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[refresh_tokens] ADD  DEFAULT ((0)) FOR [is_revoked]
GO
ALTER TABLE [dbo].[refresh_tokens] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[room_status_logs] ADD  DEFAULT (sysutcdatetime()) FOR [changed_at]
GO
ALTER TABLE [dbo].[room_types] ADD  DEFAULT ((2)) FOR [max_occupancy]
GO
ALTER TABLE [dbo].[room_types] ADD  DEFAULT ((1)) FOR [is_active]
GO
ALTER TABLE [dbo].[room_types] ADD  DEFAULT ((0)) FOR [is_deleted]
GO
ALTER TABLE [dbo].[room_types] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[room_types] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[rooms] ADD  DEFAULT ((1)) FOR [floor]
GO
ALTER TABLE [dbo].[rooms] ADD  DEFAULT ((0)) FOR [status]
GO
ALTER TABLE [dbo].[rooms] ADD  DEFAULT ((0)) FOR [version]
GO
ALTER TABLE [dbo].[rooms] ADD  DEFAULT ((1)) FOR [is_active]
GO
ALTER TABLE [dbo].[rooms] ADD  DEFAULT ((0)) FOR [is_deleted]
GO
ALTER TABLE [dbo].[rooms] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[rooms] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[service_usages] ADD  DEFAULT ((1)) FOR [quantity]
GO
ALTER TABLE [dbo].[service_usages] ADD  DEFAULT (sysutcdatetime()) FOR [used_at]
GO
ALTER TABLE [dbo].[service_usages] ADD  DEFAULT ((0)) FOR [is_deleted]
GO
ALTER TABLE [dbo].[service_usages] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[service_usages] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[services] ADD  DEFAULT (N'lần') FOR [unit]
GO
ALTER TABLE [dbo].[services] ADD  DEFAULT ((1)) FOR [is_active]
GO
ALTER TABLE [dbo].[services] ADD  DEFAULT ((0)) FOR [is_deleted]
GO
ALTER TABLE [dbo].[services] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[services] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[services] ADD  DEFAULT (NULL) FOR [stock]
GO
ALTER TABLE [dbo].[users] ADD  DEFAULT ((2)) FOR [role]
GO
ALTER TABLE [dbo].[users] ADD  DEFAULT ((1)) FOR [is_active]
GO
ALTER TABLE [dbo].[users] ADD  DEFAULT ((0)) FOR [is_deleted]
GO
ALTER TABLE [dbo].[users] ADD  DEFAULT (sysutcdatetime()) FOR [created_at]
GO
ALTER TABLE [dbo].[users] ADD  DEFAULT (sysutcdatetime()) FOR [updated_at]
GO
ALTER TABLE [dbo].[booking_details]  WITH CHECK ADD  CONSTRAINT [FK_bd_cust] FOREIGN KEY([customer_id])
REFERENCES [dbo].[customers] ([id])
GO
ALTER TABLE [dbo].[booking_details] CHECK CONSTRAINT [FK_bd_cust]
GO
ALTER TABLE [dbo].[booking_details]  WITH CHECK ADD  CONSTRAINT [FK_bd_group] FOREIGN KEY([booking_group_id])
REFERENCES [dbo].[booking_groups] ([id])
GO
ALTER TABLE [dbo].[booking_details] CHECK CONSTRAINT [FK_bd_group]
GO
ALTER TABLE [dbo].[booking_details]  WITH CHECK ADD  CONSTRAINT [FK_bd_room] FOREIGN KEY([room_id])
REFERENCES [dbo].[rooms] ([id])
GO
ALTER TABLE [dbo].[booking_details] CHECK CONSTRAINT [FK_bd_room]
GO
ALTER TABLE [dbo].[booking_groups]  WITH CHECK ADD  CONSTRAINT [FK_bg_branch] FOREIGN KEY([branch_id])
REFERENCES [dbo].[branches] ([id])
GO
ALTER TABLE [dbo].[booking_groups] CHECK CONSTRAINT [FK_bg_branch]
GO
ALTER TABLE [dbo].[booking_groups]  WITH CHECK ADD  CONSTRAINT [FK_bg_cust] FOREIGN KEY([primary_customer_id])
REFERENCES [dbo].[customers] ([id])
GO
ALTER TABLE [dbo].[booking_groups] CHECK CONSTRAINT [FK_bg_cust]
GO
ALTER TABLE [dbo].[discount_rules]  WITH CHECK ADD  CONSTRAINT [FK_dr_branch] FOREIGN KEY([branch_id])
REFERENCES [dbo].[branches] ([id])
GO
ALTER TABLE [dbo].[discount_rules] CHECK CONSTRAINT [FK_dr_branch]
GO
ALTER TABLE [dbo].[employees]  WITH CHECK ADD  CONSTRAINT [FK_emp_branch] FOREIGN KEY([branch_id])
REFERENCES [dbo].[branches] ([id])
GO
ALTER TABLE [dbo].[employees] CHECK CONSTRAINT [FK_emp_branch]
GO
ALTER TABLE [dbo].[invoice_items]  WITH CHECK ADD  CONSTRAINT [FK_ii_inv] FOREIGN KEY([invoice_id])
REFERENCES [dbo].[invoices] ([id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[invoice_items] CHECK CONSTRAINT [FK_ii_inv]
GO
ALTER TABLE [dbo].[invoices]  WITH CHECK ADD  CONSTRAINT [FK_inv_bg] FOREIGN KEY([booking_group_id])
REFERENCES [dbo].[booking_groups] ([id])
GO
ALTER TABLE [dbo].[invoices] CHECK CONSTRAINT [FK_inv_bg]
GO
ALTER TABLE [dbo].[invoices]  WITH CHECK ADD  CONSTRAINT [FK_inv_branch] FOREIGN KEY([branch_id])
REFERENCES [dbo].[branches] ([id])
GO
ALTER TABLE [dbo].[invoices] CHECK CONSTRAINT [FK_inv_branch]
GO
ALTER TABLE [dbo].[payments]  WITH CHECK ADD  CONSTRAINT [FK_p_inv] FOREIGN KEY([invoice_id])
REFERENCES [dbo].[invoices] ([id])
GO
ALTER TABLE [dbo].[payments] CHECK CONSTRAINT [FK_p_inv]
GO
ALTER TABLE [dbo].[refresh_tokens]  WITH CHECK ADD  CONSTRAINT [FK_rt_user] FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([id])
GO
ALTER TABLE [dbo].[refresh_tokens] CHECK CONSTRAINT [FK_rt_user]
GO
ALTER TABLE [dbo].[room_status_logs]  WITH CHECK ADD  CONSTRAINT [FK_rsl_r] FOREIGN KEY([room_id])
REFERENCES [dbo].[rooms] ([id])
GO
ALTER TABLE [dbo].[room_status_logs] CHECK CONSTRAINT [FK_rsl_r]
GO
ALTER TABLE [dbo].[room_types]  WITH CHECK ADD  CONSTRAINT [FK_rt_branch] FOREIGN KEY([branch_id])
REFERENCES [dbo].[branches] ([id])
GO
ALTER TABLE [dbo].[room_types] CHECK CONSTRAINT [FK_rt_branch]
GO
ALTER TABLE [dbo].[rooms]  WITH CHECK ADD  CONSTRAINT [FK_r_branch] FOREIGN KEY([branch_id])
REFERENCES [dbo].[branches] ([id])
GO
ALTER TABLE [dbo].[rooms] CHECK CONSTRAINT [FK_r_branch]
GO
ALTER TABLE [dbo].[rooms]  WITH CHECK ADD  CONSTRAINT [FK_r_type] FOREIGN KEY([type_id])
REFERENCES [dbo].[room_types] ([id])
GO
ALTER TABLE [dbo].[rooms] CHECK CONSTRAINT [FK_r_type]
GO
ALTER TABLE [dbo].[service_usages]  WITH CHECK ADD  CONSTRAINT [FK_su_bd] FOREIGN KEY([booking_detail_id])
REFERENCES [dbo].[booking_details] ([id])
GO
ALTER TABLE [dbo].[service_usages] CHECK CONSTRAINT [FK_su_bd]
GO
ALTER TABLE [dbo].[service_usages]  WITH CHECK ADD  CONSTRAINT [FK_su_s] FOREIGN KEY([service_id])
REFERENCES [dbo].[services] ([id])
GO
ALTER TABLE [dbo].[service_usages] CHECK CONSTRAINT [FK_su_s]
GO
ALTER TABLE [dbo].[services]  WITH CHECK ADD  CONSTRAINT [FK_s_branch] FOREIGN KEY([branch_id])
REFERENCES [dbo].[branches] ([id])
GO
ALTER TABLE [dbo].[services] CHECK CONSTRAINT [FK_s_branch]
GO
ALTER TABLE [dbo].[users]  WITH CHECK ADD  CONSTRAINT [FK_users_emp] FOREIGN KEY([employee_id])
REFERENCES [dbo].[employees] ([id])
GO
ALTER TABLE [dbo].[users] CHECK CONSTRAINT [FK_users_emp]
GO
ALTER TABLE [dbo].[booking_details]  WITH CHECK ADD  CONSTRAINT [CHK_bd_date] CHECK  (([checkout_date]>[checkin_date]))
GO
ALTER TABLE [dbo].[booking_details] CHECK CONSTRAINT [CHK_bd_date]
GO
ALTER TABLE [dbo].[booking_groups]  WITH CHECK ADD CHECK  (([status]=(4) OR [status]=(3) OR [status]=(2) OR [status]=(1) OR [status]=(0)))
GO
ALTER TABLE [dbo].[branches]  WITH CHECK ADD CHECK  (([star_rating]>=(1) AND [star_rating]<=(5)))
GO
ALTER TABLE [dbo].[customers]  WITH CHECK ADD CHECK  (([gender]=(2) OR [gender]=(1) OR [gender]=(0)))
GO
ALTER TABLE [dbo].[discount_rules]  WITH CHECK ADD  CONSTRAINT [CHK_dr_type] CHECK  (([type]='STAY_LONGER' OR [type]='EARLY_BIRD'))
GO
ALTER TABLE [dbo].[discount_rules] CHECK CONSTRAINT [CHK_dr_type]
GO
ALTER TABLE [dbo].[invoice_items]  WITH CHECK ADD CHECK  (([quantity]>(0)))
GO
ALTER TABLE [dbo].[invoice_items]  WITH CHECK ADD CHECK  (([unit_price]>=(0)))
GO
ALTER TABLE [dbo].[invoices]  WITH CHECK ADD CHECK  (([grand_total]>=(0)))
GO
ALTER TABLE [dbo].[invoices]  WITH CHECK ADD CHECK  (([paid_amount]>=(0)))
GO
ALTER TABLE [dbo].[payments]  WITH CHECK ADD CHECK  (([amount]>(0)))
GO
ALTER TABLE [dbo].[room_types]  WITH CHECK ADD CHECK  (([base_price]>=(0)))
GO
ALTER TABLE [dbo].[rooms]  WITH CHECK ADD  CONSTRAINT [CHK_rooms_status] CHECK  (([status]=(4) OR [status]=(3) OR [status]=(2) OR [status]=(1) OR [status]=(0)))
GO
ALTER TABLE [dbo].[rooms] CHECK CONSTRAINT [CHK_rooms_status]
GO
ALTER TABLE [dbo].[service_usages]  WITH CHECK ADD CHECK  (([quantity]>(0)))
GO
ALTER TABLE [dbo].[service_usages]  WITH CHECK ADD CHECK  (([unit_price]>=(0)))
GO
ALTER TABLE [dbo].[services]  WITH CHECK ADD CHECK  (([price]>=(0)))
GO
ALTER TABLE [dbo].[users]  WITH CHECK ADD CHECK  (([role]=(4) OR [role]=(3) OR [role]=(2) OR [role]=(1) OR [role]=(0)))
GO
USE [master]
GO
ALTER DATABASE [HotelSaoViet] SET  READ_WRITE 
GO
