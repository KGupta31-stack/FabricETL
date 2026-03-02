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
-- META           "id": "21cdaf40-80d5-4bf2-9edf-d2f1802fbeac",
-- META           "type": "Lakewarehouse"
-- META         }
-- META       ]
-- META     }
-- META   }
-- META }

-- CELL ********************

/*
Proc_name : dbo.proc_dim_costcentre
author  : Dharmendra/Kulbhushan
Created On : 28/11/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    28/11/2025     DK/KB       initial     creating sp based on current logic.
2	29/12/2025		DK/KB		20251229	handling null where comparing the columns
*/

CREATE OR ALTER           PROCEDURE dbo.proc_dim_costcentre
as
BEGIN
---getting silver data 
select * into #t_stg_cvb_lh from LH_silver.dbo.t_stg_cvb

---- prep data for loading

select cost_centre
		,cost_centre_name
		,vertical_bu
		,vertical_du
		,cost_grp
		,cost_grp_desc 
into #t_stg_cvb		
		from (
     SELECT 
     CASE WHEN trim(LEADING '0' FROM PRCTR)='' THEN 'NA' WHEN trim(LEADING '0' FROM PRCTR) is NULL THEN 'NA' 
     else trim(LEADING '0' FROM PRCTR) end as cost_centre,
     CASE WHEN trim(VERT_BU)='' THEN 'NA' WHEN trim(VERT_BU) is NULL THEN 'NA' else trim(VERT_BU) end as vertical_bu,
     trim(VERT_DU) as vertical_du,
     trim(COSTGRP) as cost_grp,
	 (COSTGRP_DESC) as cost_grp_desc,
     ROW_NUMBER() OVER(PARTITION BY trim(PRCTR),trim(VERT_BU) ORDER BY TIME desc) as rn 
	 from #t_stg_cvb_lh) A 
     where rn=1
	 and ((cost_centre !='NA' and vertical_bu != 'NA') 
		or (cost_centre !='NA1' and vertical_bu !='NA1'))


merge into gold.t_dim_costcentre tgt
using ( select * from #t_stg_cvb
)src on src.cost_centre=tgt.cost_centre 
		and src.vertical_bu=tgt.vertical_bu
when matched 

--and src.cost_grp != tgt.cost_grp or --20251229
and isnull(src.cost_grp,'') != isnull(tgt.cost_grp,'') or --20251229
	--src.cost_grp_desc != tgt.cost_grp_desc or--20251229
	isnull(src.cost_grp_desc,'') != isnull(tgt.cost_grp_desc,'') or--20251229
	---src.vertical_du != tgt.vertical_du--20251229
	isnull(src.vertical_du,'') != isnull(tgt.vertical_du,'')--20251229

then update set

	--tgt.cost_centre=src.cost_centre
	--tgt.cost_centre_name=src.cost_centre_name
	--,tgt.vertical_bu=src.vertical_bu
	tgt.vertical_du=src.vertical_du
	,tgt.cost_grp=src.cost_grp
	,tgt.cost_grp_desc=src.cost_grp_desc
	,tgt.source_name='IECB'
	--,tgt.load_timestamp=src.load_timestamp
	,tgt.update_timestamp=CAST(getdate() AS DATETIME2(6))
	--,tgt.delete_flag=src.delete_flag
	,tgt.modified_user_id='IECB'
when not matched then
insert(cost_centre,vertical_bu,vertical_du,cost_grp,cost_grp_desc,source_name,load_timestamp,update_timestamp,delete_flag)
values(cost_centre,vertical_bu,vertical_du,cost_grp,cost_grp_desc
,'IECB'---source_name
,CAST(getdate() AS DATETIME2(6))--load_timestamp
,CAST(getdate() AS DATETIME2(6))---update_timestamp
,'N'---delete_flag
);

END




-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
