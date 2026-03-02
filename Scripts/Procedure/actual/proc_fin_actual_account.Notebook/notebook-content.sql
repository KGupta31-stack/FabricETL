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

exec dbo.proc_actual_dim_account 

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


/*
Proc_name : dbo.proc_actual_dim_account 
author  : Dharmendra/Kulbhushan
Created On : 15/12/2025

Update log
sr	updated_on	    Updated_by	Ticket#		Desc	
1    15/12/2025     DK/KB       ititial     creating sp based on current logic.
2	07/01/2026		DK/KB		20260107	renaming proc
exec dbo.proc_actual_dim_account 

drop proc dbo.proc_fin_actual_account
*/


--CREATE OR ALTER             procedure dbo.proc_fin_actual_account
CREATE OR ALTER             procedure dbo.proc_actual_dim_account --20260107
as
begin
select * into #t_stg_fin_acc from lh_silver.dbo.t_stg_financial
select  acct_no
,acct_name
into #stg_financial
from (SELECT CASE WHEN trim(ACCOUNT)='' THEN 'NA' WHEN trim(ACCOUNT) is NULL THEN 'NA' else trim(ACCOUNT) end as acct_no,
       trim(ACCT_NM) as acct_name,
ROW_NUMBER() OVER(PARTITION BY trim(ACCOUNT) ORDER BY TIME desc) as rn from #t_stg_fin_acc ) A where rn=1 
	 and (acct_no != 'NA' or acct_no != 'NA1') 


merge into gold.t_dim_account tgt
using( select * from #stg_financial
)src on src.acct_no = tgt.acct_no

 when matched 
	and  isnull(tgt.acct_name,'') != isnull(src.acct_name,'')
	then update set
		 tgt.acct_no = src.acct_no
		 ,tgt.acct_name = src.acct_name
		,tgt.update_timestamp=cast(getdate() as datetime2(6))
		,tgt.source_name='IEFD'
		--,tgt.modified_user_id='IEFD'
when not matched
then insert(acct_no,acct_name,source_name,load_timestamp,update_timestamp,delete_flag)
values(acct_no
	,acct_name
	,'IEFD'---source_name
	,cast(getdate() as datetime2(6))--load_timestamp
	,cast(getdate() as datetime2(6))--update_timestamp
	,'N'--delete_flag
);
end

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
