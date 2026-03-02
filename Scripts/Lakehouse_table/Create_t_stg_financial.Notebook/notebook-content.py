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
# META     }
# META   }
# META }

# MARKDOWN ********************

# ## t_stg_financial script

# CELL ********************

from pyspark.sql.types import StructType, StringType, StructField,IntegerType,TimestampType, DecimalType, DateType

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": false,
# META   "editable": true
# META }

# CELL ********************

stg_financial_schema = StructType ([	
    StructField("time" ,StringType(), True),
	StructField("srno" , IntegerType(), True),
	StructField("account" ,StringType(), True),
	StructField("acct_nm" ,StringType(), True),
	StructField("category" ,StringType(), True),
	StructField("costcenter" ,StringType(), True),
	StructField("cost_nm" ,StringType(), True),
	StructField("customer" ,StringType(), True),
	StructField("customer_nm" ,StringType(), True),
	StructField("entity" ,StringType(), True),
	StructField("location" ,StringType(), True),
	StructField("practice" ,StringType(), True),
	StructField("rptcurrency" ,StringType(), True),
	StructField("wbs" ,StringType(), True),
	StructField("wbs_name" ,StringType(), True),
	StructField("project" ,StringType(), True),
	StructField("wbs_type" ,StringType(), True),
	StructField("vertical" ,StringType(), True),
	StructField("keyfig", DecimalType(10,7), True),
	StructField("acct_grp1" ,StringType(), True),
	StructField("acct_grp_nm1" ,StringType(), True),
	StructField("acct_grp2" ,StringType(), True),
	StructField("acct_grp_nm2" ,StringType(), True),
	StructField("acct_grp3" ,StringType(), True),
	StructField("acct_grp_nm3" ,StringType(), True),
	StructField("acct_grp4" ,StringType(), True),
	StructField("acct_grp_nm4" ,StringType(), True),
	StructField("acct_grp5" ,StringType(), True),
	StructField("acct_grp_nm5" ,StringType(), True),
	StructField("acct_grp6" ,StringType(), True),
	StructField("acct_grp_nm6" ,StringType(), True),
	StructField("cost_grp" ,StringType(), True),
	StructField("cost_grp_nm" ,StringType(), True),
	StructField("extr_date" ,StringType(), True),
	StructField("proj_code" ,StringType(), True),
	StructField("mnth", DateType(), True),
	StructField("band" ,StringType(), True),
	StructField("geo" ,StringType(), True),
	StructField("status" ,StringType(), True),
	StructField("last_updated_date" ,StringType(), True),
	StructField("vertical_bu" ,StringType(), True),
	StructField("vertical_du" ,StringType(), True),
	StructField("cust_grp" ,StringType(), True),
	StructField("cust_grp_name" ,StringType(), True),
	StructField("cust_grp_found" ,StringType(), True),
	StructField("prac_desc" ,StringType(), True),
	StructField("group_practice" ,StringType(), True),
	StructField("group_pr_desc" ,StringType(), True),
	StructField("horizontal" ,StringType(), True),
	StructField("practicecode" ,StringType(), True),
	StructField("source_name" ,StringType(), True),
	StructField("load_timestamp", TimestampType(), True)
])


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": false,
# META   "editable": true
# META }

# CELL ********************

stg_financial_schema_df= spark.createDataFrame([],stg_financial_schema)
table_path = "Tables/t_stg_financial"


stg_financial_schema_df.write.format("delta").mode("overwrite").save(table_path)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": false,
# META   "editable": true
# META }

# CELL ********************

#/*==========================================================================================================================================================
#Table_Name : t_stg_financial
#author  : Dharmendra/Kulbhushan
#created on : 11/12/2025

#update log
#sr	updated_on	    updated_by	ticket#		desc	
#1    20251211     DK/KB       ititial     creating sp based on current logic.



#select * from t_stg_rr

#=======================================================================================================================================================================*/

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": true,
# META   "editable": false
# META }

# CELL ********************

spark.sql("drop table t_stg_financial") 

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": true,
# META   "editable": false
# META }

# CELL ********************

# MAGIC %%pyspark
# MAGIC 
# MAGIC 
# MAGIC spark.sql("""
# MAGIC CREATE TABLE if not EXISTS t_stg_financial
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
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": false,
# META   "editable": false
# META }

# CELL ********************

# MAGIC %%pyspark
# MAGIC spark.sql("drop table t_stg_financial")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": true,
# META   "editable": false
# META }
