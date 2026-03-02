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
proc_name : proc_dim_rr
author  : Dharmendra/Kulbhushan
created on : 10/112/2025

update log
sr	updated_on	    updated_by	ticket#		desc	
1    20251210     DK/KB       ititial     creating sp based on current logi.




exec dbo.proc_dim_rr

=======================================================================================================================================================================*/

CREATE OR ALTER procedure dbo.proc_RR_dim
as
begin


----df_rr_wbs
select wbs,wbs_name
into #t_stg_rr
from (select case when trim(project_code)='' then 'NA' when trim(project_code) is null then 'NA'
       else trim(project_code) end as wbs,
       trim(projectdescription) as wbs_name,
row_number() over(partition by trim(project_code) order by createdon desc) as rn from [lh_silver].[dbo].[t_stg_rr] ) aa where rn=1

insert into gold.t_dim_wbs(wbs,wbs_name,source_name,delete_flag,load_timestamp,update_timestamp)

select rr.wbs ,rr.wbs_name
,source_name='IERR'
,delete_flag='N'
,load_timestamp=cast(getdate() as datetime2(6))
,update_timestamp=cast(getdate() as datetime2(6))
from #t_stg_rr rr left join gold.t_dim_wbs w on UPPER(rr.wbs) = UPPER(w.wbs)
where w.wbs IS NULL AND UPPER(rr.wbs) <> 'NA' AND ISNULL(rr.wbs, '') <> ''

--select * from gold.t_dim_wbs 
---where legacy_wbs_key is null


---df_rr_customer


select customer,cust_name,customer_group
into #t_stg_rr_cust
from (select case when trim(leading '0' from trim(customercode))='' then 'NA' when 
trim(leading '0' from trim(customercode)) is null then 'NA' else trim(leading '0' from trim(customercode)) end as "customer",
trim(customername) as "cust_name",trim(customergroup) as "customer_group",
row_number() over(partition by trim(leading '0' from customercode) order by createdon desc) as rn 
from [lh_silver].[dbo].[t_stg_rr]) a 
where rn=1

insert into gold.t_dim_customer(customer,cust_name,customer_group,source_name,delete_flag,load_timestamp,update_timestamp)
select rc.customer
	,rc.cust_name
	,rc.customer_group
	,source_name='IERR'
	,delete_flag='N'
	,load_timestamp=cast(getdate() as datetime2(6))
	,update_timestamp=cast(getdate() as datetime2(6))
from #t_stg_rr_cust rc left join gold.t_dim_customer c 
		on UPPER(rc.customer) = UPPER(c.customer)
where c.customer IS NULL
AND UPPER(rc.customer) <> 'NA' AND ISNULL(rc.customer, '') <> ''

end

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
