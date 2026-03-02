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
-- META         },
-- META         {
-- META           "id": "bec14d35-2d5c-4d3d-af66-11429ffb893a",
-- META           "type": "Lakewarehouse"
-- META         }
-- META       ]
-- META     }
-- META   }
-- META }

-- CELL ********************

exec dbo.proc_actual_dim_vertical

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


/*
Proc_name : proc_actual_dim_vertical
author  : Dharmendra/Kulbhushan
Created On : 15/12/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    15/12/2025     DK/KB       ititial     creating sp based on current logic.

*/


create or alter       procedure dbo.proc_actual_dim_vertical
as
begin
select * into #t_stg_fin_v from lh_silver.dbo.t_stg_financial
select vertical_code into #t_stg_financial from 
		(select case when trim(VERTICAL)='' then 'NA' when trim(VERTICAL) is null then 'Na' else trim(VERTICAL) end as vertical_code, 
		row_number() over(partition by trim(VERTICAL) order by TIME desc) as rn from #t_stg_fin_v) a where rn=1 
	 and vertical_code != 'NA'

merge into gold.t_dim_vertical tgt
using(select * from #t_stg_financial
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
then insert(vertical_code,source_name,load_timestamp,update_timestamp,delete_flag)
values(vertical_code
	--,vertical_desc
	,'IEFD'---source_name
	,cast(getdate() as datetime2(6))--load_timestamp
	,cast(getdate() as datetime2(6))--update_timestamp
	,'N'--delete_flag
);
end

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
