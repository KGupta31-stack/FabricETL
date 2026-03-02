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
Proc_name : proc_fact_billing
author  : Dharmendra/Kulbhushan
Created On : 28/11/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    20251128     DK/KB       initial     creating sp based on current logic.
2	20251215	DK/KB			20251215	adding post sql script



exec proc_fact_billing

=======================================================================================================================================================================*/


CREATE OR ALTER             procedure proc_fact_billing
as
begin
--- getting data from staging
SELECT MANDT
	,TRIM(TIME) AS  TIME
	, TRIM(leading '0' from PERNR) AS PERNR, 
	CASE WHEN TRIM(WBS_C)='' THEN 'NA' 
		WHEN TRIM(WBS_C) IS NULL THEN 'NA' ELSE TRIM(WBS_C) END AS WBS_C
	,SRNO
	,PERCENTAGE as fte
	,WAERS as ctoc_curr
	,CALC_CTOC,ZPROJTYPE,ZPRPS_PROJTYPE,REM,REM2,BILL_NOT_FOUND,CTOC_CURR_UBILLAMT
	,UGM_PERCENT as unbilled_rev_gm_percentage
	,LVL,NAME,WBS_NM,
	CASE WHEN TRIM(LEADING '0' FROM KUNNR)='' THEN 'NA' 
		WHEN TRIM(LEADING '0' FROM KUNNR) IS NULL THEN 'NA' ELSE TRIM(LEADING '0' FROM KUNNR) END KUNNR
	,CASE WHEN TRIM(LEADING '0' FROM BPC_PRACTICECODE)='' THEN 'NA' 
			WHEN TRIM(LEADING '0' FROM BPC_PRACTICECODE) IS NULL THEN 'NA' ELSE TRIM(LEADING '0' FROM BPC_PRACTICECODE) END AS BPC_PRACTICECODE
	,CUST_NAME
	,CASE WHEN TRIM(BUKRS)='' THEN 'NA' WHEN TRIM(BUKRS) IS NULL THEN 'NA' ELSE TRIM(BUKRS) END AS BUKRS
	,CASE WHEN TRIM(BRSCH)='' THEN 'NA' WHEN TRIM(BRSCH) IS NULL THEN 'NA' ELSE TRIM(BRSCH) END AS BRSCH
	,BRTXT
	,CASE WHEN TRIM(LEADING '0' FROM PRCTR)='' THEN 'NA' 
			WHEN TRIM(LEADING '0' FROM PRCTR) IS NULL THEN 'NA' ELSE TRIM(LEADING '0' FROM PRCTR) END  AS PRCTR
	,COSTGRP,COSTGRP_DESC,AEDTM,UNAME
	,LEAV_DYS as leave_days
	,LEAV_HRS as leave_hrs
	,LEAV_FTE as leave_fte
	,MTH_BILD_DAYS as billed_days
	,MTH_BILD_FTE as billed_fte
	,MTH_BILD_OVRTM_DAYS as billed_overtime_days
	,MTH_BILD_OVRTM_FTE as billed_overtime_fte
	,MTH_BILD_TOT_DAYS as total_billed_days
	,MTH_BILD_TOT_FTE as adj_billed_fte--total_billed_fte
	,MTH_BILD_TOT_FTE as total_billed_fte--total_billed_fte
	, MTH_BILD_TOT_HRS as total_billed_hrs
	,WORKDAYS
	,FTE_DYS as fte_days
	, FTE_HRS
	,AVAIL_FTE as billable_fte
	, AVAIL_DYS as billable_days
	, AVAIL_HRS as billable_hrs
	, DIS, PERSG
	, NTL_EXP, PREV_EXP, TOT_EXP, DOJ, OLD_PERSNO, PTEXT, PSTRT, PENDE, STAFFING_FR,STAFFING_TO, BILL_RATE,BILL_CURR, LVDATE
 
 ,CASE WHEN TRIM(VERT_BU)='' THEN 'NA' 
		WHEN TRIM(VERT_BU) IS NULL THEN 'NA' ELSE TRIM(VERT_BU) END  AS VERT_BU
