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


select * from Target.t_dim_period


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

 SELECT * FROM sys.tables WHERE name = 't_Delivery_Hierarchy' AND Schema_id = 8


 Select * from sys.alltables

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

IF NOT EXISTS (
    SELECT * FROM sys.tables WHERE name = 't_Delivery_Hierarchy' AND SCHEMA_ID 	= 8
)
BEGIN
CREATE TABLE [WH_Gold].[gold].[t_Delivery_Hierarchy](
	[ibu] [varchar](200) NULL,
	[SubIBU] [varchar](200) NULL,
	[CustomerGroup] [varchar](200) NULL,
	[IsInclude] [varchar](200) NULL,
	[DeliveryL1] [varchar](200) NULL,
	[DeliveryL2] [varchar](200) NULL,
	[loadtimestamp] [datetime2](6) NULL
)
END

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


IF NOT EXISTS (
    SELECT * FROM sys.tables WHERE name = 't_dim_wbs' AND SCHEMA_ID = 8
)
BEGIN
CREATE TABLE [WH_Gold].[gold].[t_dim_wbs]
(	
	[wbs_key] [BIGINT] IDENTITY NOT NULL,
	[wbs] [varchar](250) NULL,
	[wbs_name] [varchar](250) NULL,
	[wbs_projtype_ps] [varchar](250) NULL,
	[parent_wbs] [varchar](250) NULL,
	[parent_wbs_code] [varchar](250) NULL,
	[source_name] [varchar](250) NULL,
	[load_timestamp] [datetime2](6) NULL,
	[update_timestamp] [datetime2](6) NULL,
	[delete_flag] [varchar](5) NULL,
	[modified_user_id] [varchar](25) NULL,
	Legacy_wbs_key INT NULL
)END

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

IF NOT EXISTS (
    SELECT * FROM sys.tables WHERE name = 't_ref_cvb_period' AND SCHEMA_ID 	= 8
)
BEGIN

CREATE TABLE [WH_Gold].[gold].[t_ref_cvb_period](
	[period_key] [BIGINT] IDENTITY NOT NULL,
	[time] [varchar](20) NULL,
	[load_timestamp] [datetime2](6) NULL,
	Legacy_period_key int null
) END
GO

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

