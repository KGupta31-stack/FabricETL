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

exec dbo.proc_cvb_dim_employee

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse",
-- META   "frozen": true,
-- META   "editable": false
-- META }

-- CELL ********************

/*==========================================================================================================================================================
Proc_name : proc_cvb_dim_employee
author  : Dharmendra/Kulbhushan
Created On : 28/11/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    20251128     DK/KB       initial     creating sp based on current logic.
2.	20251215	DK/KB			20251215	fixing the issues 
3	20251229	DK/KB			20251229	handling null where comparing THE columns
4   20260106    DK/KB			20260106	added leading 0, added time column,modified IPMS allocation from and to date, added order by TIME Desc in ln 66,

--DROP PROCEDURE dbo.proc_dim_employee
exec dbo.proc_dim_employee

=======================================================================================================================================================================*/

CREATE OR ALTER                      PROCEDURE dbo.proc_cvb_dim_employee
as
BEGIN

--- getting data from silver.t_stg_cvb
select distinct trim(leading '0' from PERNR) as pernr, ---20260106
trim(A.TIME) as time,
A.PERCENTAGE as percentage,
trim(A.BUKRS) as company_code,
trim(A.LVL) as lvl,
trim(A.NAME) as empname,
trim(A.DIS) as dis,
trim(A.PERSG) as empgrp,
A.NTL_EXP as ntl_experience,
A.PREV_EXP as previous_experience,
A.TOT_EXP as total_experience,
CASE WHEN A.DOJ <> '00000000' THEN cast(trim(A.DOJ) as date) ELSE NULL END as doj,
CASE WHEN A.OLD_PERSNO = '00000000' THEN '0' ELSE 
trim(leading '0' from A.OLD_PERSNO) END as old_persno, ---20260106
trim(A.PTEXT) as employee_type,
CASE WHEN A.LVDATE <> '00000000' THEN cast(trim(A.LVDATE) as date) ELSE NULL END as leavingdate,
trim(leading '0' from A.SUPV_CD) as supervisor_empcode,  ---20260106
trim(A.SUPV_NM) as supervisor_name,
trim(A.EMP_GRP_PRCT) as emp_group_practice,
trim(A.EMP_PRACTICE) as emp_practice_cd,
trim(A.EMP_PRCT_DESC) as emp_practice,
trim(A.EMP_GRP_PR_DESC) as emp_grp_pr_desc,
trim(A.EmpHorizontal) as emphorizontal,
trim(A.PERSK) as employee_subgroup,
trim(A.TRCAT) as trainee_category,
trim(leading '0' from A.BASE_PERNR) as baseempno,
trim(A.ON_OFF) as location,
trim(A.BUTXT) as company_name,
CASE WHEN A.DOJ_OLD <> '00000000' THEN cast(trim(A.DOJ_OLD) as date) ELSE NULL END as doj_old,
trim(A.WBS_C) as ipms_wbs_code,
trim(A.ZPRPS_PROJTYPE) as wbs_type,
trim(A.WBS_NM) as ipms_wbs_name,
trim(A.KUNNR)as customer_code,  ---20260106
trim(A.CUST_NAME) as customer_name,
trim(leading '0' from A.PRCTR) as cost_centre,	---20260106
trim(A.COSTGRP_DESC) as bu_cost_group,
trim(A.STAFFING_FR) as ipms_allocation_from_date,
trim(A.STAFFING_TO) as ipms_allocation_to_date,
trim(A.VERT_BU) as vbu,
trim(A.VERT_DU) as vdu,
trim(A.CUSTOMER_GRP) as account_customer_group,
effective_flag
into #raw_data
--from (select *,row_number() over (partition by PERNR,TIME order by PERCENTAGE desc) as rn from LH_silver.dbo.t_stg_cvb) A 
from (select *,row_number() over (partition by PERNR order by TIME Desc, PERCENTAGE desc) as rn from LH_silver.dbo.t_stg_cvb) A ---20260106 
	left join(SELECT * FROM  gold.t_dim_employee WHERE  effective_flag='Y')  
	as emp on emp.empno=trim(leading '0' from A.PERNR) 
where A.rn=1   
    --AND A.TIME in (select max (TIME) from LH_silver.dbo.t_stg_cvb) ---20260106 (Not Required)

--SELECT DISTINCT ipms_allocation_from_date FROM #raw_data order by ipms_allocation_from_date 

