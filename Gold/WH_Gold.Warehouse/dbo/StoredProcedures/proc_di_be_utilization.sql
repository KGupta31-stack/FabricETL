/*==========================================================================================================================================================
Proc_name : dbo.proc_di_be_utilization
author  : Dharmendra/Kulbhushan
Created On : 29/12/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    20251229     DK/KB       initial     creating sp based on current logic.

exec dbo.proc_di_be_utilization

=======================================================================================================================================================================*/
CREATE   PROCEDURE dbo.proc_di_be_utilization
AS
BEGIN

select *,
source_name='BE',
load_timestamp = cast(GETDATE() as DATETIME2(6)),
report_flag = 'Y' 
into #t_di_be_temp1 from gold.t_di_be
where 
category like'%Offshore Utilization%'
OR TRIM(category) IN('Onsite Utilization %','Overall Utilization (%)')
---PreSQL script---
 delete from gold.t_fact_billing where source_name='BE';
----insert into utilization script---
 insert into gold.t_fact_billing (DeliveryL1,DeliveryL2,SubIBUBE,CustomerGroupBE,Category,source_name,load_timestamp,report_flag, QuarterBE)
 select [deliveryl1], [deliveryl2], [subibu], [customergroup], [category],'BE', cast(GETDATE() as DATETIME2(6)), 'Y', quarter
from #t_di_be_temp1;

END