IF NOT EXISTS (
    SELECT * FROM sys.tables WHERE name = 't_fact_billing' AND SCHEMA_ID 	= 8
)
BEGIN
CREATE TABLE [WH_Gold].[gold].[t_fact_billing]
(
	[billing_key] [bigint] IDENTITY NOT NULL,
	[employee_key] [BIGINT] NULL,
	[customer_key] [BIGINT] NULL,
	[practice_key] [BIGINT] NULL,
	[cost_centre_key] [BIGINT] NULL,
	[wbs_key] [BIGINT] NULL,
	[company_key] [BIGINT] NULL,
	[vertical_key] [BIGINT] NULL,
	[period_key] [BIGINT] NULL,
	[empno] [varchar](max) NULL,
	[ba_1_unit] [varchar](max) NULL,
	[ba_1_fixed_contract] [varchar](max) NULL,
	[ba_2_unit] [varchar](max) NULL,
	[ba_2_fixed_contract] [varchar](max) NULL,
	[ba_3_unit] [varchar](max) NULL,
	[ba_3_fixed_contract] [varchar](max) NULL,
	[forced_billed] [varchar](max) NULL,
	[ctoc_curr] [varchar](max) NULL,
	[billing_status] [varchar](max) NULL,
	[contractual_shadow] [varchar](max) NULL,
	[fte] [decimal](20,5) NULL,
	[fte_days] [decimal](20,5) NULL,
	[fte_hrs] [decimal](20,5) NULL,
	[leave_fte] [decimal](20,5) NULL,
	[leave_days] [decimal](20,5) NULL,
	[leave_hrs] [decimal](20,5) NULL,
	[billable_fte] [decimal](20,5) NULL,
	[billable_days] [decimal](20,5) NULL,
	[billable_hrs] [decimal](20,5) NULL,
	[billed_fte] [decimal](20,5) NULL,
	[billed_days] [decimal](20,5) NULL,
	[billed_overtime_fte] [decimal](20,5) NULL,
	[billed_overtime_days] [decimal](20,5) NULL,
	[billed_ot_hr] [decimal](20,5) NULL,
	[total_billed_fte] [decimal](20,5) NULL,
	[total_billed_days] [decimal](20,5) NULL,
	[total_billed_hrs] [decimal](20,5) NULL,
	[ubr_b_adv_fte] [decimal](20,5) NULL,
	[ubr_b_adv_days] [decimal](20,5) NULL,
	[ubr_ba_overtime_fte] [decimal](20,5) NULL,
	[ubr_ba_overtime_days] [decimal](20,5) NULL,
	[ub_ba_ot_hrs] [decimal](20,5) NULL,
	[total_ubr_b_adv_fte] [decimal](20,5) NULL,
	[total_ubr_b_adv_days] [decimal](20,5) NULL,
	[total_ubr_b_adv_hrs] [decimal](20,5) NULL,
	[hr_ws_workdays] [smallint] NULL,
	[workdays_ex_sa_su] [smallint] NULL,
	[actual_workdays] [smallint] NULL,
	[nonengeffortdays_pcm] [decimal](20,5) NULL,
	[wrkaheadeffrtdys_pcm] [decimal](20,5) NULL,
	[billingamt_ctoc_curr] [decimal](20,5) NULL,
	[ub_billamt_ctoc_curr] [decimal](20,5) NULL,
	[billingamt_usd] [decimal](20,5) NULL,
	[ub_billingamt_usd] [decimal](20,5) NULL,
	[gm_percentage] [decimal](20,5) NULL,
	[unbilled_rev_gm_percentage] [decimal](20,5) NULL,
	[billed_hrs] [decimal](20,5) NULL,
	[ubr_ba_hrs] [decimal](20,5) NULL,
	[tot_b_u_fte] [decimal](20,5) NULL,
	[forcedbld] [varchar](max) NULL,
	[ctoc_curr_u_b_amt] [decimal](20,5) NULL,
	[u_ctoccur_u_b_amt] [decimal](20,5) NULL,
	[dis] [varchar](max) NULL,
	[org_total_ubr_b_adv_fte] [decimal](20,5) NULL,
	[adj_billed_fte] [decimal](20,5) NULL,
	[source_name] [varchar](max) NULL,
	[load_timestamp] [datetime2](6) NULL,
	[update_timestamp] [datetime2](6) NULL,
	[delete_flag] [varchar](max) NULL,
	[tot_bill_ub_amt_usd ] [float] NULL,
	[total_billed_ub_amt ] [float] NULL,
	[total_fte_billed_ub ] [float] NULL,
	[bill_adv_no_1 ] [varchar](max) NULL,
	[bill_adv_no_2 ] [varchar](max) NULL,
	[bill_adv_no_3 ] [varchar](max) NULL,
	[report_flag] [varchar](max) NULL,
	[org_unit] [varchar](256) NULL,
	[org_unit_name] [varchar](256) NULL,
	[DeliveryL1] [varchar](250) NULL,
	[DeliveryL2] [varchar](250) NULL,
	[Category] [varchar](250) NULL,
	[Value] [varchar](250) NULL,
	[QuarterBE] [varchar](250) NULL,
	Legacy_billing_key INT NULL
) END
GO

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

IF NOT EXISTS (
    SELECT * FROM sys.tables WHERE name = 't_dim_vertical' AND SCHEMA_ID 	= 8
)
BEGIN

CREATE TABLE [WH_Gold].[gold].[t_dim_vertical]
(
	[vertical_key] [bigint] IDENTITY NOT NULL,
	[vertical_code] [varchar](250) NULL,
	[vertical_desc] [varchar](250) NULL,
	[source_name] [varchar](250) NULL,
	[load_timestamp] [datetime2](6) NULL,
	[update_timestamp] [datetime2](6) NULL,
	[delete_flag] [varchar](5) NULL,
	[modified_user_id] [varchar](25) NULL,
	Legacy_vertical_key INT NULL
) END

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


IF NOT EXISTS (
    SELECT * FROM sys.tables WHERE name = 't_dim_practice' AND SCHEMA_ID 	= 8
)
BEGIN
CREATE TABLE [WH_Gold].[gold].[t_dim_practice]
(
	[practice_key] [bigint] IDENTITY NOT NULL,
	[practice_code] [varchar](20) NULL,
	[practice] [varchar](20) NULL,
	[practice_desc] [varchar](250) NULL,
	[group_practice] [varchar](250) NULL,
	[group_practice_desc] [varchar](250) NULL,
	[hbu] [varchar](50) NULL,
	[source_name] [varchar](250) NULL,
	[load_timestamp] [datetime2](6) NULL,
	[update_timestamp] [datetime2](6) NULL,
	[delete_flag] [varchar](5) NULL,
	[modified_user_id] [varchar](25) NULL,
	Legacy_practice_key INT NULL
) END
GO

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

