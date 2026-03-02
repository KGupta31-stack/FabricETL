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
rocedure Name : proc_dim_company
Author  : Dharmendra/Kulbhushan
Created On : 28/11/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    28/11/2025     DK/KB       initial     creating sp based on current logic.
2	29/12/2025		DK/KB		20251229			handling null handling null where comparing two columns
*/



CREATE OR ALTER            PROCEDURE dbo.proc_dim_company
as
BEGIN
--- gettting data from silver
select * into #t_stg_cvb_lh from LH_silver.dbo.t_stg_cvb

--- silver data prepration
select * into #t_stg_cvb from 
(SELECT CASE WHEN trim(BUKRS)='' THEN 'NA' 
			WHEN trim(BUKRS) is NULL THEN 'NA' else trim(BUKRS) end as co_code,
		trim(BUTXT) as co_name
		,ROW_NUMBER() OVER(PARTITION BY trim(BUKRS) ORDER BY [TIME] desc) as rn 
from #t_stg_cvb_lh 
			) A where rn=1
			and (co_code <> 'NA' or  co_code <>'NA1') 


merge into gold.t_dim_company tgt
using( select * from #t_stg_cvb
) src on src.co_code=tgt.co_code
when matched 
--and src.co_name!=tgt.co_name----20251229
and isnull(src.co_name,'')!=isnull(tgt.co_name,'')----20251229
then update 

set tgt.co_name= src.co_name, 
	update_timestamp=cast(getdate() as datetime2(6))
	,modified_user_id='IECB'

when not matched 
then  insert (co_code,co_name,source_name,load_timestamp, update_timestamp, delete_flag)
values(src.co_code,src.co_name
    ,'IECB'---source_name
	,cast(getdate() as datetime2(6))---load_timestamp
	, cast(getdate() as datetime2(6))---update_timestamp
	, 'N'--delete_flag
	)
;
END 

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
