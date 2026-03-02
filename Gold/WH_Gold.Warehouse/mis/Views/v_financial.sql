-- Auto Generated (Do not modify) 9A90D70CB25B040EAD14B6165C1FC833B7F2E02673392879E0F11A8AD0C018A5

/****** Object:  View [mis].[v_financial]    Script Date: 1/5/2026 3:08:53 PM ******/


CREATE           VIEW [mis].[v_financial]
 AS SELECT p.src_time AS "MONTH",
    case  when p.quarter is null then fact.QuarterBE else p.quarter end AS "QUARTER",
    cc.vertical_bu AS "VERTICAL BU",
    prc.practice AS "PRACTICE",
    prc.group_practice AS "Grp_PRACTICE",
    prc.group_practice_desc AS "Group Practice Description",
    wbs.wbs AS "PROJECT CODE",
    wbs.wbs_name AS "Project Name",
    wbs.parent_wbs AS "WBS Name",
    wbs.wbs_projtype_ps AS "PROJECT TYPE",
    fact.location AS "LOCATION",
    fact.fin_catg_code AS "Category",
    cu.customer_group AS "CUSTOMER GROUP NAME",
    fact.key_fig AS "KEY FIG",
    fact.acct_cat AS "Account Category",
    fact.acct_cat_nm AS "Account Category Name",
    fact.acct_sub_cat1 AS "Account Sub Category1",
    fact.acct_sub_cat_nm1 AS "Account Sub Category Name1",
    fact.acct_sub_cat2 AS "Account Sub Category2",
    fact.acct_sub_cat_nm2 AS "Account Sub Category Name2",
    fact.acct_sub_cat3 AS "Account Sub Category3",
    fact.acct_sub_cat_nm3 AS "Account Sub Category Name3",
    fact.acct_sub_cat4 AS "Account Sub Category4",
    fact.acct_sub_cat_nm4 AS "Account Sub Category Name4",
    fact.acct_sub_cat5 AS "Account Sub Category5",
    fact.acct_sub_cat_nm5 AS "Account Sub Category Name5",
    fact.band AS "BAND",
    fact.geo AS "GEO",
    cr.currency_code AS "Currency",
    prc.hbu AS "Horizontal",
    cc.vertical_du AS "Vertical_DU",
    cc.cost_grp AS "Cost Group",
    cc.cost_grp_desc AS "Cost Group Description",
        CASE
            WHEN upper(cc.vertical_bu) = 'ANZ' THEN 'ANZ'
            WHEN upper(cc.vertical_bu) = 'ASEAN' THEN 'ASEAN'
            WHEN upper(cc.vertical_bu) = 'BFS NA & EU' AND upper(cc.vertical_du)  in ('EUROPE BFS','EUROPE CONTINENTAL','HSBC','UK&I', 'SANTANDER') THEN 'BFS EU'
			WHEN upper(cc.vertical_bu) = 'BFS NA & EU' AND upper(cc.vertical_du) in ('COFORGE SOLUTIONS', 'USA BFS','USA BFS WEST',
			'USA EAST','USA WEST') THEN 'BFS NA'
			WHEN upper(cc.vertical_bu) = 'BFS NA & EU' AND upper(cc.vertical_du) in ('SEI & LPL', 'SEI') THEN 'SEI & LPL'
			WHEN upper(cc.vertical_bu) = 'EUROPE GEO' THEN 'EUROPE GEO'
		WHEN upper(cc.vertical_bu) = 'INDIA' THEN 'INDIA'
		WHEN upper(cc.vertical_bu) = 'BFS OTHERS' AND upper(cc.vertical_du) in ('INDIA BFS', 'BFS CAPTIVES') THEN 'INDIA'
		WHEN upper(cc.vertical_bu) = 'INSURANCE EU' THEN 'INSURANCE EU'
            WHEN upper(cc.vertical_bu) = 'INSURANCE NA' THEN 'INSURANCE NA'
			WHEN upper(cc.vertical_bu) = 'MIDDLE EAST'  THEN 'MIDDLE EAST'
			WHEN upper(cc.vertical_bu) = 'BFS OTHERS' AND upper(cc.vertical_du) in ('ME BFS') THEN 'MIDDLE EAST'
            WHEN upper(cc.vertical_bu) = 'NEW YORK BUSINESS' THEN 'US GEO'
			WHEN upper(cc.vertical_bu) = 'TRAVEL EU' THEN 'TRAVEL EU'
--            WHEN upper(cc.vertical_bu) = 'TRAVEL NA' THEN 'TRAVEL NA'
			WHEN upper(cc.vertical_bu) = 'TRAVEL NA'and upper(cu.customer_group)  in ('SABRE GROUP') THEN 'SABRE'
			WHEN upper(cc.vertical_bu) = 'TRAVEL NA'and upper(cc.vertical_du)  = 'SABRE' THEN 'SABRE'
            WHEN upper(cc.vertical_bu) = 'US GEO' and  upper(cc.vertical_du) not  in ('HCLS') THEN 'US GEO'
			WHEN upper(cc.vertical_bu) = 'US GEO' and upper(cc.vertical_du) in ('HCLS') THEN 'HCLS'
            ELSE upper(cc.vertical_bu)
        END AS "IBU_DC",
    cu.cust_name,
	ac.acct_no,
	ac.acct_name,
	cu.customer, 
	fact.load_timestamp,
	wbs.parent_wbs_code as "WBSCode",
	case when fact.source_name ='BE' then 'Y' else d.isinclude end as isInclude ,
	
	
	p.period_key,
	fact.source_name,
	case when d.DeliveryL1 is null then fact.DeliveryL1 else d.DeliveryL1 end as DeliveryL1,
	case when d.DeliveryL2 is null then fact.DeliveryL2 else d.DeliveryL2 end as DeliveryL2,

	fact.SubIBUBE,
	fact.CustomerGroupBE,
    prc.practice_desc
   FROM gold.t_fact_financial fact
     left JOIN gold.t_dim_period p ON fact.period_key = p.period_key
    left  JOIN gold.t_dim_costcentre cc ON fact.cost_centre_key = cc.cost_centre_key
   left   JOIN gold.t_dim_practice prc ON fact.practice_key = prc.practice_key
   left   JOIN gold.t_dim_wbs wbs ON fact.wbs_key = wbs.wbs_key
   left   JOIN gold.t_dim_customer cu ON fact.customer_key = cu.customer_key
   left   JOIN gold.t_dim_currency cr ON fact.currency_key = cr.currency_key
	left join gold.t_dim_account ac ON fact.account_key = ac.account_key
	left join [gold].[t_Delivery_Hierarchy] d on cc.vertical_bu= d.ibu 
and cc.vertical_du= case when d.subibu='%' then cc.vertical_du else d.subibu end 
and cu.customer_group= case when d.customergroup='%' then cu.customer_group else d.customergroup end
  WHERE fact.currency_key = '149' AND fact.report_flag = 'Y'