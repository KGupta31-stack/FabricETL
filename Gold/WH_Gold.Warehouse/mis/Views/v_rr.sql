-- Auto Generated (Do not modify) 7532021B58E044D6DF63FF250704C4ED99B126655374C0389B0D2F51DFE0FAB2
/****** Object:  View [mis].[v_rr]    Script Date: 1/5/2026 3:09:43 PM ******/

CREATE      VIEW [mis].[v_rr]
 AS
 SELECT 
fact.requestid as "Request ID"
,fact.parentrr  as "Parent RR"
,fact.rdglast_rcvddate as "RDG Last Received Date"
,fact.talast_recvddate as "TA Last Received Date"
,fact.ageing_rdgrcvddate as "Ageing RDG Received Date"
,fact.ageing_tarecvddate as "Ageing TA Received Date"
,fact.requiredby_date as "Required By Date"
,fact.ageing_range as "Ageing Range"
,fact.rr_status as "RR Status"
,fact.requested_roleband as "Requested Roleband"
,fact.designation as "Designation"
,fact.openposition as "Open Position"
,fact.wip as "Work in Progress"
,fact.offered as "Offered"
,fact.pendingoffer as "Pending Offer"
,fact.resourcefinalized as "Resource Finalized"
,fact.skillcategory as "Skill Category"
,fact.technologygroup as "Technology Group" 
,fact.primaryskills as "Primary Skills"
,fact.secondaryskills as "Secondary Skills"
,fact.bu as "BU"
,fact.offshore_onsite as "Offshore/Onsite"
,fact.opportunityid as "Opportunity ID"
,fact.opportunitystage as "Opportunity Stage"
,fact.position as "Position"
,fact.replacement_name as "Replacement Name"
,fact.replacement_empcode as "Replacement EmployeeCode"
,fact.projecttype as "ProjectType"
,fact.bill_startdate as "Bill StartDate"
,fact.bill_rate as "Bill Rate"
,fact.createdon as "Created On"
,fact.createdby_empcode "Created By EmployeeCode"
,fact.createdby_empname "Created By EmployeeName"
,fact.rmg_firstreceivedate as "RMG First Receive Date" 
,fact.sourcer as "Sourcer" 
,fact.allocationenddate as "Allocation End Date"
,fact.padesc as "PA Description"
,fact.psadesc as "PSA Description	"
,fact.position_type as "Position Type"
,fact.substatus as "Sub Status"
,fact.plannedfullfillmentdate  as "Planned Fullfillment Date"
,fact.tamanager as "TA Manager"
,fact.drop_closed_date as "Drop Closed Date"
,fact.dropreason as "Drop Reason"
,fact.companytype as "Company Type"
,cc.cost_centre as "CC Code" --cc_code
,eprc.practice_code  as "Employee Practice Code" --employee_practice_code
,eprc.practice_desc  as "Employee Practice" --employeepractice
,eprc.group_practice  as "Employee Group Practice" --empgrpprac
,cu.customer as "Customer Code" --customercode
,cu.cust_name as "Customer Name" --customername
,wbs.wbs as "Project Code" -- project_code
,wbs.wbs_name as "Project Description" --projectdescription 
,pprc.practice_desc as "Practice Description" --practicedescription
,pprc.practice_code  as "Project Practice Code" --project_practice_code
,pprc.group_practice  as "Project Group Practice" --projectgrouppractice
,cr.currency as "Currency" 
,cc.vertical_bu as "VBU" --vbu
,cc.vertical_bu as "VDU" --vdu
, d.DeliveryL1,
d.DeliveryL2,
pprc.hbu,
d.isinclude AS isInclude,
DATEDIFF(day,fact.createdon,getdate()) as RR_Ageing,
case 
when DATEDIFF(day,fact.createdon,getdate()) < 15 then '< 15 Days'
when DATEDIFF(day,fact.createdon,getdate()) >= 15 and DATEDIFF(day,fact.createdon,getdate()) <= 30 then '15-30 Days'
when DATEDIFF(day,fact.createdon,getdate()) >= 31 and DATEDIFF(day,fact.createdon,getdate()) <= 45 then '31-45 Days'
when DATEDIFF(day,fact.createdon,getdate()) >= 46 and DATEDIFF(day,fact.createdon,getdate()) <= 60 then '46-60 Days'
when DATEDIFF(day,fact.createdon,getdate()) >= 61 and DATEDIFF(day,fact.createdon,getdate()) <= 90 then '61-90 Days'
else '> 90 Days'
end  as RR_Ageing_Range
  FROM gold.t_fact_rr fact
     LEFT JOIN gold.t_dim_costcentre cc ON fact.cost_centre_key = cc.cost_centre_key
     LEFT JOIN gold.t_dim_currency cr ON fact.currency_key = cr.currency_key
     LEFT JOIN gold.t_dim_wbs wbs ON fact.wbs_key = wbs.wbs_key
     LEFT JOIN gold.t_dim_customer cu ON fact.customer_key = cu.customer_key
     LEFT JOIN gold.t_dim_practice pprc ON fact.proj_practice_key = pprc.practice_key
     LEFT JOIN gold.t_dim_practice eprc ON fact.emp_practice_key = eprc.practice_key
	 left join [gold].[t_Delivery_Hierarchy] d on cc.vertical_bu= d.ibu 
and cc.vertical_du= case when d.subibu='%' then cc.vertical_du else d.subibu end 
and cu.customer_group= case when d.customergroup='%' then cu.customer_group else d.customergroup end
  WHERE fact.report_flag = 'Y';