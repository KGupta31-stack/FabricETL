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

/*==========================================================================================================================================================
Proc_name : proc_dim_practice
author  : Dharmendra/Kulbhushan
Created On : 28/11/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    20251128     DK/KB       initial     creating sp based on current logic.
2	20251229	DK/KB			20251229	handling null where comparing THE columns



exec dbo.proc_dim_practice

=======================================================================================================================================================================*/


CREATE OR ALTER               PROCEDURE dbo.proc_dim_practice
as
BEGIN
--- getting data from silver
select * into #t_stg_cvb_lh from LH_silver.dbo.t_stg_cvb
--- data prep for load

select distinct practice_code, practice, practice_desc,group_practice, group_practice_desc,emphorizontal
 into #t_stg_cvb
 from (SELECT  
CASE WHEN trim(LEADING '0' FROM BPC_PRACTICECODE)='' THEN 'NA' WHEN trim(LEADING '0' FROM BPC_PRACTICECODE) is NULL THEN 'NA' 
else trim(LEADING '0' FROM BPC_PRACTICECODE) end as practice_code,
   trim(BPC_PRACTICE)  as practice, 
 trim(BPC_PRAC_DESC) as practice_desc,
  trim(GROUP_PRACTICE)  as group_practice,
 trim(GROUP_PR_DESC)  as group_practice_desc, 
  ROW_NUMBER() OVER(PARTITION BY trim(LEADING '0' FROM BPC_PRACTICECODE) ORDER BY TIME desc) as rn
, trim(EmpHorizontal) as emphorizontal  from #t_stg_cvb_lh) A 
  where rn=1
  and (practice_code !='NA' or practice_code !='NA1')

merge into gold.t_dim_practice tgt
using ( select * from #t_stg_cvb

) src on src.practice_code = tgt.practice_code
when matched and 
isnull(tgt.practice,'') != isnull(src.practice,'') --20251229
or isnull(tgt.group_practice,'') != isnull(src.group_practice,'') --20251229
or isnull(tgt.group_practice_desc,'') = isnull(src.group_practice_desc,'') --20251229
or isnull(tgt.practice_desc,'') != isnull(src.practice_desc,'') --20251229
or isnull(tgt.hbu,'')!=isnull(src.emphorizontal,'')--20251229

then update set 
	tgt.practice=src.practice
	,tgt.practice_desc=src.practice_desc
	,tgt.group_practice_desc=src.group_practice_desc
	,tgt.group_practice=src.group_practice
	,tgt.source_name='IECB'
	,tgt.update_timestamp=cast(getdate() as DATETIME2(6))
	,tgt.hbu=src.emphorizontal

	when not matched then
	insert (practice_code, practice, practice_desc,group_practice, group_practice_desc,hbu,source_name,load_timestamp,update_timestamp,delete_flag)
	values(src.practice_code, src.practice, src.practice_desc,src.group_practice, src.group_practice_desc,src.emphorizontal
	,'IECB'--source_name
	,cast(getdate() as DATETIME2(6))--load_timestamp
	,cast(getdate() as DATETIME2(6))--update_timestamp
	,'N'--delete_flag
	);

end

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
