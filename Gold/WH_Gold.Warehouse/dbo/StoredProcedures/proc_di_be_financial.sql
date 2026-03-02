/*==========================================================================================================================================================
Proc_name : dbo.proc_di_be_financial
author  : Dharmendra/Kulbhushan
Created On : 29/12/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    20251229     DK/KB       ititial     creating sp based on current logic.

exec dbo.proc_di_be_financial

=======================================================================================================================================================================*/
CREATE   PROCEDURE dbo.proc_di_be_financial
AS
BEGIN

select *,source_name='BE',
load_timestamp = cast(GETDATE() as DATETIME2(6)),
report_flag = 'Y',
currency_key = '149'
 into #t_di_be_temp from gold.t_di_be where category in ('Revenue BE','GM BE (%)')
---PreSQL script---
 delete from gold.t_fact_financial where source_name='BE';

 insert into gold.t_fact_financial (DeliveryL1,DeliveryL2,SubIBUBE,CustomerGroupBE,QuarterBE,fin_catg_code,key_fig,source_name,load_timestamp,report_flag,currency_key)
 select [deliveryl1], [deliveryl2], [subibu], [customergroup], [quarter], [category],  cast((CASE WHEN value = '' THEN NULL ELSE value END) as NUMERIC(20,7)),
 'BE', cast(GETDATE() as DATETIME2(6)), 'Y', '149'
from #t_di_be_temp;

END