,VERT_DU, SUPV_CD, SUPV_NM, CUSTOMER_GRP, CUSTOMER_GRP_FND, RATEPERHOUR, PROV_BILL_STAT_DES,
 PROV_BILL_MTHYR, BILLING_STAT, UNBILLED_REM, BILLADVNUM1, BILLADVNUM2, BILLADVNUM3, EMP_PRACTICE, EMP_PRCT_DESC,
 EMP_GRP_PRCT, EMP_GRP_PR_DESC
 ,REM3 as billing_status
  , MTH_UBILD_DAYS
  ,MTH_UBILD_FTE as ubr_b_adv_fte
  ,MTH_UBILD_OVRTM_DAYS as ubr_ba_overtime_days--ubr_b_adv_days
,MTH_UBILD_OVRTM_DAYS as ubr_b_adv_days--ubr_b_adv_days

  , MTH_UBILD_OVRTM_FTE as ubr_ba_overtime_fte
  , MTH_UBILD_TOT_DAYS as total_ubr_b_adv_days
  ,MTH_UBILD_TOT_FTE as total_ubr_b_adv_fte
  ,MTH_UBILD_TOT_FTE  as org_total_ubr_b_adv_fte
  ,MTH_UBILD_TOT_HRS as total_ubr_b_adv_hrs
  , CTOC_CURR_BILLAMT as billingamt_ctoc_curr
  , GM_PERCENT as gm_percentage
  , NONENGGEFFORTFTM as nonengeffortdays_pcm
 ,ASSUMED_BILLED as forced_billed
 ,WORKAHEADEFFORTFTM as wrkaheadeffrtdys_pcm
 , CONTRACTUAL_SHADOW
 ,FWS_WORKDYS as hr_ws_workdays
 , FMTH_WORKDYS as workdays_ex_sa_su,
 FUSED_WORKDYS as actual_workdays
 , BPC_PRAC_DESC, PERSK, TRCAT, BASE_PERNR, HRS_DYS_CNV_FCTR, ON_OFF, BUTXT, LAND1,U_CALC_CTOC
 , U_CTOC_CURR_BILLAMT as billingamt_usd
 , U_CTOC_CURR_UBILLAMT as ub_billamt_ctoc_curr---ub_billingamt_usd
, U_CTOC_CURR_UBILLAMT as ub_billingamt_usd---ub_billingamt_usd

 ,DOJ_OLD
 ,UDESC1 as ba_1_unit --- renaming
 ,FXFLG1 as ba_1_fixed_contract--- renaming
 ,UDESC2 as ba_2_unit
 ,FXFLG2 as ba_2_fixed_contract
 ,UDESC3 as ba_3_unit
 ,FXFLG3 as ba_3_fixed_contract
 ,MTH_BILD_HRS as billed_hrs
 ,MTH_BILD_OVRTM_HRS as billed_ot_hr
 ,MTH_UBILD_HRS as ubr_ba_hrs
 ,MTH_UBILD_OVRTM_HRS as ub_ba_ot_hrs
 ,TOT_B_U_FTE as tot_b_u_fte
 ,FORCEDBLD,CTOC_CURR_U_B_AMT,
 U_CTOCCUR_U_B_AMT, EmpHorizontal---, ADJ_BILLED_FTE 
into #t_stg_cvb 
 FROM LH_silver.dbo.t_stg_cvb
	
	
select cvb.*
	,wbs.wbs_key
	,wbs.wbs
	,cc.cost_centre_key
	,cc.cost_centre
	,cc.vertical_bu
	,p.practice_key
	,p.practice_code
	,c.customer_key
	,c.customer
	,emp.employee_key
	,emp.empno
	,co.company_key
	,co.co_code
	,v.vertical_key
	,v.vertical_code
	,pd.period_key
	,pd.src_time
	,source_name='IECB'
	,load_timestamp=cast(getdate() as datetime2(6))
	,update_timestamp=cast(getdate() as datetime2(6))
	,delete_flag=0
	,tot_bill_ub_amt_usd =0
	,total_billed_ub_amt =0
	,total_fte_billed_ub =0
	,bill_adv_no_1 ='NA'
	,bill_adv_no_2 ='NA'
	,bill_adv_no_3 ='NA'
	,report_flag='T'

into #joinData
 from #t_stg_cvb cvb
		inner join gold.t_dim_wbs wbs on cvb.WBS_C=wbs.wbs
		inner join [gold].[t_dim_costcentre] cc on cvb.PRCTR = cc.cost_centre and cvb.VERT_BU = cc.vertical_bu
		inner join [gold].[t_dim_practice] p on cvb.BPC_PRACTICECODE = p.practice_code
		inner join [gold].[t_dim_customer] c on cvb.KUNNR = c.customer
		inner join [gold].[t_dim_employee] emp on cvb.PERNR = emp.empno and emp.effective_flag = 'Y'
		inner join [gold].[t_dim_company] co on cvb.BUKRS=co.co_code
		inner join [gold].[t_dim_vertical] v on cvb.BRSCH=v.vertical_code	
		inner join [gold].[t_dim_period] pd on trim(cvb.time)=pd.src_time
		---left join t_fact_employee_master m on g_cvb.PERNR=m.empno --- confirmed by Yogesh
	
