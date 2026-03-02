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

Select TOP 10 wbs.wbs_key, cc.cost_centre_key, p.practice_key, 
c.customer_key, co.company_key,
	v.vertical_key,fact.account_key, a.account_key, cur.currency_key,
	* from gold.t_fact_financial fact
	inner join gold.t_dim_wbs wbs on fact.wbs_key = wbs.Legacy_wbs_key
		inner join [gold].[t_dim_costcentre] cc on fact.cost_centre_key = cc.Legacy_cost_centre_key
		inner join [gold].[t_dim_practice] p on fact.practice_key = p.Legacy_practice_key
		inner join [gold].[t_dim_customer] c on fact.customer_key = c.Legacy_customer_key
		inner join [gold].[t_dim_company] co on fact.company_key = co.Legacy_company_key
		inner join [gold].[t_dim_vertical] v on fact.vertical_key = v.Legacy_vertical_key
		left join [gold].[t_dim_account] a on fact.account_key = a.Legacy_account_key
		left join [gold].[t_dim_currency] cur on fact.currency_key = cur.currency_key
		


        
	


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

	UPDATE  gold.t_fact_financial SET wbs_key = wbs.wbs_key, 
	cost_centre_key = cc.cost_centre_key,
		practice_key = p.practice_key, customer_key = c.customer_key,
		company_key = co.company_key, vertical_key = v.vertical_key, 
		
		account_key = a.account_key
		FROM gold.t_fact_financial fact 
	inner join gold.t_dim_wbs wbs on fact.wbs_key = wbs.Legacy_wbs_key
		inner join [gold].[t_dim_costcentre] cc on fact.cost_centre_key = cc.Legacy_cost_centre_key
		inner join [gold].[t_dim_practice] p on fact.practice_key = p.Legacy_practice_key
		inner join [gold].[t_dim_customer] c on fact.customer_key = c.Legacy_customer_key
		inner join [gold].[t_dim_company] co on fact.company_key = co.Legacy_company_key
		inner join [gold].[t_dim_vertical] v on fact.vertical_key = v.Legacy_vertical_key
		inner join [gold].[t_dim_account] a on fact.account_key = a.Legacy_account_key
		
		



-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
