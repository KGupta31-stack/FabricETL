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


/*
Proc_name : proc_dim_vertical
author  : Dharmendra/Kulbhushan
Created On : 28/11/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    28/11/2025     DK/KB       initial     creating sp based on current logic.
2	20251229	DK/KB			20251229	handling null where comparing the columns

*/


CREATE OR ALTER       PROCEDURE dbo.proc_dim_vertical
as
BEGIN
-- getting data from silver
select * into  #t_stg_cvb_lh from  LH_silver.dbo.t_stg_cvb

--- data prep for load
select vertical_code,vertical_desc 
into #t_stg_cvb
from (SELECT CASE WHEN trim(BRSCH)='' THEN 'NA' 
				WHEN trim(BRSCH) is NULL THEN 'NA' else trim(BRSCH) end as vertical_code
			, trim(BRTXT) as "vertical_desc"
			,ROW_NUMBER() OVER(PARTITION BY trim(BRSCH) ORDER BY TIME desc) as rn 
			from  #t_stg_cvb_lh) A 
where rn=1 and vertical_code != 'NA'


merge into Target.t_dim_vertical tgt
using(select * from #t_stg_cvb)src on src.vertical_code = tgt.vertical_code
when matched 
	and  isnull(tgt.vertical_desc,'')!=isnull(src.vertical_desc,'')--20251229
	then update set
		tgt.vertical_code=src.vertical_code
		,tgt.vertical_desc=src.vertical_desc
		,tgt.update_timestamp=cast(getdate() as datetime2(6))
		,tgt.source_name='IECB'
		,tgt.modified_user_id='IECB'
when not matched
then insert(vertical_code,vertical_desc,source_name,load_timestamp,update_timestamp,delete_flag)
values(vertical_code
,vertical_desc
,'IECB'---source_name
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
