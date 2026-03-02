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

-- MARKDOWN ********************

-- proc_di_be_utilization

-- CELL ********************

/*==========================================================================================================================================================
Proc_name : dbo.proc_di_be_utilization
author  : Dharmendra/Kulbhushan
Created On : 29/12/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    20251229     DK/KB       initial     creating sp based on current logic.

exec dbo.proc_di_be_utilization

=======================================================================================================================================================================*/
CREATE OR ALTER PROCEDURE dbo.proc_di_be_utilization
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



-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
