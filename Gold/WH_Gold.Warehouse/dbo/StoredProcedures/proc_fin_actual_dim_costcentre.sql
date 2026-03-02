/*==========================================================================================================================================================
Proc_name : dbo.proc_fin_actual_dim_costcentre
author  : Dharmendra/Kulbhushan
Created On : 12/12/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    20251212     DK/KB       ititial     creating sp based on current logi.
2	20260107		DK/KB	20260107	renaming proc



exec dbo.proc_fin_actual_dim_costcentre

=======================================================================================================================================================================*/
---CREATE OR ALTER  PROCEDURE dbo.proc_fin_actual_costcentre
CREATE      PROCEDURE dbo.proc_fin_actual_dim_costcentre---20260107
as
BEGIN

--- getting data from lakehouse
select * into #t_stg_fin from [lh_silver].[dbo].[t_stg_financial] where RPTCURRENCY ='USD'

----- making transformation on lakehose data
select cost_centre
	,vertical_bu
	,vertical_du
	,cost_grp
	,cost_grp_desc 
into #t_stg_financial
from (select cost_centre=case when trim(leading '0' from trim(costcenter))='' then 'na' 
							when trim(leading '0' from trim(costcenter)) is null then 'na' else trim(leading '0' from trim(costcenter)) end
			,vertical_bu=case when trim(vertical_bu)='' then 'na' 
							when trim(vertical_bu) is null then 'na' else trim(vertical_bu) end   
			,vertical_du=trim(
            vertical_du)
			,cost_grp=trim(cost_grp)
			,cost_grp_desc=trim(cost_grp_nm)
			,row_number() over(partition by trim(leading '0' from trim(costcenter)),trim(vertical_bu) order by time desc) as rn 
	from #t_stg_fin t
	) a 
where rn=1
and ((cost_centre != 'na' and  vertical_bu !='na')
	 or (cost_centre != 'na1' and vertical_bu !='na1')
	)

----- upinserting
merge into [wh_gold].[gold].[t_dim_costcentre] tgt
using(select * from  #t_stg_financial) src
on tgt.cost_centre = src.cost_centre 
	and tgt.vertical_bu = src.vertical_bu

when matched and 
			isnull(tgt.cost_grp,'') != isnull(src.cost_grp,'') 
			or isnull(tgt.cost_grp_desc,'') != isnull(src.cost_grp_desc,'')
			or isnull(tgt.vertical_du,'') != isnull(src.vertical_du,'')

then update set  tgt.cost_centre=src.cost_centre
	,tgt.vertical_bu=src.vertical_bu
	,tgt.vertical_du=src.vertical_du
	,tgt.cost_grp=src.cost_grp
	,tgt.cost_grp_desc=src.cost_grp_desc
	,tgt.source_name='IEFD'
	,update_timestamp=cast(getdate() as datetime2(6))

when not matched then
insert(cost_centre,vertical_bu,vertical_du,cost_grp,cost_grp_desc,source_name,load_timestamp,update_timestamp,delete_flag) 
values(src.cost_centre,src.vertical_bu,src.vertical_du,src.cost_grp,src.cost_grp_desc
,'IEFD'---source_name
,cast(getdate() as datetime2(6))---load_timestamp
,cast(getdate() as datetime2(6))----update_timestamp
,'n'--delete_flag
)
;

END