insert into gold.t_fact_billing(employee_key,customer_key,practice_key,cost_centre_key,wbs_key,company_key,vertical_key,period_key,empno,ba_1_unit,ba_1_fixed_contract,ba_2_unit,ba_2_fixed_contract,ba_3_unit,ba_3_fixed_contract,forced_billed,ctoc_curr,billing_status,contractual_shadow,fte,fte_days,fte_hrs,leave_fte,leave_days,leave_hrs,billable_fte,billable_days,billable_hrs,billed_fte,billed_days,billed_overtime_fte,billed_overtime_days,billed_ot_hr,total_billed_fte,total_billed_days,total_billed_hrs,ubr_b_adv_fte,ubr_b_adv_days,ubr_ba_overtime_fte,ubr_ba_overtime_days,ub_ba_ot_hrs,total_ubr_b_adv_fte,total_ubr_b_adv_days,total_ubr_b_adv_hrs,hr_ws_workdays,workdays_ex_sa_su,actual_workdays,nonengeffortdays_pcm,wrkaheadeffrtdys_pcm,billingamt_ctoc_curr,ub_billamt_ctoc_curr,billingamt_usd,ub_billingamt_usd,gm_percentage,unbilled_rev_gm_percentage,billed_hrs,ubr_ba_hrs,tot_b_u_fte,forcedbld,ctoc_curr_u_b_amt,u_ctoccur_u_b_amt,dis,org_total_ubr_b_adv_fte,adj_billed_fte,source_name,load_timestamp,update_timestamp,delete_flag,tot_bill_ub_amt_usd,total_billed_ub_amt,total_fte_billed_ub,bill_adv_no_1,bill_adv_no_2,bill_adv_no_3,report_flag)
select  employee_key,customer_key,practice_key,cost_centre_key,wbs_key,company_key,vertical_key,period_key,empno,ba_1_unit,ba_1_fixed_contract,ba_2_unit,ba_2_fixed_contract,ba_3_unit,ba_3_fixed_contract,forced_billed,ctoc_curr,billing_status,contractual_shadow,fte,fte_days,fte_hrs,leave_fte,leave_days,leave_hrs,billable_fte,billable_days,billable_hrs,billed_fte,billed_days,billed_overtime_fte,billed_overtime_days,billed_ot_hr,total_billed_fte,total_billed_days,total_billed_hrs,ubr_b_adv_fte,ubr_b_adv_days,ubr_ba_overtime_fte,ubr_ba_overtime_days,ub_ba_ot_hrs,total_ubr_b_adv_fte,total_ubr_b_adv_days,total_ubr_b_adv_hrs,hr_ws_workdays,workdays_ex_sa_su,actual_workdays,nonengeffortdays_pcm,wrkaheadeffrtdys_pcm,billingamt_ctoc_curr,ub_billamt_ctoc_curr,billingamt_usd,ub_billingamt_usd,gm_percentage,unbilled_rev_gm_percentage,billed_hrs,ubr_ba_hrs,tot_b_u_fte,forcedbld,ctoc_curr_u_b_amt,u_ctoccur_u_b_amt,dis,org_total_ubr_b_adv_fte,adj_billed_fte,source_name,load_timestamp,update_timestamp,delete_flag,tot_bill_ub_amt_usd,total_billed_ub_amt,total_fte_billed_ub,bill_adv_no_1,bill_adv_no_2,bill_adv_no_3,report_flag 
from #joinData;
-----20251215 start


