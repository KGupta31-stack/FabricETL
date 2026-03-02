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

EXEC dbo.proc_fact_financial

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

/*
Procedure name : proc_actual_fact_financial
author  : dharmendra/kulbhushan
created on : 28/11/2025
 
update log
sr	updated_on	    updated_by	ticket#		desc	
1    16/12/2025     dk/kb       initial     creating sp based on current logic.

exec dbo.proc_actual_fact_financial
*/
 
CREATE OR ALTER           procedure dbo.proc_actual_fact_financial
as
begin

select  * into #t_stg_fin from lh_silver.dbo.t_stg_financial

select trim(TIME) as time,
	cost_centre=case when trim(leading '0' from trim(COSTCENTER))='' then 'NA' 
					when trim(leading '0' from trim(COSTCENTER)) is null then 'NA' else trim(leading '0' from trim(COSTCENTER)) end,
	vertical_bu=case when trim(VERTICAL_BU)='' then 'NA' when trim(VERTICAL_BU) is null then 'NA' else trim(VERTICAL_BU) end,
	customer=case when trim(leading '0' from CUSTOMER)='' then 'NA' 
				 when trim(leading '0' from CUSTOMER) is null then 'NA' else trim(leading '0' from CUSTOMER) end ,
	practice_code=case when trim(leading '0' from trim(PracticeCode))='' then 'NA' 
					   when trim(leading '0' from trim(PracticeCode)) is null then 'NA' else trim(leading '0' from trim(PracticeCode)) end ,
	wbs=case when trim(WBS)='' then 'NA' when trim(WBS) is null then 'NA' else trim(WBS) end,
	currency=case when trim(RPTCURRENCY)='' then 'NA' when trim(RPTCURRENCY) is null then 'NA' else trim(RPTCURRENCY) end ,
	account=case when trim(ACCOUNT)='' then 'NA' when trim(ACCOUNT) is null then 'NA' else trim(ACCOUNT) end,
	company_code=case when trim(ENTITY)='' then 'NA' when trim(ENTITY) is null then 'NA' else trim(ENTITY) end,
	vertical=case when trim(VERTICAL)='' then 'NA' when trim(VERTICAL) is null then 'NA' else trim(VERTICAL) end,
	LOCATION
	,CATEGORY
	,KEYFIG as key_fig
	,ACCT_GRP1 as acct_cat
	,ACCT_GRP_NM1 as acct_cat_nm
	,ACCT_GRP2  as acct_sub_cat1
	,ACCT_GRP_NM2 as acct_sub_cat_nm1
	,ACCT_GRP3 as acct_sub_cat2
	,ACCT_GRP_NM3 as acct_sub_cat_nm2
	,ACCT_GRP4 as acct_sub_cat3
	,ACCT_GRP_NM4 as acct_sub_cat_nm3
	,ACCT_GRP5 as acct_sub_cat4
	,ACCT_GRP_NM5 as acct_sub_cat_nm4
	,ACCT_GRP6 as acct_sub_cat5
	,ACCT_GRP_NM6 as acct_sub_cat_nm5
	,BAND
	,GEO
	,STATUS
into #t_stg_financial
from #t_stg_fin
 
 
select sf.*
		,cp.code as fin_catg_code
		,cc.cost_centre_key
		--,sf.cost_centre
		--,cc.vertical_bu
		,c.customer_key
		--,c.customer
		,p.practice_key
		--,p.practice_code
		,w.wbs_key
		--,w.wbs
		,cr.currency_key
		--,cr.currency_code
		,pr.period_key
		--,pr.time
		,a.account_key
		--,a.acct_no
		,co.company_key
		--,co.co_code
		,v.vertical_key
		,v.vertical_code
		--,cp.code_type
		--,cp.code
		--,cp.code_data_element
		,source_name='IEFD'
		,load_timestamp=cast(getdate() as datetime2(6))
		,update_timestamp=cast(getdate() as datetime2(6))
		,report_flag='Y'
into #final_data
from #t_stg_financial sf
	
	inner join (select practice_key as practice_key,trim(practice_code) as practice_code from gold.t_dim_practice) p on sf.practice_code=p.practice_code
	inner join (select wbs_key,trim(wbs) as wbs from gold.t_dim_wbs) w on w.wbs=sf.wbs
	inner join (select currency_key, trim(currency_code) as currency_code from gold.t_dim_currency) cr on sf.currency=cr.currency_code
	inner join (select period_key, src_time as time from gold.t_dim_period) as pr on pr.time=sf.time
	inner join gold.t_ref_code cp on cp.code_description=sf.category
	left join  (select cost_centre_key, trim(leading '0' from cost_centre) as cost_centre ,vertical_bu from gold.t_dim_costcentre) cc
						on sf.cost_centre=cc.cost_centre and sf.vertical_bu=cc.vertical_bu
	left join (select account_key, acct_no as acct_no from gold.t_dim_account) a on sf.account=a.acct_no
	left join (select company_key,trim(co_code) as co_code from gold.t_dim_company) co on sf.company_code=co.co_code
	left join (select vertical_key, trim(vertical_code) as vertical_code from gold.t_dim_vertical) v on v.vertical_code=sf.vertical
    left join (select customer_key,trim(customer) as  customer from gold.t_dim_customer) c on sf.customer=c.customer

------------------------------------
--Pre Script
----------------------------------
--------------------------------------
Delete from gold.t_fact_financial where report_flag='D' and fin_catg_code ='1';
--------------------------------------------
update gold.t_fact_financial  set report_flag='D'  where report_flag='T' and fin_catg_code ='1';
-------------------------------------------------------------
update gold.t_fact_financial set report_flag='T' where report_flag='N' and fin_catg_code ='1';
------------------------------------------------------------------------------------------------
update gold.t_fact_financial set report_flag='N'  where  report_flag='Y' and fin_catg_code ='1'
and  period_key >='544';


-------------------------------------------------------------------------------------------------------------
--- inserting 
insert into gold.t_fact_financial(period_key,account_key,practice_key,cost_centre_key,customer_key,wbs_key,currency_key,vertical_key,company_key,fin_catg_code,location,key_fig,acct_cat,acct_cat_nm,acct_sub_cat1,acct_sub_cat_nm1,acct_sub_cat2,acct_sub_cat_nm2,acct_sub_cat3,acct_sub_cat_nm3,acct_sub_cat4,acct_sub_cat_nm4,acct_sub_cat5,acct_sub_cat_nm5,band,geo,status,source_name,load_timestamp,update_timestamp,report_flag
--,deliveryl1
--,deliveryl2
--,quarterbe
--,customergroupbe
--,subibube
)
select period_key,account_key,practice_key,cost_centre_key,customer_key,wbs_key,currency_key,vertical_key,company_key,fin_catg_code,location,key_fig,acct_cat,acct_cat_nm,acct_sub_cat1,acct_sub_cat_nm1,acct_sub_cat2,acct_sub_cat_nm2,acct_sub_cat3,acct_sub_cat_nm3,acct_sub_cat4,acct_sub_cat_nm4,acct_sub_cat5,acct_sub_cat_nm5,band,geo,status,source_name,load_timestamp,update_timestamp,report_flag
--,deliveryl1
--,deliveryl2
--,quarterbe
--,customergroupbe
--,subibube
from #final_data





end

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
