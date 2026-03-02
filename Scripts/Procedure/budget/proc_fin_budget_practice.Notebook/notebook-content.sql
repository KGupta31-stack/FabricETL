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

exec dbo.proc_fin_budget_practice

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

/*==========================================================================================================================================================
Proc_name : dbo.proc_fin_budget_practice
author  : Dharmendra/Kulbhushan
Created On : 17/12/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    20251212     DK/KB       initial     creating sp based on current logic.




exec dbo.proc_fin_budget_practice

=======================================================================================================================================================================*/
CREATE OR ALTER        PROCEDURE dbo.proc_fin_budget_practice
as
BEGIN

select * into #t_stg_fin_p from [lh_silver].[dbo].[t_stg_budget_financial]
select practice_code
		,practice
		,practice_desc
		,group_practice
		,group_practice_desc
		,horizontal
into #t_stg_financial
 from (select practice_code=case when trim(leading '0' from practicecode)='' then 'na' 
								when trim(leading '0' from practicecode) is null then 'na' else trim(leading '0' from practicecode) end
			,practice=trim(practice)
			,practice_desc= trim(prac_desc)
			,group_practice=trim(group_practice)
			,group_practice_desc=trim(group_pr_desc)
			,horizontal=trim(horizontal)
			,rn=row_number() over(partition by trim(practicecode) order by time desc) from #t_stg_fin_p
	 ) a where rn=1
	and (upper(practice_code) !='na' or upper(practice_code) !='na1')

merge into [wh_gold].[gold].[t_dim_practice] tgt
using (select  * from #t_stg_financial) src
	on tgt.practice_code =src.practice_code

	/*when matched and
	tgt.practice != src.practice  
	or tgt.group_practice != src.group_practice
	or tgt.group_practice_desc != src.group_practice_desc
	or tgt.practice_desc != src.practice_desc 
	or tgt.hbu !=src.horizontal

	 
	then 
	update set 
	tgt.practice=src.practice
	,tgt.practice_desc=src.practice_desc
	,tgt.group_practice_desc=src.group_practice_desc
	,tgt.practice_code=src.practice_code
	,tgt.source_name='IEFD'
	,tgt.update_timestamp=cast(getdate() as datetime2(6))
	,tgt.hbu=src.horizontal*/

	when not matched then
	insert(practice,practice_desc,group_practice,group_practice_desc,practice_code,source_name,load_timestamp,hbu)
	values(src.practice,src.practice_desc,src.group_practice,src.group_practice_desc,src.practice_code
	,'IEFB'----source_name
	,cast(getdate() as datetime2(6))----load_timestamp
	--,cast(getdate() as datetime2(6))----update_timestamp
	,src.horizontal
	)
	;
end

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
