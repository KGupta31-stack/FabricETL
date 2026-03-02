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

-- MARKDOWN ********************


-- MARKDOWN ********************

--                        ###### proc_fin_actual_wbs

-- CELL ********************

exec dbo.proc_fin_actual_wbs

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse",
-- META   "frozen": true,
-- META   "editable": false
-- META }

-- CELL ********************

drop proc dbo.proc_fin_actual_vertical

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

/*
Proc_name : proc_actual_dim_wbs
author  : Dharmendra/Kulbhushan
Created On : 15/11/2025
 
Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    15/11/2025     DK/KB       ititial     creating sp based on current logic.
 
*/
 
CREATE OR ALTER PROCEDURE dbo.proc_actual_dim_wbs
as
BEGIN
 
select  * into #t_stg_fin_wbs from LH_silver.dbo.t_stg_financial
select wbs,wbs_name,wbs_projtype_ps , parent_wbs, parent_wbs_code 
into #t_stg_financial
from (SELECT CASE WHEN trim(wbs)='' THEN 'NA' WHEN trim(wbs) is NULL THEN 'NA' else trim(wbs) end as wbs,
       trim(wbs_name) as wbs_name,
	   trim(wbs_type) as wbs_projtype_ps,
       trim(project) as parent_wbs, --
	   trim(proj_code) as parent_wbs_code,--
ROW_NUMBER() OVER(PARTITION BY trim(wbs) ORDER BY time desc) as rn from  #t_stg_fin_wbs ) 
A where rn=1
			--and (wbs !='NA' or wbs !='NA1')


merge into gold.t_dim_wbs tgt
using(select * from #t_stg_financial
) src on src.wbs = tgt.wbs
 
when matched and 
    isnull(src.wbs_name,'') != isnull(tgt.wbs_name,'') 
	or isnull(src.wbs_projtype_ps,'') != isnull(tgt.wbs_projtype_ps,'')
	or isnull(src.parent_wbs,'') != isnull(tgt.parent_wbs,'')
	or isnull(src.parent_wbs_code,'') != isnull(tgt.parent_wbs_code,'')
 
then update 
set tgt.wbs_name= src.wbs_name
	,tgt.wbs_projtype_ps=src.wbs_projtype_ps
	,tgt.parent_wbs = src.parent_wbs
	,tgt.parent_wbs_code = src.parent_wbs_code
	,tgt.modified_user_id='IEFD'
    ,tgt.update_timestamp=cast(getdate()as datetime2(6)) 
	,tgt.source_name='IEFD'
 
 
when not matched 
then  insert (wbs,wbs_name,wbs_projtype_ps,parent_wbs,parent_wbs_code,source_name,load_timestamp,update_timestamp,delete_flag)
values (src.wbs,src.wbs_name,src.wbs_projtype_ps,src.parent_wbs,src.parent_wbs_code
    ,'IEFD'---source_name,
	,cast(getdate() as datetime2(6))---load_timestamp
	,cast(getdate() as datetime2(6))---update_timestamp
	, 'N'--delete_flag
	)
;
END


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
