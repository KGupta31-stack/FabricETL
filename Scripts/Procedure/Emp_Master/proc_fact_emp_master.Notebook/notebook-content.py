# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {}
# META }

# CELL ********************

proc_t_fact_employee_master

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# MAGIC %%sql
# MAGIC CREATE OR ALTER   PROCEDURE dbo.proc_t_fact_employee_master
# MAGIC AS
# MAGIC BEGIN
# MAGIC 
# MAGIC SELECT 
# MAGIC        mandt as mandt
# MAGIC       ,empno as empno
# MAGIC       ,baseemp as baseempno
# MAGIC       ,co_code as company_code
# MAGIC       ,co_txt as company_name
# MAGIC       ,on_off as onsite_offshore
# MAGIC       ,persg as empgrp
# MAGIC       ,persk as employee_subgroup
# MAGIC       ,ou as organizational_unit
# MAGIC       ,outxt as outxt
# MAGIC       ,oulong as organizational_unit_name
# MAGIC       ,name as empname
# MAGIC       ,gender as gender
# MAGIC       ,pa as pa_code
# MAGIC       ,patxt as pa_name
# MAGIC       ,psa as psa_code
# MAGIC       ,psatxt as psa
# MAGIC       ,posid as posid
# MAGIC       ,post1 as post1
# MAGIC       ,kunnr as kunnr
# MAGIC       ,cust_name as cust_name
# MAGIC       ,customer_grp as customer_grp
# MAGIC       ,custgrp_flg as custgrp_flg
# MAGIC       ,cc_code as cc_code
# MAGIC       ,cc_txt as cc_txt
# MAGIC       ,costgrp as costgrp
# MAGIC       ,costgrp_desc as costgrp_desc
# MAGIC       ,vertical_bu as vertical_bu
# MAGIC       ,vert_bu_desc as vert_bu_desc
# MAGIC       ,vertical_du as vertical_du
# MAGIC       ,role as role
# MAGIC       ,roletxt as role_description
# MAGIC       ,doj as doj
# MAGIC       ,dob as dob
# MAGIC       ,bplan as bplan
# MAGIC       ,band as empband
# MAGIC       ,dis as dis
# MAGIC       ,disp as disp
# MAGIC       ,proj_prac_code as proj_practice_code
# MAGIC       ,practice_desc as practice_desc
# MAGIC       ,zzpersno as prev_employee_code
# MAGIC       ,billstat1 as billstat1
# MAGIC       ,billstat2 as billstat2
# MAGIC       ,billstat3 as billstat3
# MAGIC       ,billstat4 as billstat4
# MAGIC       ,mnth1 as mnth1
# MAGIC       ,mnth2 as mnth2
# MAGIC       ,mnth3 as mnth3
# MAGIC       ,mnth4 as mnth4
# MAGIC       ,supervcode as supervisor_empcode
# MAGIC       ,supv_ename as supervisor_name
# MAGIC       ,emp_prct as emp_practice_code
# MAGIC       ,emp_prct_desc as emp_practice_desc
# MAGIC       ,prev_exp as previous_experience 
# MAGIC       ,ntl_exp as ntl_experience
# MAGIC       ,tot_exp as total_experience
# MAGIC       ,ptext as employee_type
# MAGIC       ,col_display as col_display
# MAGIC       ,val_display as val_display
# MAGIC       ,seq_order as seq_order
# MAGIC       ,vertical as vertical
# MAGIC       ,wbstype as wbs_type
# MAGIC       ,wbstype_desc as wbs_type_desc
# MAGIC       ,bpc_practice as bpc_practice
# MAGIC       ,bpc_practice_desc as bpc_practice_desc
# MAGIC       ,desig_desc as designation
# MAGIC       ,sls_sub_cls_txt as sales_classifier
# MAGIC       ,ktext as ktext
# MAGIC       ,hr_grp_prctdesc as emp_group_practice
# MAGIC       ,ipms_wbs as ipms_wbs_code
# MAGIC       ,ipms_wbsnm as ipms_wbs_name
# MAGIC       ,ipms_wbstype as ipms_wbs_type
# MAGIC       ,ipms_cc_code as ipms_cost_centre
# MAGIC       ,ipms_cc_txt as ipms_cost_centre_nm
# MAGIC       ,ipms_prct_desc as ipms_practice
# MAGIC       ,ipms_vbu as ipms_vertical_vbu
# MAGIC       ,ipms_vdu as ipms_vertical_vdu
# MAGIC       ,ipms_costgrp_desc as ipms_cost_grp_desc
# MAGIC       ,ipms_kunnr as ipms_customer_code
# MAGIC       ,ipms_cust_name as ipms_customer_name
# MAGIC       ,ipms_cust_grp as ipms_customer_group
# MAGIC       ,ipms_grp_prctdesc as ipms_group_practice_desc
# MAGIC       ,ipms_practice_code as ipms_practice_code
# MAGIC       ,ipms_costgrp as ipms_costgrp
# MAGIC       ,landx as country
# MAGIC       ,case when staffing_fr = '00000000' then '1900-01-01'
# MAGIC 	   else cast(FORMAT(cast(staffing_fr as  date), 'yyyy-MM-dd') as VARCHAR(10)) END ipms_allocation_from_date 
# MAGIC 	   ,case when staffing_to = '00000000' then '1900-01-01'
# MAGIC 	   else cast(FORMAT(cast(staffing_to as  date), 'yyyy-MM-dd') as VARCHAR(10)) END ipms_allocation_to_date 
# MAGIC       ,forced_alloc as forced_allocation
# MAGIC       ,trcat as trainee_category
# MAGIC       ,smemail as email
# MAGIC       ,predoj as prev_doj
# MAGIC       ,monthdesc1 as monthdesc1
# MAGIC       ,monthdesc2 as monthdesc2
# MAGIC       ,monthdesc3 as monthdesc3
# MAGIC       ,monthdesc4 as monthdesc4
# MAGIC       ,skillgrouppractice as skillgrouppractice
# MAGIC       ,skillpractice_domain as skillpractice_domain
# MAGIC       ,areaofwork as areaofwork
# MAGIC       ,technologygroup as technologygroup
# MAGIC       ,skills as skills
# MAGIC       ,EmpHorizontal as emphorizontal
# MAGIC       ,Horizontal as horizontal
# MAGIC       ,source_name = 'IEEM'
# MAGIC       ,load_timestamp = cast(getdate() as datetime2(6))
# MAGIC       ,update_timestamp = cast(getdate() as datetime2(6))
# MAGIC       ,report_flag = 'T'
# MAGIC       ,delete_flag = 'N'
# MAGIC       ,load_month = case when month(getDate()) =1 then 'Jan'
# MAGIC  when month(getDate()) =2 then 'Feb' 
# MAGIC  when month(getDate()) =3 then 'Mar'
# MAGIC   when month(getDate()) =4 then 'Apr'
# MAGIC    when month(getDate()) =5 then 'May'
# MAGIC    when month(getDate()) =6 then 'Jun'
# MAGIC  when month(getDate()) = 7 then 'Jul'
# MAGIC   when month(getDate()) = 8 then 'Aug'
# MAGIC   when month(getDate()) = 9 then 'Sep'
# MAGIC    when month(getDate()) =10 then 'Oct'
# MAGIC  when month(getDate()) =11 then 'Nov'
# MAGIC   when month(getDate()) =12 then 'Dec' Else  'NA' END
# MAGIC      ,load_year = year(getDate())
# MAGIC         into #temp_employee_master
# MAGIC         FROM  LH_Silver.dbo.t_stg_employee_master;
# MAGIC 
# MAGIC         INSERT INTO WH_Gold.gold.t_fact_employee_master
# MAGIC         (
# MAGIC             mandt
# MAGIC 	,empno
# MAGIC 	,baseempno
# MAGIC 	,company_code
# MAGIC 	,company_name
# MAGIC 	,onsite_offshore
# MAGIC 	,empgrp
# MAGIC 	,employee_subgroup
# MAGIC 	,organizational_unit
# MAGIC 	,outxt
# MAGIC 	,organizational_unit_name
# MAGIC 	,empname
# MAGIC 	,gender
# MAGIC 	,pa_code
# MAGIC 	,pa_name
# MAGIC 	,psa_code
# MAGIC 	,psa
# MAGIC 	,posid
# MAGIC 	,post1
# MAGIC 	,kunnr
# MAGIC 	,cust_name
# MAGIC 	,customer_grp
# MAGIC 	,custgrp_flg
# MAGIC 	,cc_code
# MAGIC 	,cc_txt
# MAGIC 	,costgrp
# MAGIC 	,costgrp_desc
# MAGIC 	,vertical_bu
# MAGIC 	,vert_bu_desc
# MAGIC 	,vertical_du
# MAGIC 	,role
# MAGIC 	,role_description
# MAGIC 	,doj
# MAGIC 	,dob
# MAGIC 	,bplan
# MAGIC 	,empband
# MAGIC 	,dis
# MAGIC 	,disp
# MAGIC 	,proj_practice_code
# MAGIC 	,practice_desc
# MAGIC 	,prev_employee_code
# MAGIC 	,billstat1
# MAGIC 	,billstat2
# MAGIC 	,billstat3
# MAGIC 	,billstat4
# MAGIC 	,mnth1
# MAGIC 	,mnth2
# MAGIC 	,mnth3
# MAGIC 	,mnth4
# MAGIC 	,supervisor_empcode
# MAGIC 	,supervisor_name
# MAGIC 	,emp_practice_code
# MAGIC 	,emp_practice_desc
# MAGIC 	,previous_experience 
# MAGIC 	,ntl_experience
# MAGIC 	,total_experience
# MAGIC 	,employee_type
# MAGIC 	,col_display
# MAGIC 	,val_display
# MAGIC 	,seq_order
# MAGIC 	,vertical
# MAGIC 	,wbs_type
# MAGIC 	,wbs_type_desc
# MAGIC 	,bpc_practice
# MAGIC 	,bpc_practice_desc
# MAGIC 	,designation
# MAGIC 	,sales_classifier
# MAGIC 	,ktext
# MAGIC 	,emp_group_practice
# MAGIC 	,ipms_wbs_code
# MAGIC 	,ipms_wbs_name
# MAGIC 	,ipms_wbs_type
# MAGIC 	,ipms_cost_centre
# MAGIC 	,ipms_cost_centre_nm
# MAGIC 	,ipms_practice
# MAGIC 	,ipms_vertical_vbu
# MAGIC 	,ipms_vertical_vdu
# MAGIC 	,ipms_cost_grp_desc
# MAGIC 	,ipms_customer_code
# MAGIC 	,ipms_customer_name
# MAGIC 	,ipms_customer_group
# MAGIC 	,ipms_group_practice_desc
# MAGIC 	,ipms_practice_code
# MAGIC 	,ipms_costgrp
# MAGIC 	,country
# MAGIC 	,ipms_allocation_from_date
# MAGIC 	,ipms_allocation_to_date
# MAGIC 	,forced_allocation
# MAGIC 	,trainee_category
# MAGIC 	,email
# MAGIC 	,prev_doj
# MAGIC 	,monthdesc1
# MAGIC 	,monthdesc2
# MAGIC 	,monthdesc3
# MAGIC 	,monthdesc4
# MAGIC 	,skillgrouppractice
# MAGIC 	,skillpractice_domain
# MAGIC 	,areaofwork
# MAGIC 	,technologygroup
# MAGIC 	,skills
# MAGIC 	--,geo
# MAGIC 	--,nationality
# MAGIC 	--,country_of_work
# MAGIC 	--,city_of_work
# MAGIC 	,emphorizontal
# MAGIC 	,horizontal
# MAGIC 	--,nation
# MAGIC 	--,project_horizontal
# MAGIC 	,source_name
# MAGIC 	,report_flag
# MAGIC 	,load_month
# MAGIC 	,load_year 
# MAGIC  )
# MAGIC         select 
# MAGIC        mandt
# MAGIC 	,empno
# MAGIC 	,baseempno
# MAGIC 	,company_code
# MAGIC 	,company_name
# MAGIC 	,onsite_offshore
# MAGIC 	,empgrp
# MAGIC 	,employee_subgroup
# MAGIC 	,organizational_unit
# MAGIC 	,outxt
# MAGIC 	,organizational_unit_name
# MAGIC 	,empname
# MAGIC 	,gender
# MAGIC 	,pa_code
# MAGIC 	,pa_name
# MAGIC 	,psa_code
# MAGIC 	,psa
# MAGIC 	,posid
# MAGIC 	,post1
# MAGIC 	,kunnr
# MAGIC 	,cust_name
# MAGIC 	,customer_grp
# MAGIC 	,custgrp_flg
# MAGIC 	,cc_code
# MAGIC 	,cc_txt
# MAGIC 	,costgrp
# MAGIC 	,costgrp_desc
# MAGIC 	,vertical_bu
# MAGIC 	,vert_bu_desc
# MAGIC 	,vertical_du
# MAGIC 	,role
# MAGIC 	,role_description
# MAGIC 	,doj
# MAGIC 	,dob
# MAGIC 	,bplan
# MAGIC 	,empband
# MAGIC 	,dis
# MAGIC 	,disp
# MAGIC 	,proj_practice_code
# MAGIC 	,practice_desc
# MAGIC 	,prev_employee_code
# MAGIC 	,billstat1
# MAGIC 	,billstat2
# MAGIC 	,billstat3
# MAGIC 	,billstat4
# MAGIC 	,mnth1
# MAGIC 	,mnth2
# MAGIC 	,mnth3
# MAGIC 	,mnth4
# MAGIC 	,supervisor_empcode
# MAGIC 	,supervisor_name
# MAGIC 	,emp_practice_code
# MAGIC 	,emp_practice_desc
# MAGIC 	,previous_experience 
# MAGIC 	,ntl_experience
# MAGIC 	,total_experience
# MAGIC 	,employee_type
# MAGIC 	,col_display
# MAGIC 	,val_display
# MAGIC 	,seq_order
# MAGIC 	,vertical
# MAGIC 	,wbs_type
# MAGIC 	,wbs_type_desc
# MAGIC 	,bpc_practice
# MAGIC 	,bpc_practice_desc
# MAGIC 	,designation
# MAGIC 	,sales_classifier
# MAGIC 	,ktext
# MAGIC 	,emp_group_practice
# MAGIC 	,ipms_wbs_code
# MAGIC 	,ipms_wbs_name
# MAGIC 	,ipms_wbs_type
# MAGIC 	,ipms_cost_centre
# MAGIC 	,ipms_cost_centre_nm
# MAGIC 	,ipms_practice
# MAGIC 	,ipms_vertical_vbu
# MAGIC 	,ipms_vertical_vdu
# MAGIC 	,ipms_cost_grp_desc
# MAGIC 	,ipms_customer_code
# MAGIC 	,ipms_customer_name
# MAGIC 	,ipms_customer_group
# MAGIC 	,ipms_group_practice_desc
# MAGIC 	,ipms_practice_code
# MAGIC 	,ipms_costgrp
# MAGIC 	,country
# MAGIC 	,ipms_allocation_from_date
# MAGIC 	,ipms_allocation_to_date
# MAGIC 	,forced_allocation
# MAGIC 	,trainee_category
# MAGIC 	,email
# MAGIC 	,prev_doj
# MAGIC 	,monthdesc1
# MAGIC 	,monthdesc2
# MAGIC 	,monthdesc3
# MAGIC 	,monthdesc4
# MAGIC 	,skillgrouppractice
# MAGIC 	,skillpractice_domain
# MAGIC 	,areaofwork
# MAGIC 	,technologygroup
# MAGIC 	,skills
# MAGIC 	--,geo
# MAGIC 	--,nationality
# MAGIC 	--,country_of_work
# MAGIC 	--,city_of_work
# MAGIC 	,emphorizontal
# MAGIC 	,horizontal
# MAGIC 	--,nation
# MAGIC 	--,project_horizontal
# MAGIC 	,source_name
# MAGIC 	,report_flag
# MAGIC 	,load_month
# MAGIC 	,load_year 
# MAGIC             from #temp_employee_master   
# MAGIC END;


# METADATA ********************

# META {
# META   "language": "sparksql",
# META   "language_group": "synapse_pyspark"
# META }
