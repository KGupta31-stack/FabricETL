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

exec dbo.proc_fact_budget_financial

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

/*
Procedure name : proc_fact_budget_financial
author  : dharmendra/kulbhushan
created on : 17/11/2025
 
update log
sr	updated_on	    updated_by	ticket#		desc	
1    17/12/2025     dk/kb       initial     creating sp based on current logic.

exec dbo.proc_fact_budget_financial
*/
 
CREATE OR ALTER     procedure dbo.proc_fact_budget_financial
as
begin

select  * into #t_stg_fin from lh_silver.dbo.t_stg_budget_financial

select trim(time) as time,
	cost_centre=case when trim(leading '0' from trim(costcenter))='' then 'na' 
					when trim(leading '0' from trim(costcenter)) is null then 'na' else trim(leading '0' from trim(costcenter)) end,
	vertical_bu=case when trim(vertical_bu)='' then 'na' when trim(vertical_bu) is null then 'na' else trim(vertical_bu) end,
	customer=case when trim(leading '0' from customer)='' then 'na' 
				 when trim(leading '0' from customer) is null then 'na' else trim(leading '0' from customer) end ,
	practice_code=case when trim(leading '0' from trim(practicecode))='' then 'na' 
					   when trim(leading '0' from trim(practicecode)) is null then 'na' else trim(leading '0' from trim(practicecode)) end ,
	wbs=case when trim(wbs)='' then 'na' when trim(wbs) is null then 'na' else trim(wbs) end,
	currency=case when trim(rptcurrency)='' then 'na' when trim(rptcurrency) is null then 'na' else trim(rptcurrency) end ,
	account=case when trim(account)='' then 'na' when trim(account) is null then 'na' else trim(account) end,
	company_code=case when trim(entity)='' then 'na' when trim(entity) is null then 'na' else trim(entity) end,
	vertical=case when trim(vertical)='' then 'na' when trim(vertical) is null then 'na' else trim(vertical) end,
	location
	,category
	,keyfig as key_fig
	,acct_grp1 as acct_cat
	,acct_grp_nm1 as acct_cat_nm
	,acct_grp2  as acct_sub_cat1
	,acct_grp_nm2 as acct_sub_cat_nm1
	,acct_grp3 as acct_sub_cat2
	,acct_grp_nm3 as acct_sub_cat_nm2
	,acct_grp4 as acct_sub_cat3
	,acct_grp_nm4 as acct_sub_cat_nm3
	,acct_grp5 as acct_sub_cat4
	,acct_grp_nm5 as acct_sub_cat_nm4
	,acct_grp6 as acct_sub_cat5
	,acct_grp_nm6 as acct_sub_cat_nm5
	,band
	,geo
	,status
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
	left join (select customer_key,trim(customer) as  customer from gold.t_dim_customer) c on sf.customer=c.customer
	left join (select practice_key as practice_key,trim(practice_code) as practice_code from gold.t_dim_practice) p on sf.practice_code=p.practice_code
	left join (select wbs_key,trim(wbs) as wbs from gold.t_dim_wbs) w on w.wbs=sf.wbs
	left join (select currency_key, trim(currency_code) as currency_code from gold.t_dim_currency) cr on sf.currency=cr.currency_code
	left join gold.t_dim_period as pr on pr.src_time=sf.time
	left join gold.t_ref_code cp on cp.code_description=sf.category
	left join  (select cost_centre_key, trim(leading '0' from cost_centre) as cost_centre ,vertical_bu from gold.t_dim_costcentre) cc
						on sf.cost_centre=cc.cost_centre and sf.vertical_bu=cc.vertical_bu
	left join  gold.t_dim_account a on sf.account=a.acct_no
	left join (select company_key,trim(co_code) as co_code from gold.t_dim_company) co on sf.company_code=co.co_code
	left join (select vertical_key, trim(vertical_code) as vertical_code from gold.t_dim_vertical) v on v.vertical_code=sf.vertical
 

------------------------------------
--Pre Script
----------------------------------
DECLARE @fin_catg_code VARCHAR(2) = (SELECT TOP 1 fin_catg_code FROM #final_data)

Delete from gold.t_fact_financial where report_flag='T' and fin_catg_code =@fin_catg_code;
--------------------------------------------
update gold.t_fact_financial  set report_flag='T'  where report_flag='Y' and fin_catg_code =@fin_catg_code;

-- Delete from gold.t_fact_financial where report_flag='T' and fin_catg_code ='6';
-- --------------------------------------------

-- update gold.t_fact_financial  set report_flag='T'  where report_flag='Y' and fin_catg_code ='6';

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
