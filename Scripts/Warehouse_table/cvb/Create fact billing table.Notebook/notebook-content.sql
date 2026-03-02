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

DROP TABLE [WH_Gold].[Target].[t_fact_billing]
CREATE TABLE [WH_Gold].[Target].[t_fact_billing]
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
) 


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
