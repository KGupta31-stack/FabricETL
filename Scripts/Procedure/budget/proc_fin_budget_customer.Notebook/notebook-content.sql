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

exec dbo.proc_fin_budget_customer

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse",
-- META   "frozen": false,
-- META   "editable": true
-- META }

-- CELL ********************

/*-----------------------------------------------------------------------------------------------------------------------------------------
Proc_name : proc_fin_budget_customer
author  : Dharmendra/Kulbhushan
Created On : 17/12/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    17/12/2025     DK/KB       initial     creating sp based on current logic.
-----exec dbo.proc_fin_budget_customer

*/----------------------------------------------------------------------------------------------------------------------------------------

CREATE OR ALTER         procedure dbo.proc_fin_budget_customer
as
BEGIN

select * into #t_stg_fin_c from lh_silver.dbo.t_stg_budget_financial

select customer,cust_name,customer_group,customer_group_found,customer_group_cat
	into #t_stg_budget_financial	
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
using(select * from #t_stg_budget_financial ) src on src.customer = tgt.customer

	/*when matched and 
	src.cust_name!=tgt.cust_name 
	or src.customer_group != tgt.customer_group 
	or src.customer_group_found != tgt.customer_group_found
	
	then update set
			tgt.customer_group=src.customer_group
			,tgt.customer_group_found=src.customer_group_found
			,update_timestamp=cast(getdate() as datetime2(6))
			,source_name='IECB'
			,modified_user_id='IECB'*/
	when not matched
	then insert (customer,cust_name,customer_group,customer_group_found,customer_group_cat,source_name,load_timestamp)
	values(src.customer
		,src.cust_name
		,UPPER(src.customer_group)
		,UPPER(src.customer_group_found)
		,UPPER(src.customer_group_cat)
		,'IEFB'-----source_name
		,cast(getdate() as datetime2(6))--load_timestamp
		--,cast(getdate() as datetime2(6))---update_timestamp
		--,'N'--delete_flag
		);

END

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
