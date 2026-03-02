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


/****** Object:  Table [target].[t_ref_code]    Script Date: 12/17/2025 12:57:58 AM ******/


CREATE TABLE [gold].[t_ref_code](
	[code_type] [varchar](250) NULL,
	[code] [varchar](250) NULL,
	[code_data_element] [varchar](250) NULL,
	[code_description] [varchar](250) NULL,
	[load_timestamp] datetime2(6) NULL,
	[update_timestamp] datetime2(6) NULL,
	[modified_user_id] [varchar](25) NULL
) 





-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
