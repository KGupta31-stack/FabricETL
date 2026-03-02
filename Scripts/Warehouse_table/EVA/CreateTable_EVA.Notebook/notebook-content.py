# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "warehouse": {
# META       "default_warehouse": "d14640c1-9512-9a2b-4c9e-a216cfbb0ad4",
# META       "known_warehouses": [
# META         {
# META           "id": "d14640c1-9512-9a2b-4c9e-a216cfbb0ad4",
# META           "type": "Datawarehouse"
# META         },
# META         {
# META           "id": "bec14d35-2d5c-4d3d-af66-11429ffb893a",
# META           "type": "Lakewarehouse"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

# MAGIC %%sql
# MAGIC CREATE TABLE WS_Dev.LH_Silver.t_stg_eva (
# MAGIC     month                   DATE,
# MAGIC     empcode                 STRING,
# MAGIC     rectype                 STRING,
# MAGIC     empname                 STRING,
# MAGIC     pa                      STRING,
# MAGIC     psa                     STRING,
# MAGIC     ou                      STRING,
# MAGIC     co_code                 STRING,
# MAGIC     emp_grp                 STRING,
# MAGIC     emp_sub_grp             STRING,
# MAGIC     dis                     STRING,
# MAGIC     cost_centre             STRING,
# MAGIC     gender                  STRING,
# MAGIC     geo                     STRING,
# MAGIC     entity                  STRING,
# MAGIC     bplan                   STRING,
# MAGIC     pa_desc                 STRING,
# MAGIC     company_desc            STRING,
# MAGIC     supervisor_empcode      STRING,
# MAGIC     role_code               STRING,
# MAGIC     prev_employee_code      STRING,
# MAGIC     pa_psa                  STRING,
# MAGIC     practice_code           STRING,
# MAGIC     sales_classifier        STRING,
# MAGIC     ou_desc                 STRING,
# MAGIC     ou_short_desc           STRING,
# MAGIC     emp_role_desc           STRING,
# MAGIC     band                    STRING,
# MAGIC     baseempno               STRING,
# MAGIC     wbs_code                STRING,
# MAGIC     project_practice        STRING,
# MAGIC     project_practice_code   STRING,
# MAGIC     country                 STRING,
# MAGIC     country_code            STRING,
# MAGIC     nationality             STRING,
# MAGIC     parent_wbs_code         STRING,
# MAGIC     customer                STRING,
# MAGIC     customer_name           STRING,
# MAGIC     ibu                     STRING,
# MAGIC     subibu                  STRING,
# MAGIC     cost_grp                STRING,
# MAGIC     emp_practice_dec        STRING,
# MAGIC     emp_group_practice      STRING,
# MAGIC     proj_group_practice     STRING,
# MAGIC     emp_group_practice_desc STRING,
# MAGIC     wbs_group_practice_desc STRING,
# MAGIC     customer_group          STRING,
# MAGIC     customer_group_found    STRING,
# MAGIC     previous_experience     DECIMAL(10, 2),
# MAGIC     ntl_experience          DECIMAL(10, 2),
# MAGIC     source_name             STRING,
# MAGIC     report_flag             STRING,
# MAGIC     load_timestamp          TIMESTAMP,
# MAGIC     location                STRING,
# MAGIC     trainee_category        STRING,
# MAGIC     DOJ                     STRING   -- keep as STRING if input is text; cast to DATE later if needed
# MAGIC )


# METADATA ********************

# META {
# META   "language": "sparksql",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************


CREATE TABLE [WH_Gold].[gold].[t_di_eva]
(	[de_eva_key] [BIGINT] IDENTITY NOT NULL,
	[month] [date] NULL,
	[empcode] [varchar](50) NULL,
	[rectype] [varchar](50) NULL,
	[empname] [varchar](100) NULL,
	[pa] [varchar](40) NULL,
	[psa] [varchar](40) NULL,
	[ou] [varchar](50) NULL,
	[co_code] [varchar](40) NULL,
	[emp_grp] [varchar](10) NULL,
	[emp_sub_grp] [varchar](20) NULL,
	[dis] [varchar](20) NULL,
	[cost_centre] [varchar](10) NULL,
	[gender] [varchar](60) NULL,
	[geo] [varchar](15) NULL,
	[entity] [varchar](20) NULL,
	[bplan] [varchar](20) NULL,
	[pa_desc] [varchar](40) NULL,
	[company_desc] [varchar](35) NULL,
	[supervisor_empcode] [varchar](50) NULL,
	[role_code] [varchar](50) NULL,
	[prev_employee_code] [varchar](50) NULL,
	[pa_psa] [varchar](25) NULL,
	[practice_code] [varchar](50) NULL,
	[sales_classifier] [varchar](40) NULL,
	[ou_desc] [varchar](50) NULL,
	[ou_short_desc] [varchar](120) NULL,
	[emp_role_desc] [varchar](60) NULL,
	[band] [varchar](20) NULL,
	[baseempno] [varchar](50) NULL,
	[wbs_code] [varchar](50) NULL,
	[project_practice] [varchar](100) NULL,
	[project_practice_code] [varchar](60) NULL,
	[country] [varchar](15) NULL,
	[country_code] [varchar](100) NULL,
	[nationality] [varchar](100) NULL,
	[parent_wbs_code] [varchar](50) NULL,
	[customer] [varchar](100) NULL,
	[customer_name] [varchar](35) NULL,
	[ibu] [varchar](40) NULL,
	[subibu] [varchar](40) NULL,
	[cost_grp] [varchar](32) NULL,
	[emp_practice_dec] [varchar](100) NULL,
	[emp_group_practice] [varchar](100) NULL,
	[proj_group_practice] [varchar](100) NULL,
	[emp_group_practice_desc] [varchar](100) NULL,
	[wbs_group_practice_desc] [varchar](100) NULL,
	[customer_group] [varchar](40) NULL,
	[customer_group_found] [varchar](10) NULL,
	[previous_experience] [numeric](10, 2) NULL,
	[ntl_experience] [numeric](10, 2) NULL,
	[source_name] [varchar](10) NULL,
	[report_flag] [varchar](10) NULL,
	[load_timestamp] datetime2(6) NULL,
	[location] [varchar](8) NULL,
	[trainee_category] [varchar](50) NULL,
	[DOJ] [varchar](50) NULL
) 

# METADATA ********************

# META {
# META   "language": "sql",
# META   "language_group": "sqldatawarehouse"
# META }
