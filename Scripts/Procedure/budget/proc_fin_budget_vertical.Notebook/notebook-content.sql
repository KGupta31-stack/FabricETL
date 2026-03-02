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

exec dbo.proc_fin_budget_vertical

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


/*
Proc_name : proc_fin_budget_vertical
author  : Dharmendra/Kulbhushan
Created On : 15/12/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    15/12/2025     DK/KB       ititial     creating sp based on current logic.

*/


CREATE OR ALTER             procedure dbo.proc_fin_budget_vertical
as
begin
select * into #t_stg_fin_v from lh_silver.dbo.t_stg_budget_financial
select vertical_code into #t_stg_budget_financial from 
		(select case when trim(vertical)='' then 'na' when trim(vertical) is null then 'na' else trim(vertical) end as vertical_code, 
		row_number() over(partition by trim(vertical) order by time desc) as rn from #t_stg_fin_v) a where rn=1 
	 and upper(vertical_code) != 'NA'

merge into gold.t_dim_vertical tgt
using(select * from #t_stg_budget_financial
)src on src.vertical_code = tgt.vertical_code
/*when matched 
	and  tgt.vertical_desc!=src.vertical_desc
	then update set
		tgt.vertical_code=src.vertical_code
		--,tgt.vertical_desc=src.vertical_desc
		,tgt.update_timestamp=cast(getdate() as datetime2(6))
		,tgt.source_name='iecb'
		,tgt.modified_user_id='iecb'*/
when not matched
then insert(vertical_code,source_name,load_timestamp)
values(vertical_code
	--,vertical_desc
	,'IEFB'---source_name
	,cast(getdate() as datetime2(6))--load_timestamp
	--,cast(getdate() as datetime2(6))--update_timestamp
	--,'N'--delete_flag
);
end

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
