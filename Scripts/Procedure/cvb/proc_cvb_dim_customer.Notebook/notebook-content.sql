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

exec dbo.proc_cvb_dim_customer

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

/*-----------------------------------------------------------------------------------------------------------------------------------------
Proc_name : proc_cvb_dim_customer
author  : Dharmendra/Kulbhushan
Created On : 28/11/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    28/11/2025     DK/KB       initial     creating sp based on current logic.
2	29/12/2025		DK/KB		20251229	handling null where comparing the columns

-----exec dbo.proc_t_dim_customer
-- DROP PROCEDURE dbo.proc_t_dim_customer
*/----------------------------------------------------------------------------------------------------------------------------------------
CREATE OR ALTER                PROCEDURE dbo.proc_cvb_dim_customer
as
BEGIN
--- getting data from silver
select * into #t_stg_cvb_lh from LH_silver.dbo.t_stg_cvb

--- dta prep for load
select customer
	,cust_name
	,customer_group
	,customer_group_found 
into #t_stg_cvb
	from 
		(SELECT CASE 
					WHEN trim(LEADING '0' FROM KUNNR)='' THEN 'NA' 
					WHEN trim(LEADING '0' FROM KUNNR) is NULL THEN 'NA' else trim(LEADING '0' FROM KUNNR) end as customer
				,trim(CUST_NAME) as cust_name
				,trim(CUSTOMER_GRP) as customer_group
				,trim(CUSTOMER_GRP_FND) as customer_group_found
				,ROW_NUMBER() OVER(PARTITION BY trim(LEADING '0' FROM KUNNR) ORDER BY TIME desc) as rn from #t_stg_cvb_lh) A 
	where rn=1 and (customer != 'NA' or  customer !='NA1')


merge into gold.t_dim_customer tgt
using(select * from #t_stg_cvb ) src on src.customer = tgt.customer

	when matched and 
	--src.cust_name!=tgt.cust_name ---20251229
		isnull(src.cust_name,'')!=isnull(tgt.cust_name,'') ---20251229
	--or src.customer_group != tgt.customer_group ---20251229
	or isnull(src.customer_group,'') != isnull(tgt.customer_group,'') ---20251229
	---or src.customer_group_found != tgt.customer_group_found---20251229
	or isnull(src.customer_group_found,'') != isnull(tgt.customer_group_found,'')---20251229
	then update set
			tgt.cust_name=src.cust_name
			,tgt.customer_group=src.customer_group
			,tgt.customer_group_found=src.customer_group_found
			,update_timestamp=cast(getdate() as datetime2(6))
			,source_name='IECB'
			,modified_user_id='IECB'
	when not matched
	then insert (customer,cust_name,customer_group,customer_group_found,source_name,load_timestamp,update_timestamp,delete_flag)
	values(src.customer
		,src.cust_name
		,src.customer_group
		,src.customer_group_found
		---,src.customer_group_cat
		,'IECB'--source_name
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
