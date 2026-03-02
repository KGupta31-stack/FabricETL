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

# MAGIC %%pyspark
# MAGIC 
# MAGIC 
# MAGIC spark.sql("""
# MAGIC CREATE TABLE if not EXISTS t_stg_budget_financial
# MAGIC (
# MAGIC 	time varchar(100),
# MAGIC 	srno int,
# MAGIC 	account varchar(250),
# MAGIC 	acct_nm varchar(250),
# MAGIC 	category varchar(250),
# MAGIC 	costcenter varchar(250),
# MAGIC 	cost_nm varchar(250),
# MAGIC 	customer varchar(250),
# MAGIC 	customer_nm varchar(250),
# MAGIC 	entity varchar(250),
# MAGIC 	location varchar(250),
# MAGIC 	practice varchar(250),
# MAGIC 	rptcurrency varchar(250),
# MAGIC 	wbs varchar(250),
# MAGIC 	wbs_name varchar(250),
# MAGIC 	project varchar(250),
# MAGIC 	wbs_type varchar(250),
# MAGIC 	vertical varchar(250),
# MAGIC 	keyfig numeric(20, 7),
# MAGIC 	acct_grp1 varchar(250),
# MAGIC 	acct_grp_nm1 varchar(250),
# MAGIC 	acct_grp2 varchar(250),
# MAGIC 	acct_grp_nm2 varchar(250),
# MAGIC 	acct_grp3 varchar(250),
# MAGIC 	acct_grp_nm3 varchar(250),
# MAGIC 	acct_grp4 varchar(250),
# MAGIC 	acct_grp_nm4 varchar(250),
# MAGIC 	acct_grp5 varchar(250),
# MAGIC 	acct_grp_nm5 varchar(250),
# MAGIC 	acct_grp6 varchar(250),
# MAGIC 	acct_grp_nm6 varchar(250),
# MAGIC 	cost_grp varchar(250),
# MAGIC 	cost_grp_nm varchar(250),
# MAGIC 	extr_date varchar(250),
# MAGIC 	proj_code varchar(250),
# MAGIC 	mnth date,
# MAGIC 	band varchar(250),
# MAGIC 	geo varchar(250),
# MAGIC 	status varchar(250),
# MAGIC 	last_updated_date varchar(250),
# MAGIC 	vertical_bu varchar(250),
# MAGIC 	vertical_du varchar(250),
# MAGIC 	cust_grp varchar(250),
# MAGIC 	cust_grp_name varchar(250),
# MAGIC 	cust_grp_found varchar(250),
# MAGIC 	prac_desc varchar(250),
# MAGIC 	group_practice varchar(250),
# MAGIC 	group_pr_desc varchar(250),
# MAGIC 	horizontal varchar(250),
# MAGIC 	practicecode varchar(10),
# MAGIC 	source_name varchar(250),
# MAGIC 	load_timestamp timestamp
# MAGIC 	) USING delta"""
# MAGIC )
# MAGIC 


# METADATA ********************

# META {
# META   "language": "sql",
# META   "language_group": "sqldatawarehouse"
# META }
