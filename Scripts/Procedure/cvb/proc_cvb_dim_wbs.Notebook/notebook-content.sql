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
Proc_name : proc_dim_wbs
author  : Dharmendra/Kulbhushan
Created On : 28/11/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    28/11/2025     DK/KB       initial     creating sp based on current logic.
2	20251229	DK/KB			20251229	handling null where comparing the columns
*/

CREATE OR ALTER              PROCEDURE dbo.proc_dim_wbs
as
BEGIN
-- getting data from silver
select * into  #t_stg_cvb_lh from  LH_silver.dbo.t_stg_cvb
--- data prep for load
select * into #t_stg_cvb  from 
(SELECT CASE WHEN trim(WBS_C)='' THEN 'NA' 
				WHEN trim(WBS_C) is NULL THEN 'NA' else trim(WBS_C) end as wbs
		 ,trim(WBS_NM) as wbs_name
		 ,trim(ZPRPS_PROJTYPE) as wbs_projtype_ps
		 ,ROW_NUMBER() OVER(PARTITION BY trim(WBS_C) ORDER BY TIME desc) as rn from #t_stg_cvb_lh  ) 
A where rn=1
			and (wbs !='NA' or wbs !='NA1')



merge into gold.t_dim_wbs tgt
using(select * from #t_stg_cvb) src on src.wbs = tgt.wbs
when matched and 
    isnull(src.wbs_name,'') != isnull(tgt.wbs_name,'') --20251229
	or isnull(src.wbs_projtype_ps,'') != isnull(tgt.wbs_projtype_ps,'')--20251229
then update 
set tgt.wbs_name= src.wbs_name
	,tgt.wbs_projtype_ps=src.wbs_projtype_ps
	,tgt.modified_user_id='IECB'
    ,tgt.update_timestamp=cast(getdate()as datetime2(6)) 
	,tgt.source_name='IECB'


when not matched 
then  insert (wbs,wbs_name,wbs_projtype_ps,source_name,load_timestamp,update_timestamp,delete_flag)
values (src.wbs,src.wbs_name,src.wbs_projtype_ps
    ,'IECB'---source_name,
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