select pernr  as   empno
		,time
		,percentage
		,company_code
		,lvl   as    empband
		,lvl   as    role_band
		,empname
		,dis
		,empgrp
		,ntl_experience
		,previous_experience
		,total_experience
		,doj=cast(FORMAT(CAST(doj AS date), 'yyyy-MM-dd') as date)
		,old_persno   as    prev_empno
		,old_persno   as    prev_employee_code
		,employee_type
		,leavingdate= CASE WHEN leavingdate IS NOT NULL THEN
         cast(FORMAT(cast(leavingdate AS DATETIME2(6)), 'yyyy-MM-dd') as date) ELSE NULL END
		,supervisor_empcode
		,supervisor_name
		,emp_group_practice
		,emp_practice_cd
		,emp_practice
		,emp_grp_pr_desc
		,emphorizontal
		,employee_subgroup
		,trainee_category
		,baseempno
		,location
		,company_name

		,CASE WHEN doj_old IS NOT NULL THEN
         cast (FORMAT( doj_old, 'yyyy-MM-dd') as date) ELSE NULL END  as doj_prevempno
		,doj_old   as    prev_doj
		,ipms_wbs_code
		,wbs_type
		,ipms_wbs_name
		,customer_code
		,customer_name
		,cost_centre
		,bu_cost_group
		,ipms_allocation_from_date = CASE WHEN ipms_allocation_from_date <> '00000000' THEN 
        cast(FORMAT(cast(ipms_allocation_from_date AS DATE) , 'yyyy-MM-dd') as date) ELSE NULL END
		,ipms_allocation_to_date=
        CASE WHEN ipms_allocation_to_date <> '00000000' THEN 
        cast(FORMAT(cast(ipms_allocation_to_date AS DATE) , 'yyyy-MM-dd') as date) ELSE NULL END
		,vbu
		,vdu
		,account_customer_group
		,effective_flag
		--effective_from=cast('1990-01-01' as date) -- derived column
		,effective_from=cast(getdate() as date)   ---20260106
		,effective_to=cast('9999-12-31' as date)-- derived column
		,load_timestamp=cast(getdate() as datetime2(6))-- derived column
		,source_name='IECB'-- derived column
		,delete_flag='0'-- derived column
	,hash_key=convert(varchar(250), HASHBYTES('SHA1', CONCAT(pernr, 'Y')),2)   
	,update_timestamp=cast(getdate() as datetime2(6))-- derived column
into #final_data
from #raw_data


---Insert streem unmatched records meaning new records
insert into gold.t_dim_employee(empno,time,company_code,empband,role_band,empname,dis,empgrp,ntl_experience,previous_experience,total_experience,doj,prev_empno,prev_employee_code
		,employee_type,leavingdate,supervisor_empcode,supervisor_name,emp_group_practice,emp_practice_cd,emp_practice,emp_grp_pr_desc,emphorizontal,employee_subgroup
		,trainee_category,baseempno,location,company_name,doj_prevempno,ipms_wbs_code,wbs_type,ipms_wbs_name,customer_code,customer_name,cost_centre,bu_cost_group
		,ipms_allocation_from_date ,ipms_allocation_to_date,vbu,vdu,account_customer_group
		,effective_flag,effective_from,effective_to,source_name,load_timestamp,update_timestamp,delete_flag
        ,hash_key, prev_doj)
select empno,time,company_code,empband,role_band,empname,dis,empgrp,ntl_experience,previous_experience,total_experience,doj,prev_empno,prev_employee_code
		,employee_type,leavingdate,supervisor_empcode,supervisor_name,emp_group_practice,emp_practice_cd,emp_practice,emp_grp_pr_desc,emphorizontal,employee_subgroup
		,trainee_category,baseempno,location,company_name,doj_prevempno,ipms_wbs_code,wbs_type,ipms_wbs_name,customer_code,customer_name,cost_centre,bu_cost_group
		,ipms_allocation_from_date ,ipms_allocation_to_date,vbu,vdu,account_customer_group
		,effective_flag='Y'
		,effective_from
		,effective_to
		,source_name
		,load_timestamp
		,update_timestamp
		,delete_flag
		, hash_key--derived column
		, prev_doj
		from #final_data where effective_flag is null

