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
Proc_name : dbo.proc_fact_rr
author  : Dharmendra/Kulbhushan
Created On : 11/12/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    20251211     DK/KB       ititial     creating sp based on current logi.




exec dbo.proc_dim_employee

=======================================================================================================================================================================*/

CREATE OR ALTER PROCEDURE dbo.proc_RR_fact
as
BEGIN

select requestid
    ,parentrr
    ,rdglast_rcvddate
    ,talast_recvddate
    ,ageing_rdgrcvddate
    ,ageing_tarecvddate
    ,requiredby_date
    ,ageing_range
    ,rr_status
    ,requested_roleband
    ,designation
    ,openposition
    ,wip
    ,offered
    ,pendingoffer
    ,resourcefinalized
    ,skillcategory
    ,employeepractice
    ,empgrpprac
    ,technologygroup
    ,primaryskills
    ,secondaryskills
    ,vdu
    ,bu
    ,offshore_onsite
    ,customername
    ,projectdescription
    ,opportunityid
    ,opportunitystage
    ,position
    ,replacement_name
    ,replacement_empcode
    ,projecttype
    ,bill_startdate=cast(bill_startdate as date)
    ,bill_rate
    ,createdon
    ,createdby_empcode
    ,createdby_empname
    ,rmg_firstreceivedate
    ,practicedescription
    ,projectgrouppractice
    ,sourcer
    ,allocationenddate
    ,padesc
    ,psadesc
    ,position_type
    ,substatus
    ,plannedfullfillmentdate
    ,tamanager
    ,drop_closed_date
    ,dropreason
    ,companytype

,cost_centre=case when trim(leading '0' from cc_code)='' then 'NA' 
     when trim(leading '0' from cc_code) is null then 'NA' else trim(leading '0' from cc_code) end 
,vertical_bu=case when trim(vbu)='' then 'NA' when trim(vbu) is null then 'NA' else trim(vbu) end 
,customer=  case when trim(leading '0' from customercode)='' then 'NA' 
                when trim(leading '0' from customercode) is null then 'NA' else trim(leading '0' from customercode) end
,currency=  case when trim(currency)='' then 'NA' 
                when trim(currency) is null then 'NA' else trim(currency) end 
,wbs=       case when trim(project_code)='' then 'NA' 
                when trim(project_code) is null then 'NA' else trim(project_code) end
,proj_practice_code= case when trim(project_practice_code)='' then 'NA' 
                        when trim(project_practice_code) is null then 'NA' 
                        else trim(project_practice_code) end
,emp_practice_code= case when trim(employee_practice_code)='' then 'NA' 
                        when trim(employee_practice_code) is null then 'NA' 
                        else trim(employee_practice_code) end
into #t_stg_rr
from [lh_silver].[dbo].[t_stg_rr]
---select * from #t_stg_rr
---truncate table
truncate table gold.t_fact_rr



--- insert in fact table 
insert into gold.t_fact_rr(cost_centre_key,
		customer_key,wbs_key,currency_key,proj_practice_key,emp_practice_key,
        requestid,parentrr,requiredby_date,rdglast_rcvddate,ageing_rdgrcvddate,talast_recvddate,ageing_tarecvddate,ageing_range,rr_status,requested_roleband,openposition,wip,offered,pendingoffer,skillcategory,primaryskills,bu,offshore_onsite,opportunitystage,position,replacement_name,replacement_empcode,projecttype,bill_startdate,bill_rate,createdon,createdby_empcode,createdby_empname,rmg_firstreceivedate,sourcer,allocationenddate,plannedfullfillmentdate,padesc,psadesc,substatus,secondaryskills,designation,technologygroup,position_type,tamanager
,drop_closed_date,dropreason,companytype,opportunityid,resourcefinalized,source_name,load_timestamp,report_flag)
select cc.cost_centre_key
		,cust.customer_key
		,w.wbs_key
		,c.currency_key
		,p2.proj_practice_key
		,p.emp_practice_key
		,rr.requestid
		,rr.parentrr
		,rr.requiredby_date
		,rr.rdglast_rcvddate
		,rr.ageing_rdgrcvddate
		,rr.talast_recvddate
		,rr.ageing_tarecvddate
		,rr.ageing_range
		,rr.rr_status
		,rr.requested_roleband
		,rr.openposition
		,rr.wip
		,rr.offered
		,rr.pendingoffer
		,rr.skillcategory
		,rr.primaryskills
		,rr.bu
		,rr.offshore_onsite
		,rr.opportunitystage
		,rr.position
		,rr.replacement_name
		,rr.replacement_empcode
		,rr.projecttype
		,rr.bill_startdate
		,rr.bill_rate
		,rr.createdon
		,rr.createdby_empcode
		,rr.createdby_empname
		,rr.rmg_firstreceivedate
		,rr.sourcer
		,rr.allocationenddate
		,rr.plannedfullfillmentdate
		,rr.padesc
		,rr.psadesc
		,rr.substatus
		,rr.secondaryskills
		,rr.designation
		,rr.technologygroup
		,rr.position_type
		,rr.tamanager
		,rr.drop_closed_date
		,rr.dropreason
		,rr.companytype
		,rr.opportunityid
		,rr.resourcefinalized
		
    ,Source_name='IERR'
    ,Load_timestamp=cast(getdate() as datetime2(6))
    ---,update_timestamp=cast(getdate() as datetime2(6))
    ,Report_flag='Y'
--into gold.t_fact_rr
from #t_stg_rr rr
    left join (select cost_centre_key, trim(LEADING '0' FROM cost_centre) as cost_centre,vertical_bu from gold.t_dim_costcentre) cc 
               on  UPPER(trim(leading '0' from rr.cost_centre)) = UPPER(cc.cost_centre)
                and UPPER(rr.vertical_bu) = UPPER(cast(cc.vertical_bu as varchar(200)))
    left join (select wbs_key,trim(wbs) as wbs from gold.t_dim_wbs) w on UPPER(w.wbs) = UPPER(rr.wbs)
    left join gold.t_dim_currency c on UPPER(c.currency_code) = UPPER(rr.currency) ---- table is missing
     left join (select practice_key as emp_practice_key,trim(practice_code) as emppracticeCode
      from gold.t_dim_practice) p 
      on UPPER(trim(leading '0' from rr.emp_practice_code)) = UPPER(p.emppracticeCode)
    left join (select practice_key as proj_practice_key,trim(practice_code) as projpracticeCode from gold.t_dim_practice) p2 
                on UPPER(trim(leading '0' from rr.proj_practice_code)) = UPPER(p2.projpracticeCode)
    left join (select customer_key,trim(customer) as  customer from gold.t_dim_customer) cust 
    on UPPER(cust.customer) = UPPER(trim(leading '0' from rr.customer))
end

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
