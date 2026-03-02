# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "67d4b3b4-6603-474e-ba6e-1eacc89f3f9b",
# META       "default_lakehouse_name": "LH_Silver",
# META       "default_lakehouse_workspace_id": "453352c4-de06-4d2b-bc72-1cc77ffdb87c",
# META       "known_lakehouses": [
# META         {
# META           "id": "67d4b3b4-6603-474e-ba6e-1eacc89f3f9b"
# META         }
# META       ]
# META     },
# META     "warehouse": {
# META       "known_warehouses": []
# META     }
# META   }
# META }

# CELL ********************

# MAGIC %%sql
# MAGIC 
# MAGIC CREATE TABLE LH_Silver.dbo.t_stg_eva (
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