update gold.t_fact_billing set adj_billed_fte = billable_fte 
where period_key in (SELECT distinct period_key FROM gold.t_ref_cvb_period)
and report_flag = 'T'  
and customer_key in (select customer_key from gold.t_dim_customer where customer_group='Shared Service')  
and wbs_key in (select wbs_key from gold.t_dim_wbs where wbs_projtype_ps in ('TM','FM','TB','FP','OTH','FC'))
--------
update gold.t_fact_billing set adj_billed_fte = billable_fte  where (total_billed_fte + total_ubr_b_adv_fte) = 0
and period_key in (SELECT distinct period_key FROM gold.t_ref_cvb_period)
and wbs_key in (select wbs_key from gold.t_dim_wbs w1 where wbs_projtype_ps = 'TB')  
and report_flag ='T'
--------
update gold.t_fact_billing set adj_billed_fte = billable_fte 
where period_key in (SELECT distinct period_key FROM gold.t_ref_cvb_period)
and cost_centre_key in (select cost_centre_key from gold.t_dim_costcentre where vertical_bu = 'ADVANTAGEGO') 
and report_flag ='T'
--------
update gold.t_fact_billing set adj_billed_fte = 0
where period_key in (SELECT distinct period_key FROM gold.t_ref_cvb_period)
and wbs_key in (select wbs_key from gold.t_dim_wbs w1 where wbs_projtype_ps = 'FP' ) AND adj_billed_fte < 0 
and report_flag= 'T'
--------
update gold.t_fact_billing set adj_billed_fte = billable_fte where period_key in (SELECT distinct period_key FROM gold.t_ref_cvb_period)
AND employee_key in (select employee_key
from gold.t_dim_employee  where employee_type = 'Seconded/Outsource' AND location in ('ONSITE','Onsite'))
AND report_flag = 'T'
and wbs_key in (select wbs_key from gold.t_dim_wbs where wbs_projtype_ps in ('TM','FM','TB','FP','OTH','FC'))
--------
update gold.t_fact_billing set total_ubr_b_adv_fte = 0 where period_key in (SELECT distinct period_key FROM gold.t_ref_cvb_period)
AND employee_key in (select employee_key
from gold.t_dim_employee  where employee_type = 'Seconded/Outsource' AND location in ('ONSITE','Onsite'))
AND report_flag = 'T'
and wbs_key in (select wbs_key from gold.t_dim_wbs where wbs_projtype_ps in ('TM','FM','TB','FP','OTH','FC'))
--------
update gold.t_fact_billing set total_ubr_b_adv_fte = 0 
where period_key in (SELECT distinct period_key FROM gold.t_ref_cvb_period)
and wbs_key in (select wbs_key from gold.t_dim_wbs w1 where wbs_projtype_ps = 'TM' ) 
and ba_1_unit = 'HOURS'
and report_flag= 'T'
and employee_key in (select employee_key from gold.t_dim_employee where location in ('OFFSHORE','Offshore'))
--------
update gold.t_fact_billing set adj_billed_fte = billable_fte
where period_key in (SELECT distinct period_key FROM gold.t_ref_cvb_period) and report_flag ='T'
and customer_key in (select customer_key from gold.t_dim_customer where customer_group='FIFTH THIRD BANK GROUP') 
and cost_centre_key in (select cost_centre_key from gold.t_dim_costcentre where vertical_bu = 'BFS NA & EU')
and practice_key in (select practice_key from gold.t_dim_practice where group_practice = 'DATA')

--------
update gold.t_fact_billing set adj_billed_fte = fte where period_key in  (SELECT distinct period_key FROM gold.t_ref_cvb_period) and report_flag = 'T' and dis = 'D'
and cost_centre_key in (select cost_centre_key from gold.t_dim_costcentre where vertical_bu = 'INSURANCE NA')
and customer_key in (select customer_key from gold.t_dim_customer where customer_group = 'AFLAC')
and wbs_key in (select wbs_key from gold.t_dim_wbs where wbs_projtype_ps = 'FM')
--------
update gold.t_fact_billing set total_ubr_b_adv_fte = '0' where period_key in (SELECT distinct period_key FROM gold.t_ref_cvb_period) 
and report_flag = 'T' and dis = 'D'
and cost_centre_key in (select cost_centre_key from gold.t_dim_costcentre where vertical_bu = 'INSURANCE NA')
and customer_key in (select customer_key from gold.t_dim_customer where customer_group = 'AFLAC')
and wbs_key in (select wbs_key from gold.t_dim_wbs where wbs_projtype_ps = 'FM')
--------
update gold.t_fact_billing set report_flag = 'N' where report_flag = 'Y' and period_key in (SELECT distinct period_key FROM gold.t_ref_cvb_period)
--------
update gold.t_fact_billing set report_flag = 'Y' where report_flag = 'T' and period_key in (SELECT distinct period_key FROM gold.t_ref_cvb_period)

-----20251215 end

end


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