IF NOT EXISTS (
    SELECT * FROM sys.tables WHERE name = 't_dim_company' AND SCHEMA_ID 	= 8
)
BEGIN
CREATE TABLE [WH_Gold].[gold].[t_dim_company]
(
	[company_key] [bigint] IDENTITY NOT NULL,
	[co_code] [varchar](250) NULL,
	[co_name] [varchar](250) NULL,
	[source_name] [varchar](250) NULL,
	[load_timestamp] [datetime2](6) NULL,
	[update_timestamp] [datetime2](6) NULL,
	[delete_flag] [varchar](250) NULL,
	[modified_user_id] [varchar](250) NULL,
	Legacy_company_key INT NULL
) END
GO

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

IF NOT EXISTS (
    SELECT * FROM sys.tables WHERE name = 't_dim_costcentre' AND SCHEMA_ID 	= 8
)
BEGIN
CREATE TABLE [WH_Gold].[gold].[t_dim_costcentre]
(
	[cost_centre_key ] [bigint] IDENTITY NOT NULL,
	[cost_centre] [varchar](250) NULL,
	[cost_centre_name] [varchar](250) NULL,
	[vertical_bu] [varchar](250) NULL,
	[vertical_du] [varchar](250) NULL,
	[cost_grp] [varchar](250) NULL,
	[cost_grp_desc] [varchar](250) NULL,
	[source_name] [varchar](250) NULL,
	[load_timestamp] [datetime2](6) NULL,
	[update_timestamp] [datetime2](6) NULL,
	[delete_flag] [varchar](5) NULL,
	[modified_user_id] [varchar](250) NULL,
	Legacy_cost_centre_key INT NULL
) END
GO

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

Drop table [WH_Gold].[gold].[t_dim_period]

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

IF NOT EXISTS (
    SELECT * FROM sys.tables WHERE name = 't_dim_period' AND SCHEMA_ID 	= 8
)
BEGIN
CREATE TABLE [WH_Gold].[gold].[t_dim_period]
(
	[System_period_key] [bigint] IDENTITY NOT NULL,
	 period_key INT NULL,
	[month] [varchar](15) NULL,
	[quarter] [varchar](20) NULL,
	[year] [varchar](20) NULL,
	[src_time] [varchar](20) NULL,
	[load_timestamp] [datetime2](6) NULL,
	
) END

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

-- Welcome to your new notebook
-- Type here in the cell editor to add code!
IF NOT EXISTS (
    SELECT * FROM sys.tables WHERE name = 't_dim_customer' AND SCHEMA_ID 	= 8
)
BEGIN
CREATE TABLE [WH_Gold].[gold].[t_dim_customer]
(
	[customer_key] [bigint] IDENTITY NOT NULL,
	[customer] [varchar](250) NULL,
	[cust_name] [varchar](250) NULL,
	[customer_group] [varchar](250) NULL,
	[customer_group_found] [varchar](250) NULL,
	[customer_group_cat] [varchar](250) NULL,
	[source_name] [varchar](250) NULL,
	[load_timestamp] [datetime2](6) NULL,
	[update_timestamp] [datetime2](6) NULL,
	[delete_flag] [varchar](20) NULL,
	[modified_user_id] [varchar](25) NULL,
	Legacy_customer_key INT NULL
) END
GO

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

