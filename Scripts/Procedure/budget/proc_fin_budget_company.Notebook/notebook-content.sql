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

exec dbo.proc_fin_budget_company

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

/*
Procedure Name : proc_fin_budget_company
Author  : Dharmendra/Kulbhushan
Created On : 17/12/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    17/12/2025     DK/KB       initial     creating sp based on current logic.


*/



CREATE OR ALTER         procedure dbo.proc_fin_budget_company
as
begin

select * into #t_stg_budget_fin_com from lh_silver.dbo.t_stg_budget_financial
select co_code into #t_stg_budget_financial from 
(select case when trim(ENTITY)='' then 'na' when trim(ENTITY) is null then 'na' else trim(ENTITY) end as "co_code",
	 row_number() over(partition by trim(ENTITY) order by TIME desc) as rn from lh_silver.dbo.t_stg_budget_financial) 
a where rn=1
			and (upper(co_code) <> 'NA' or  upper(co_code) <>'NA1') 

SELECT * FROM #t_stg_budget_financial
merge into gold.t_dim_company tgt
using(select * from #t_stg_budget_financial
) src on src.co_code=tgt.co_code
/*when matched and src.co_name!=tgt.co_name
then update 

set tgt.co_name= src.co_name, 
	update_timestamp=cast(getdate() as datetime2(6))
	,modified_user_id='iecb'
	*/
when not matched 
then  insert (co_code,source_name,load_timestamp)
values(src.co_code
    ,'IEFB'---source_name
	,cast(getdate() as datetime2(6))---load_timestamp
	--, cast(getdate() as datetime2(6))---update_timestamp
	--, 'N'--delete_flag
	)
;
end 

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