---- matched record SCD 1
merge into gold.t_dim_employee as gold
using (
select t1.empno,t1.baseempno,t1.dis,t1.empgrp,t1.trainee_category,t1.prev_empno,t1.empname,t1.empband,t1.emp_practice_cd,t1.emp_practice,t1.emp_group_practice,t1.emp_grp_pr_desc,t1.emphorizontal,t1.location
	,t1.doj,t1.leavingdate,t1.doj_prevempno,t1.employee_type,t1.employee_subgroup,t1.company_code,t1.company_name,t1.role_band,t1.supervisor_empcode,t1.supervisor_name,t1.ntl_experience,t1.previous_experience
	,t1.total_experience,t1.prev_employee_code,t1.prev_doj,t1.ipms_wbs_code,t1.ipms_wbs_name,t1.wbs_type,t1.ipms_allocation_from_date,t1.ipms_allocation_to_date,t1.cost_centre,t1.vbu,t1.vdu,t1.bu_cost_group,t1.customer_code
	,t1.customer_name,t1.account_customer_group,t1.effective_flag,t1.time---,emp.employee_key
	,hash_key=convert(varchar(250), HASHBYTES('SHA1', CONCAT(t1.empno, t1.effective_flag)),2)--derived column
	,update_timestamp=cast(getdate() as datetime2(6))
	,source_name,effective_to,effective_from,load_timestamp,delete_flag

--into #update_date
from #final_data t1 ----left join(select * from gold.t_dim_employee where effective_flag='Y') emp on t1.empno=emp.empno
where t1.effective_flag is not null
) src
on gold.empno =src.empno and gold.effective_flag='Y'
and  gold.dis =src.dis
and  gold.emp_practice =src.emp_practice
and  gold.emp_group_practice =src.emp_group_practice
and  gold.emp_grp_pr_desc =src.emp_grp_pr_desc
and  gold.emphorizontal =src.emphorizontal
and  gold.location =src.location
and  gold.ipms_wbs_code =src.ipms_wbs_code
and  gold.ipms_wbs_name =src.ipms_wbs_name
and  gold.wbs_type =src.wbs_type
--and  gold.ipms_allocation_from_date =src.ipms_allocation_from_date
--and  gold.ipms_allocation_to_date =src.ipms_allocation_to_date
and ISNULL(gold.ipms_allocation_from_date, '1900-01-01') = ISNULL(src.ipms_allocation_from_date, '1900-01-01') ---20260106
and  ISNULL(gold.ipms_allocation_to_date, '1900-01-01') = ISNULL(src.ipms_allocation_to_date, '1900-01-01')  ---20260106
and  gold.vbu =src.vbu
and  gold.vdu =src.vdu
and  gold.customer_code =src.customer_code
and  gold.customer_name =src.customer_name
and  gold.account_customer_group =src.account_customer_group

when matched and
 	ISNULL(src.baseempno,'') != ISNULL(gold.baseempno,'')--20251229
	or  ISNULL(src.empgrp,'') != ISNULL(gold.empgrp,'')--20251229
	or  ISNULL(src.trainee_category,'') != ISNULL(gold.trainee_category,'')--20251229
	or  ISNULL(src.prev_empno,'') != ISNULL(gold.prev_empno,'')--20251229
	or  ISNULL(src.location,'') != ISNULL(gold.location,'')--20251229
	or  ISNULL(src.empname,'') != ISNULL(gold.empname,'')--20251229
	or  ISNULL(src.empband,'') != ISNULL(gold.empband,'')--20251229
	or  ISNULL(src.emp_practice_cd,'') != ISNULL(gold.emp_practice_cd,'')--20251229
	or  ISNULL(src.doj,'') != ISNULL(gold.doj,'')--20251229
	or  ISNULL(src.employee_type,'') != ISNULL(gold.employee_type,'')--20251229
	or  ISNULL(src.employee_subgroup,'') != ISNULL(gold.employee_subgroup,'')--20251229
	or  ISNULL(src.company_code,'') != ISNULL(gold.company_code,'')--20251229
	or  ISNULL(src.company_name,'') != ISNULL(gold.company_name,'')--20251229
	or  ISNULL(src.role_band,'') != ISNULL(gold.role_band,'')--20251229
	or  ISNULL(src.supervisor_empcode,'') != ISNULL(gold.supervisor_empcode,'')--20251229
	or  ISNULL(src.supervisor_name,'') != ISNULL(gold.supervisor_name,'')--20251229
	or  ISNULL(src.ntl_experience,'') != ISNULL(gold.ntl_experience,'')--20251229
	or  ISNULL(src.previous_experience,'') != ISNULL(gold.previous_experience,'')--20251229
	or  ISNULL(src.total_experience,'') != ISNULL(gold.total_experience,'')--20251229
	or  ISNULL(src.cost_centre,'') != ISNULL(gold.cost_centre,'')--20251229
	or  ISNULL(src.bu_cost_group,'') != ISNULL(gold.bu_cost_group,'')--20251229
	or  ISNULL(src.prev_employee_code,'') != ISNULL(gold.prev_employee_code,'')--20251229
	---or  src.prev_doj != gold.prev_doj ---- 20251215 it was giving error
	or  ISNULL(src.prev_doj,'')  != ISNULL(gold.prev_doj,'')--- 20251215 with this fixing --20251229