IF NOT EXISTS (
    SELECT * FROM sys.tables WHERE name = 't_dim_employee' AND SCHEMA_ID 	= 8
)
BEGIN
CREATE TABLE [WH_Gold].[gold].[t_dim_employee]
(
	[employee_key] [bigint] IDENTITY NOT NULL,
	[empno] [varchar](10) NULL,
	[baseempno] [varchar](10) NULL,
	[time] [varchar](10) NULL,
	[dis] [varchar](15) NULL,
	[empgrp] [varchar](100) NULL,
	[trainee_category] [varchar](250) NULL,
	[prev_empno] [varchar](10) NULL,
	[empname] [varchar](250) NULL,
	[empband] [varchar](20) NULL,
	[emp_practice_cd] [varchar](20) NULL,
	[emp_practice] [varchar](250) NULL,
	[emp_group_practice] [varchar](100) NULL,
	[location] [varchar](250) NULL,
	[doj] [date] NULL,
	[leavingdate] [date] NULL,
	[doj_prevempno] [date] NULL,
	[employee_type] [varchar](250) NULL,
	[employee_subgroup] [varchar](250) NULL,
	[company_code] [varchar](250) NULL,
	[company_name] [varchar](250) NULL,
	[role_band] [varchar](250) NULL,
	[supervisor_empcode] [varchar](250) NULL,
	[supervisor_name] [varchar](250) NULL,
	[ntl_experience] [numeric](28,2) NULL,
	[previous_experience] [numeric](28,2) NULL,
	[total_experience] [numeric](28,2) NULL,
	[prev_employee_code] [varchar](250) NULL,
	[prev_doj] [varchar](250) NULL,
	[ipms_wbs_code] [varchar](250) NULL,
	[ipms_wbs_name] [varchar](250) NULL,
	[wbs_type] [varchar](250) NULL,
	[ipms_allocation_from_date] [date] NULL,
	[ipms_allocation_to_date] [date] NULL,
	[cost_centre] [varchar](250) NULL,
	[vbu] [varchar](250) NULL,
	[vdu] [varchar](250) NULL,
	[bu_cost_group] [varchar](250) NULL,
	[customer_code] [varchar](250) NULL,
	[customer_name] [varchar](250) NULL,
	[account_customer_group] [varchar](250) NULL,
	[effective_from] [date] NULL,
	[effective_to] [date] NULL,
	[effective_flag] [varchar](10) NULL,
	[emp_grp_pr_desc] [varchar](250) NULL,
	[emphorizontal] [varchar](250) NULL,
	[source_name] [varchar](250) NULL,
	[load_timestamp] [datetime2](6) NULL,
	[update_timestamp] [datetime2](6) NULL,
	[delete_flag] [varchar](10) NULL,
	[modified_user_id] [varchar](25) NULL,
	[hash_key] [varchar](250) NULL,
	Legacy_employee_key INT NULL
) END
GO


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

SELECT TOP (100) [period_key],
			[empno],
			[base_emp_no],
			[employee_name],
			[dis],
			[employee_group],
			[trainee_category],
			[previos_employee_no],
			[location],
			[employee_practice],
			[employee_group_practice],
			[hbu],
			[customer],
			[customer_name],
			[customer_group],
			[vertical_code],
			[vertical_description],
			[cost_centre],
			[vertical_bu],
			[vertical_du],
			[cost_group],
			[cost_group_description],
			[wbs_code],
			[wbs_name],
			[wbs_project_ps],
			[company_code],
			[company_name],
			[date_of_joining],
			[leaving_date],
			[previos_emp_no_doj],
			[employee_type],
			[month],
			[quarter],
			[year],
			[forced_billed],
			[ctoc_currency],
			[billing_status],
			[contractual_shadow],
			[fte],
			[fte_days],
			[fte_hours],
			[leave_fte],
			[leave_days],
			[leave_hours],
			[billable_fte],
			[billable_days],
			[billable_hours],
			[billed_fte],
			[billed_days],
			[billed_overtime_fte],
			[billed_overtime_days],
			[total_billed_days],
			[total_billed_hours],
			[ubr_b_adv_fte],
			[ubr_b_adv_days],
			[total_ubr_b_adv_fte],
			[total_ubr_b_adv_days],
			[total_ubr_b_adv_hours],
			[org_total_ubr_b_adv_fte],
			[hr_ws_workdays],
			[workdays_ex_sa_su],
			[actual_workdays],
			[nonengeffortdays_pcm],
			[workaheadeffortdays_pcm],
			[total_billed_fte],
			[bill_adv_no_1],
			[ba_1_unit],
			[ba_1_fixed_contract],
			[bill_adv_no_2],
			[ba_2_unit],
			[ba_2_fixed],
			[bill_adv_no_3],
			[ba_3_unit],
			[ba_3_fixed_contract],
			[report_flag],
			[adj_billed_fte],
			[effective_flag],
			[load_timestamp],
			[IsInclude],
			[DeliveryL1],
			[DeliveryL2],
			[category],
			[value],
			[quarterbe],
			[source_name]
FROM [WH_Gold].[mis].[v_utilization]

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
