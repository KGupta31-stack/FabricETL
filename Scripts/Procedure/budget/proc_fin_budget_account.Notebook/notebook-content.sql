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

exec dbo.proc_fin_budget_account

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


/*
Proc_name : proc_fin_budget_account
author  : Dharmendra/Kulbhushan
Created On : 17/12/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    17/12/2025     DK/KB       initial     creating sp based on current logic.




exec dbo.proc_fin_budget_account
*/


CREATE OR ALTER       procedure dbo.proc_fin_budget_account
as
begin

select * into #t_stg_budget_fin_a from lh_silver.dbo.t_stg_budget_financial

select  acct_no
,acct_name
into #stg_financial
from (SELECT CASE WHEN trim(account)='' THEN 'NA' WHEN trim(account) is NULL THEN 'NA' else trim(account) end as acct_no,
       trim(acct_nm) as acct_name,
ROW_NUMBER() OVER(PARTITION BY trim(account) ORDER BY time desc) as rn from #t_stg_budget_fin_a ) A where rn=1 
	 and (upper(acct_no) != 'NA' or upper(acct_no) != 'NA1') 


merge into gold.t_dim_account tgt
using( select * from #stg_financial
)src on src.acct_no = tgt.acct_no

/* when matched 
	and  isnull(tgt.acct_name,'') != isnull(src.acct_name,'')
	then update set
		 tgt.acct_no = src.acct_no
		 ,tgt.acct_name = src.acct_name
		,tgt.update_timestamp=cast(getdate() as datetime2(6))
		,tgt.source_name='IEFD'
		--,tgt.modified_user_id='IEFD'*/
when not matched
then insert(acct_no,acct_name,source_name,load_timestamp)
values(acct_no
	,acct_name
	,'IEFB'---source_name
	,cast(getdate() as datetime2(6))--load_timestamp
	--,cast(getdate() as datetime2(6))--update_timestamp
	--,'N'--delete_flag
);
end

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
