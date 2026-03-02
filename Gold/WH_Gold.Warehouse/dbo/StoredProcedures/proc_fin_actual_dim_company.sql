/*
Procedure Name : proc_fin_actual_dim_company
Author  : Dharmendra/Kulbhushan
Created On : 15/12/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    15/12/2025     DK/KB       initial     creating sp based on current logic.

*/



CREATE         procedure dbo.proc_fin_actual_dim_company
as
begin

merge into gold.t_dim_company tgt
using(select co_code from 
	(select case when trim(ENTITY)='' then 'na' when trim(ENTITY) is null then 'na' else trim(ENTITY) end as "co_code",
	 row_number() over(partition by trim(ENTITY) order by TIME desc) as rn from lh_silver.dbo.t_stg_financial) 
a where rn=1
			--and (co_code <> 'na' or  co_code <>'na1') 
) src on src.co_code=tgt.co_code
/*when matched and src.co_name!=tgt.co_name
then update 

set tgt.co_name= src.co_name, 
	update_timestamp=cast(getdate() as datetime2(6))
	,modified_user_id='iecb'
	*/
when not matched 
then  insert (co_code,source_name,load_timestamp, update_timestamp, delete_flag)
values(src.co_code
    ,'IEFD'---source_name
	,cast(getdate() as datetime2(6))---load_timestamp
	, cast(getdate() as datetime2(6))---update_timestamp
	, 'N'--delete_flag
	)
;
end