then

update set

		
		gold.baseempno=src.baseempno
		,gold.time = src.time  ---20260106
		,gold.dis=src.dis
		,gold.empgrp=src.empgrp
		,gold.trainee_category=src.trainee_category
		,gold.prev_empno=src.prev_empno
		,gold.location=src.location
		,gold.empname=src.empname
		,gold.empband=src.empband
		,gold.emp_practice_cd=src.emp_practice_cd
		,gold.emp_practice=src.emp_practice
		,gold.emp_group_practice=src.emp_group_practice
		,gold.doj=src.doj
		,gold.leavingdate=src.leavingdate
		,gold.doj_prevempno=src.doj_prevempno
		,gold.employee_type=src.employee_type
		,gold.employee_subgroup=src.employee_subgroup
		,gold.company_code=src.company_code
		,gold.company_name=src.company_name
		,gold.role_band=src.role_band
		,gold.supervisor_empcode=src.supervisor_empcode
		,gold.supervisor_name=src.supervisor_name
		,gold.ntl_experience=src.ntl_experience
		,gold.previous_experience=src.previous_experience
		,gold.total_experience=src.total_experience
		,gold.ipms_wbs_code=src.ipms_wbs_code
		,gold.ipms_wbs_name=src.ipms_wbs_name
		,gold.wbs_type=src.wbs_type
		,gold.ipms_allocation_from_date=src.ipms_allocation_from_date
		,gold.ipms_allocation_to_date=src.ipms_allocation_to_date
		,gold.cost_centre=src.cost_centre
		,gold.vbu=src.vbu
		,gold.vdu=src.vdu
		,gold.bu_cost_group=src.bu_cost_group
		,gold.customer_code=src.customer_code
		,gold.customer_name=src.customer_name
		,gold.account_customer_group=src.account_customer_group
		,gold.prev_employee_code=src.prev_employee_code
		,gold.prev_doj=src.prev_doj
		,gold.effective_flag=src.effective_flag
		,gold.effective_from=src.effective_from
		,gold.effective_to=src.effective_to
		,gold.load_timestamp=src.load_timestamp
		,gold.source_name=src.source_name
		,gold.delete_flag=src.delete_flag
		,gold.emp_grp_pr_desc=src.emp_grp_pr_desc
		,gold.emphorizontal=src.emphorizontal
		,gold.hash_key=src.hash_key
		,gold.update_timestamp=src.update_timestamp
		
;
---- matched record SCD 2

select t1.empno,t1.baseempno,t1.dis,t1.empgrp,t1.trainee_category,t1.prev_empno,
t1.empname,t1.empband,t1.emp_practice_cd,t1.emp_practice,t1.emp_group_practice,
t1.emp_grp_pr_desc,t1.emphorizontal,t1.location
	,t1.doj,t1.leavingdate,t1.doj_prevempno,t1.employee_type,t1.employee_subgroup,t1.company_code,t1.company_name,t1.role_band,t1.supervisor_empcode,t1.supervisor_name,t1.ntl_experience,t1.previous_experience
	,t1.total_experience,t1.prev_employee_code,t1.prev_doj,t1.ipms_wbs_code,t1.ipms_wbs_name,t1.wbs_type,t1.ipms_allocation_from_date,t1.ipms_allocation_to_date,t1.cost_centre,t1.vbu,t1.vdu,t1.bu_cost_group,t1.customer_code
	,t1.customer_name,t1.account_customer_group,t1.time--,emp.employee_key
	--,hash_key=convert(varchar(250), HASHBYTES('SHA1', CONCAT(t1.empno, 'N')),2)--derived column
	--,effective_flag='N'
	---,effective_to=DATEADD(d,-1,GETDATE())
	--,source_name='IECB'
	,load_timestamp=cast(getdate() as datetime2(6))
	---,update_timestamp=cast(getdate() as datetime2(6))
	--,delete_flag='0'
