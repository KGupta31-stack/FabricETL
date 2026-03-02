-- Auto Generated (Do not modify) 2263358BDD135705CD99FF89C169A441C3C53A5CA60A2BBA77B795EC94685024
CREATE   view [mis].[v_DI_RAW_Tracker_BaseData]
as 
SELECT  
      [parentwbs]
      ,[projectname]
      ,base.customergroup
      ,[a_c_category_key_non_key]
      ,[wbstype]
      ,[parentheadcount]
      ,[clubbedheadcount]
      ,base.ibu
      ,[ibu_1]
      ,base.subibu
      ,[project_sub_project]
      ,[subproject_linkedto]
      ,[ibu_dh]
      ,[account_dh]
      ,[delivery_manager]
      ,[dh_email]
      ,[hbu_head_name]
      ,[is_cdoscope]
      ,[raw_status]
      ,[sow]
      ,[scope]
      ,[schedule]
      ,[financials]
      ,[quality]
      ,[staffing]
      ,[renewal_churn]
      ,[customer_pulse]
      ,[ytd_revenue]
      ,[ytd_gm]
      ,[fy25_ytd_gm]
      ,[gm_category]
      ,[ly_ytd_revenue]
      ,[ly_ytd_gm]
      ,[ly_fy25_ytd_gm]
      ,[artificial_intelligence]
      ,[bpo_group]
      ,[cims]
      ,[data_ai] as 'data&ai'
      ,[dpa]
      ,[engineering]
      ,[enterprise_application_service]
      ,[experience_group]
      ,[intelligent_automation_group]
      ,[others]
      ,[product_group]
      ,[qe]
      ,[sales_force_group]
      ,[si_pi] as 'si&pi'
      ,[digital]
      ,[das]
	  ,[consulting]
      ,[last_refreshed_on]
      ,[keyreasons]
      ,[gogreenreasons]
	  ,[sub_ibu_dh] 
		,[ibuh_email] 
		,[s_ibuh_email]
		,[account_dh_email]
		,[projectcontext]
		,[client_partner]
		,[client_partner_email]  ,
		d.isinclude
		,d.DeliveryL1
		,d.DeliveryL2
  FROM [gold].[t_raw_tracker_basedata] base
  left join [gold].[t_Delivery_Hierarchy] d on base.ibu= d.ibu 
and base.subibu= case when d.subibu='%' then base.subibu else d.subibu end 
and base.customergroup= case when d.customergroup='%' then base.customergroup else d.customergroup end