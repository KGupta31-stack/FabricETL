-- Fabric notebook source

-- METADATA ********************

-- META {
-- META   "kernel_info": {
-- META     "name": "sqldatawarehouse"
-- META   },
-- META   "dependencies": {
-- META     "warehouse": {
-- META       "default_warehouse": "d14640c1-9512-9a2b-4c9e-a216cfbb0ad4",
-- META       "known_warehouses": [
-- META         {
-- META           "id": "d14640c1-9512-9a2b-4c9e-a216cfbb0ad4",
-- META           "type": "Datawarehouse"
-- META         }
-- META       ]
-- META     }
-- META   }
-- META }

-- CELL ********************

/*==========================================================================================================================================================
Table_Name :  [gold].[t_fact_financial]
author  : Dharmendra/Kulbhushan
created on : 16/12/2025

update log
sr	updated_on	    updated_by	ticket#		desc	
1    20251216     DK/KB       ititial     creating sp based on current logi.




=======================================================================================================================================================================*/
IF OBJECT_ID('gold.t_fact_financial', 'U') IS NULL
CREATE TABLE [gold].[t_fact_financial](
	[financial_key] BIGINT IDENTITY NOT NULL,
	[period_key] [int] NULL,
	[account_key] [int] NULL,
	[practice_key] [int] NULL,
	[cost_centre_key] [int] NULL,
	[customer_key] [int] NULL,
	[wbs_key] [int] NULL,
	[currency_key] [int] NULL,
	[vertical_key] [int] NULL,
	[company_key] [int] NULL,
	[fin_catg_code] [varchar](20) NULL,
	[location] [varchar](250) NULL,
	[key_fig] [numeric](20, 7) NULL,
	[acct_cat] [varchar](250) NULL,
	[acct_cat_nm] [varchar](250) NULL,
	[acct_sub_cat1] [varchar](250) NULL,
	[acct_sub_cat_nm1] [varchar](250) NULL,
	[acct_sub_cat2] [varchar](250) NULL,
	[acct_sub_cat_nm2] [varchar](250) NULL,
	[acct_sub_cat3] [varchar](250) NULL,
	[acct_sub_cat_nm3] [varchar](250) NULL,
	[acct_sub_cat4] [varchar](250) NULL,
	[acct_sub_cat_nm4] [varchar](250) NULL,
	[acct_sub_cat5] [varchar](250) NULL,
	[acct_sub_cat_nm5] [varchar](250) NULL,
	[band] [varchar](250) NULL,
	[geo] [varchar](250) NULL,
	[status] [varchar](250) NULL,
	[source_name] [varchar](250) NULL,
	[load_timestamp] datetime2(6) NULL,
	[update_timestamp] datetime2(6) NULL,
	[report_flag] [varchar](10) NULL,
	[modified_user_id] [varchar](250) NULL,
	[DeliveryL1] [varchar](250) NULL,
	[DeliveryL2] [varchar](250) NULL,
	[QuarterBE] [varchar](250) NULL,
	[CustomerGroupBE] [varchar](250) NULL,
	[SubIBUBE] [varchar](250) NULL)

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