into #scd2
from #final_data t1 left join(select * from gold.t_dim_employee where effective_flag='Y') emp on t1.empno=emp.empno
where t1.effective_flag is not null
and(
ISNULL(t1.vdu,'') != ISNULL(emp.vdu,'') or---20251229
 ISNULL(t1.account_customer_group,'') != ISNULL(emp.account_customer_group,'') or---20251229
 ISNULL(t1.customer_name,'') != ISNULL(emp.customer_name,'') or---20251229
 ISNULL(t1.customer_code,'') != ISNULL(emp.customer_code,'') or ---20251229
 t1.ipms_allocation_to_date != emp.ipms_allocation_to_date or ---20251229
 t1.ipms_allocation_from_date!= emp.ipms_allocation_from_date or---20251229
 ISNULL(t1.vbu,'') != ISNULL(emp.vbu,'') or---20251229
ISNULL( t1.wbs_type,'')!= ISNULL(emp.wbs_type,'') or---20251229
 ISNULL(t1.emp_practice,'') != ISNULL(emp.emp_practice,'') or---20251229
 ISNULL(t1.ipms_wbs_code,'') != ISNULL(emp.ipms_wbs_code,'') or---20251229
 ISNULL(t1.ipms_wbs_name,'') != ISNULL(emp.ipms_wbs_name,'') or---20251229
 ISNULL(t1.dis,'') !=   ISNULL(emp.dis,'') or
 ISNULL(t1.emp_group_practice,'') != ISNULL(emp.emp_group_practice,'') or---20251229
 ISNULL(t1.emp_grp_pr_desc,'') != ISNULL(emp.emp_grp_pr_desc,'') or---20251229
 ISNULL(t1.emphorizontal,'') != ISNULL(emp.emphorizontal,''))---20251229


--- scd2 update
update gold set
 gold.hash_key=convert(varchar(250), HASHBYTES('SHA1', CONCAT(src.empno, 'N')),2),
gold.effective_flag='N',
gold.effective_to=cast(DATEADD(d,-1,GETDATE()) as date),
gold.source_name='IECB',
gold.update_timestamp=cast(getdate() as datetime2(6)),
gold.delete_flag='0'
from gold.t_dim_employee gold inner join #scd2 src on gold.empno=src.empno and gold.effective_flag='Y'

------ scd2 insert
insert into gold.t_dim_employee(
empno,baseempno,dis,empgrp,trainee_category,prev_empno,empname,empband,emp_practice_cd,emp_practice,emp_group_practice,emp_grp_pr_desc,emphorizontal,location
	,doj,leavingdate,doj_prevempno,employee_type,employee_subgroup,company_code,company_name,role_band,supervisor_empcode,supervisor_name,ntl_experience,previous_experience
	,total_experience,prev_employee_code,prev_doj,ipms_wbs_code,ipms_wbs_name,wbs_type,ipms_allocation_from_date,ipms_allocation_to_date,cost_centre,vbu,vdu,bu_cost_group,customer_code
	,customer_name,account_customer_group,time
	,hash_key
	,effective_flag
	,effective_to
	,effective_from
	,source_name
	,load_timestamp
	,update_timestamp
	,delete_flag
	)

select  src.empno,src.baseempno,src.dis,src.empgrp,src.trainee_category,src.prev_empno,src.empname,src.empband,src.emp_practice_cd,src.emp_practice,src.emp_group_practice,src.emp_grp_pr_desc,src.emphorizontal,src.location
	,src.doj,src.leavingdate,src.doj_prevempno,src.employee_type,src.employee_subgroup,src.company_code,src.company_name,src.role_band,src.supervisor_empcode,src.supervisor_name,src.ntl_experience,src.previous_experience
	,src.total_experience,src.prev_employee_code,src.prev_doj,src.ipms_wbs_code,src.ipms_wbs_name,src.wbs_type,src.ipms_allocation_from_date,src.ipms_allocation_to_date,src.cost_centre,src.vbu,src.vdu,src.bu_cost_group,src.customer_code,src.customer_name,src.account_customer_group
,src.time
	,convert(varchar(250), HASHBYTES('SHA1', CONCAT(src.empno, 'Y')),2)--hash_key
	,'Y'---effective_flag
	,cast('9999-12-31' as date) as effective_to
	, cast(getdate() as datetime2(6)) as effective_from
	,'IECB' as source_name
	,cast(getdate() as datetime2(6)) as load_timestamp
	,cast(getdate() as datetime2(6)) as update_timestamp
	,0--delete_flag
	from #scd2 as src
	

end

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
