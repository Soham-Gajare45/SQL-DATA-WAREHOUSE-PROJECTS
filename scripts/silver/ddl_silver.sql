USE [DataWarehouse]
GO
/****** Object:  Table [Silver].[crm_cust_info]    Script Date: 12/12/2026 3:47:34 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Silver].[crm_cust_info](
	[cst_id] [int] NULL,
	[cst_key] [nvarchar](50) NULL,
	[cst_firstname] [nvarchar](50) NULL,
	[cst_lastname] [nvarchar](50) NULL,
	[cst_marita_status] [nvarchar](50) NULL,
	[cst_gender] [nvarchar](50) NULL,
	[cst_create_date] [date] NULL,
	[dwh_create_date] [datetime2](7) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [Silver].[crm_prd_info]    Script Date: 12/12/2026 3:47:34 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Silver].[crm_prd_info](
	[prd_id] [int] NULL,
	[cat_id] [nvarchar](50) NULL,
	[prd_key] [nvarchar](50) NULL,
	[prd_name] [nvarchar](50) NULL,
	[prd_cost] [int] NULL,
	[prd_line] [nvarchar](50) NULL,
	[prd_startdate] [date] NULL,
	[prd_lastdate] [date] NULL,
	[DWH_create_date] [datetime2](7) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [Silver].[crm_sales_details]    Script Date: 12/12/2026 3:47:34 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Silver].[crm_sales_details](
	[sls_ord_num] [nvarchar](50) NULL,
	[sls_prd_key] [nvarchar](50) NULL,
	[sls_cust_id] [int] NULL,
	[sls_order_date] [date] NULL,
	[sls_ship_date] [date] NULL,
	[sls_due_date] [date] NULL,
	[sls_sales] [int] NULL,
	[sls_quantity] [int] NULL,
	[sls_price] [int] NULL,
	[DWH_create_date] [datetime2](7) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [Silver].[erp_cust_az12]    Script Date: 12/12/2026 3:47:34 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Silver].[erp_cust_az12](
	[cid] [nvarchar](50) NULL,
	[bdate] [date] NULL,
	[gen] [nvarchar](50) NULL,
	[dwh_create_date] [datetime2](7) NULL
) ON [PRIMARY]
GO
/****** Object:  Table [Silver].[erp_loc_a101]    Script Date: 12/12/2026 3:47:34 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Silver].[erp_loc_a101](
	[cid] [nvarchar](50) NULL,
	[country] [nvarchar](50) NULL,
	[dwh_create_date] [datetime2](7) NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [Silver].[erp_px_cat_g1v2]    Script Date: 12/12/2026 3:47:34 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [Silver].[erp_px_cat_g1v2](
	[id] [nvarchar](50) NULL,
	[cat] [nvarchar](50) NULL,
	[subcat] [nvarchar](50) NULL,
	[maintenance] [nvarchar](50) NULL,
	[dwh_create_date] [datetime2](7) NOT NULL
) ON [PRIMARY]
GO
ALTER TABLE [Silver].[crm_cust_info] ADD  DEFAULT (getdate()) FOR [dwh_create_date]
GO
ALTER TABLE [Silver].[crm_prd_info] ADD  DEFAULT (getdate()) FOR [DWH_create_date]
GO
ALTER TABLE [Silver].[crm_sales_details] ADD  DEFAULT (getdate()) FOR [DWH_create_date]
GO
ALTER TABLE [Silver].[erp_cust_az12] ADD  DEFAULT (getdate()) FOR [dwh_create_date]
GO
ALTER TABLE [Silver].[erp_loc_a101] ADD  DEFAULT (sysdatetime()) FOR [dwh_create_date]
GO
ALTER TABLE [Silver].[erp_px_cat_g1v2] ADD  DEFAULT (getdate()) FOR [dwh_create_date]
GO

