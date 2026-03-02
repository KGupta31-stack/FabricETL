-- Auto Generated (Do not modify) 1031145433B692390B8DFEFFE63E65A237C1CE6145C7B048AB9441230582EBBC
/****** Object:  View [mis].[v_di_eva]    Script Date: 1/5/2026 3:10:13 PM ******/


CREATE       view [mis].[v_di_eva]
as
SELECT [month] as "Month"
      ,[empcode] as "Emp Code"
      ,[rectype] as "Rec Type"
      ,[empname] as "Emp Name"
      ,[pa] as "PA Code"
      ,[psa] as "PSA"
      ,[ou] as "OU"
      ,[co_code] as "Company Code"
      ,[emp_grp] as "Emp Group"
      ,[emp_sub_grp] as "Sub Emp Group"
      ,[dis] as "DIS"
      ,[cost_centre] as "Cost Centre"
      ,[gender] as "Gender"
      ,[geo] as "Geo"
      ,[entity] as "Business Area"
      ,[bplan] as "Benefit Plan"
      ,[pa_desc] as "PA Description"
      ,[company_desc] as "Company Description"
      ,[supervisor_empcode] as "Sup Code"
      ,[role_code] as "Role Code"
      ,[prev_employee_code] as "Prev Employee Code"
      ,[pa_psa] as "PA PSA"
      ,e.practice_code as "Emp Prac Code"
      ,[sales_classifier] as "Sales Classifier"
      ,[ou_desc] as "OU Desc"
      ,[ou_short_desc] as "OU Short Desc"
      ,[emp_role_desc] as "Emp Role Desc"
      ,[band] as "Emp Band"
      ,[baseempno] as "Base Emp Code"
      ,[wbs_code] as "Proj Code"
      ,[project_practice] as "Proj Practice"
      ,[project_practice_code] as "Proj Prac Code"
      ,[country] as "Country"
      ,[country_code] as "Country Code"
      ,[nationality] as "Nationality"
      ,e.parent_wbs_code as "Parent Proj Code"
      ,[customer] as "Customer Code"
      ,[customer_name] as "Customer Name"
      ,e.ibu as "IBU"
      ,e.subibu as "Sub IBU"
      ,[cost_grp] as "Cost Group"
      ,[emp_practice_dec] as "Emp Prac Desc"
      ,[emp_group_practice] as "Emp Group Prac"
      ,[proj_group_practice] as "Proj Group Practice"
      ,[emp_group_practice_desc] as "Emp Group pr Desc"
      ,[wbs_group_practice_desc] as "Proj Group pr Desc"
      ,[customer_group] as "Customer Group"
      ,[customer_group_found] as "Customer Group Found"
      ,[previous_experience] as "Previous Experience"
      ,[ntl_experience] as "NTL Experience"
      ,e.load_timestamp as "Load Timestamp"
	  ,[location] as "Location",
	  d.isinclude AS isInclude,
	  d.DeliveryL1 as IBU_DC_L1,
	  d.DeliveryL2 as IBU_DC_L2,
	  wbs.wbs_projtype_ps,
	  wbs_name,
	  e.trainee_category,
	  e.DOJ,
	  CASE 
        WHEN 
             CAST(CAST(DOJ AS CHAR(8)) AS DATE)
                BETWEEN DATEADD(YEAR, -2, DATEADD(DAY, -1, DATEADD(MONTH, DATEDIFF(MONTH, 0, GETDATE()), 0)))  -- 2 years before last day of previous month
                AND DATEADD(DAY, -1, DATEADD(MONTH, DATEDIFF(MONTH, 0, GETDATE()), 0))  -- Last day of previous month
           AND 
           (
              trainee_category LIKE 'SERVICE MGMT-%'
              OR trainee_category LIKE 'D&A Bootcamp-%'
              OR trainee_category LIKE 'BOOTCAMPER-%'
           ) 
           AND 
           CAST(SUBSTRING(trainee_category, CHARINDEX('-', trainee_category) + 1, 4) AS INT) >= YEAR(GETDATE()) - 2
        THEN 'Y'
        ELSE 'N'
    END AS GET_Flag,
	  p.hbu
  FROM [gold].[t_di_eva] e
  left join gold.t_dim_wbs wbs on e.wbs_code= wbs.wbs
  left join gold.t_dim_practice p on TRIM(leading '0' from e.practice_code) =p.practice_code
  left join [gold].[t_Delivery_Hierarchy] d 
 on e.ibu = d.ibu 
and e.subibu= case when d.subibu='%' then e.subibu else d.subibu end 
and e.customer_group= case when d.customergroup='%' then e.customer_group else d.customergroup end
  Where report_flag = 'Y' --and e.source_name = 'DEEVA'