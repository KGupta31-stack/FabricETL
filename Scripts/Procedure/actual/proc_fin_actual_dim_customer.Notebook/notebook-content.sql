-- Fabric notebook source

-- METADATA ********************

-- META {
-- META   "kernel_info": {
-- META     "name": "sqldatawarehouse"
-- META   },
-- META   "dependencies": {
-- META     "lakehouse": {
-- META       "default_lakehouse": "67d4b3b4-6603-474e-ba6e-1eacc89f3f9b",
-- META       "default_lakehouse_name": "LH_Silver",
-- META       "default_lakehouse_workspace_id": "453352c4-de06-4d2b-bc72-1cc77ffdb87c",
-- META       "known_lakehouses": [
-- META         {
-- META           "id": "67d4b3b4-6603-474e-ba6e-1eacc89f3f9b"
-- META         }
-- META       ]
-- META     },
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

exec proc_fin_actual_dim_customer

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

/*-----------------------------------------------------------------------------------------------------------------------------------------
Proc_name : proc_fin_actual_dim_customer
author  : Kulbhushan
Created On : 04/02/2026

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    04/02/2026       KB       initial     creating sp based on current logic.
-----exec dbo.proc_fin_actual_dim_customer

*/----------------------------------------------------------------------------------------------------------------------------------------

CREATE OR ALTER procedure dbo.proc_fin_actual_dim_customer
as
BEGIN

select * into #t_stg_fin_c from lh_silver.dbo.t_stg_financial

select customer,UPPER(cust_name) AS cust_name,
UPPER(customer_group) AS customer_group,
UPPER(customer_group_found) AS customer_group_found,
UPPER(customer_group_cat) AS customer_group_cat
	into #t_stg_financial
from (SELECT CASE WHEN trim(LEADING '0' FROM customer)='' THEN 'NA' WHEN 
				trim(LEADING '0' FROM customer) is NULL THEN 'NA' else trim(LEADING '0' FROM customer) end as customer,
				trim(customer_nm) as cust_name,
				trim(cust_grp_name) as customer_group,
				trim(cust_grp_found) as customer_group_found,
				trim(cust_grp) as customer_group_cat,
ROW_NUMBER() OVER(PARTITION BY trim(LEADING '0' FROM customer) ORDER BY time desc) as rn 

from #t_stg_fin_c) A 
where rn=1 and (upper(customer) != 'NA' or  upper(customer) !='NA1')


merge into gold.t_dim_customer tgt
using(select * from #t_stg_financial ) src on src.customer = tgt.customer

	when matched and 
	src.cust_name!=tgt.cust_name 
	or src.customer_group != tgt.customer_group 
	or src.customer_group_found != tgt.customer_group_found
    or src.customer_group_cat != tgt.customer_group_cat
	
	then update set
			tgt.cust_name = src.cust_name,
			tgt.customer_group=src.customer_group
			,tgt.customer_group_found=src.customer_group_found
			,update_timestamp=cast(getdate() as datetime2(6))
			,modified_user_id='IEFD'
	when not matched
	then insert (customer,cust_name,customer_group,customer_group_found,customer_group_cat,source_name,load_timestamp,update_timestamp,delete_flag)
	values(src.customer
		,src.cust_name
		,src.customer_group
		,src.customer_group_found
		,src.customer_group_cat
		,'IEFD'-----source_name
		,cast(getdate() as datetime2(6))--load_timestamp
		,cast(getdate() as datetime2(6))---update_timestamp
		,'N'--delete_flag
		);

END

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
