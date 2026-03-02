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
Proc_name : dbo.proc_fact_travel_air 
author  : Deepika Rawat
Created On : 30/01/2026

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    30/01/2026     DR          initial     creating sp based on current logic.

exec dbo.proc_fact_travel_air
*/

CREATE OR ALTER               procedure dbo.proc_fact_travel_air 
as
Begin

Truncate table WH_Gold.gold.t_fact_travel_air;

Insert into  WH_Gold.gold.t_fact_travel_air 
    ([RowID],
	[RequestID] ,
	[RecordLocater] ,
	[EmpCode] ,
	[EmpName],
	[IBU],
	[Sector],
	[InvoiceDate],
	[TripStartDate],
	[TripEndDate],
	[BookingDate],
	[LeadTime],
	[TicketCost_USD],
	[Country] ,
	[Billable] ,
	[RoleBand] ,
	[DIS],
	[AmendmentType],
	[GrossFare],
	[NetFare],
	[CabinClass],
    [ItenaryType],
	[Airline] ,
	[Currency],
	[Corporate],
	[DataSource] ,
	[BookingChannel],
	[TicketNo] ,
	[Quarter],
	[InvoiceMonth],
	[LLFDetails],
	[IBU_Emp] ,
	[SubIBU_Emp] ,
	[Country_Emp],
	[Region_Emp] ,
	[source_name],
	[load_timestamp],
	[Report_flag])
select 	[RowID],
	--[Claim_Request_ID],
	[RequestID] ,
	[RecordLocater] ,
	[EmpCode] ,
	[EmpName],
	[IBU],
	[Sector],
	[InvoiceDate],
	[TripStartDate],
	[TripEndDate],
	[BookingDate],
	[LeadTime],
	[TicketCost_USD],
	[Country] ,
	[Billable] ,
	[RoleBand] ,
	[DIS],
	[AmendmentType],
	[GrossFare],
	[NetFare],
	[CabinClass],
    ItineraryType	as [ItenaryType],
	[Airline] ,
	[Currency],
	[Corporate],
	[DataSource] ,
	[BookingChannel],
	[TicketNo] ,
	[Quarter],
	[InvoiceMonth],
	LLF as [LLFDetails],
	[IBU_Emp] ,
	[SubIBU_Emp] ,
	[Country_Emp],
	[Region_Emp] ,
	[source_name]='IETA',
	[load_timestamp]=cast(getdate() as datetime2(6)),
	[Report_flag]='Y'
 from LH_Silver.dbo.t_stg_air_travel


End

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
