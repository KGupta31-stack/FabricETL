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
procedure Name : dbo.proc_cvb_ref_period
Author  : Dharmendra/Kulbhushan
Created On : 28/11/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    30/12/2025     DK/KB       initial     creating sp based on current logic.


--DROP PROCEDURE dbo.proc_cvb_ref_period
*/


CREATE OR ALTER   PROCEDURE dbo.proc_cvb_ref_period
as
BEGIN
truncate table [WH_Gold].[gold].[t_ref_cvb_period]
insert into [WH_Gold].[gold].[t_ref_cvb_period](period_key,time,load_timestamp)
select distinct p.period_key, p.src_time, load_timestamp = cast(getdate() as datetime2(6))
from  [LH_Silver].[dbo].[t_stg_cvb] c left join [WH_Gold].[gold].[t_dim_period] p on p.src_time= c.TIME    

end 

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
