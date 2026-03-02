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

# CELL ********************


from pyspark.sql import SparkSession
from pyspark.sql.types import (
    StructType, StructField,
    StringType, IntegerType, DoubleType, DateType, TimestampType
)

spark = SparkSession.builder.getOrCreate()

# 1) Define the schema you want for the table
schema = StructType([
    StructField("MANDT", StringType(), True),
    StructField("TIME", StringType(), True),
    StructField("PERNR", StringType(), True),
    StructField("WBS_C", StringType(), True),
    StructField("SRNO", StringType(), True),
    StructField("BUKRS", StringType(), True),
    StructField("PERCENTAGE", StringType(), True),
    StructField("WAERS", StringType(), True),
    StructField("CALC_CTOC", StringType(), True),
    StructField("ZPROJTYPE", StringType(), True),
    StructField("ZPRPS_PROJTYPE", StringType(), True),
    StructField("REM", StringType(), True),
    StructField("REM2", StringType(), True),
    StructField("BILL_NOT_FOUND", StringType(), True),
    StructField("CTOC_CURR_UBILLAMT", StringType(), True),
    StructField("UGM_PERCENT", StringType(), True),
    StructField("LVL", StringType(), True),
    StructField("NAME", StringType(), True),
    StructField("WBS_NM", StringType(), True),
    StructField("KUNNR", StringType(), True),
    StructField("CUST_NAME", StringType(), True),
    StructField("BPC_PRACTICE", StringType(), True),
    StructField("BRSCH", StringType(), True),
    StructField("BRTXT", StringType(), True),
    StructField("PRCTR", StringType(), True),
    StructField("COSTGRP", StringType(), True),
    StructField("COSTGRP_DESC", StringType(), True),
    StructField("AEDTM", StringType(), True),
    StructField("UNAME", StringType(), True),
    StructField("LEAV_DYS", StringType(), True),
    StructField("LEAV_HRS", StringType(), True),
    StructField("LEAV_FTE", StringType(), True),
    StructField("MTH_BILD_DAYS", StringType(), True),
    StructField("MTH_BILD_FTE", StringType(), True),
    StructField("MTH_BILD_OVRTM_DAYS", StringType(), True),
    StructField("MTH_BILD_OVRTM_FTE", StringType(), True),
    StructField("MTH_BILD_TOT_DAYS", StringType(), True),
    StructField("MTH_BILD_TOT_FTE", StringType(), True),
    StructField("MTH_BILD_TOT_HRS", StringType(), True),
    StructField("WORKDAYS", StringType(), True),
    StructField("FTE_DYS", StringType(), True),
    StructField("FTE_HRS", StringType(), True),
    StructField("AVAIL_FTE", StringType(), True),
    StructField("AVAIL_DYS", StringType(), True),
    StructField("AVAIL_HRS", StringType(), True),
    StructField("DIS", StringType(), True),
    StructField("PERSG", StringType(), True),
    StructField("NTL_EXP", StringType(), True),
    StructField("PREV_EXP", StringType(), True),
    StructField("TOT_EXP", StringType(), True),
    StructField("DOJ", StringType(), True),
    StructField("OLD_PERSNO", StringType(), True),
    StructField("PTEXT", StringType(), True),
    StructField("PSTRT", StringType(), True),
    StructField("PENDE", StringType(), True),
    StructField("STAFFING_FR", StringType(), True),
    StructField("STAFFING_TO", StringType(), True),
    StructField("BILL_RATE", StringType(), True),
    StructField("BILL_CURR", StringType(), True),
    StructField("LVDATE", StringType(), True),
    StructField("VERT_BU", StringType(), True),
    StructField("VERT_DU", StringType(), True),
    StructField("SUPV_CD", StringType(), True),
    StructField("SUPV_NM", StringType(), True),
    StructField("CUSTOMER_GRP", StringType(), True),
    StructField("CUSTOMER_GRP_FND", StringType(), True),
    StructField("RATEPERHOUR", StringType(), True),
    StructField("PROV_BILL_STAT_DES", StringType(), True),
    StructField("PROV_BILL_MTHYR", StringType(), True),
    StructField("BILLING_STAT", StringType(), True),
    StructField("UNBILLED_REM", StringType(), True),
    StructField("GROUP_PRACTICE", StringType(), True),
    StructField("GROUP_PR_DESC", StringType(), True),
    StructField("BILLADVNUM1", StringType(), True),
    StructField("BILLADVNUM2", StringType(), True),
    StructField("BILLADVNUM3", StringType(), True),
    StructField("EMP_PRACTICE", StringType(), True),
    StructField("EMP_PRCT_DESC", StringType(), True),
    StructField("EMP_GRP_PRCT", StringType(), True),
    StructField("EMP_GRP_PR_DESC", StringType(), True),
    StructField("REM3", StringType(), True),
    StructField("MTH_UBILD_DAYS", StringType(), True),
    StructField("MTH_UBILD_FTE", StringType(), True),
    StructField("MTH_UBILD_OVRTM_DAYS", StringType(), True),
    StructField("MTH_UBILD_OVRTM_FTE", StringType(), True),
    StructField("MTH_UBILD_TOT_DAYS", StringType(), True),
    StructField("MTH_UBILD_TOT_FTE", StringType(), True),
    StructField("MTH_UBILD_TOT_HRS", StringType(), True),
    StructField("CTOC_CURR_BILLAMT", StringType(), True),
    StructField("GM_PERCENT", StringType(), True),
    StructField("NONENGGEFFORTFTM", StringType(), True),
    StructField("ASSUMED_BILLED", StringType(), True),
    StructField("WORKAHEADEFFORTFTM", StringType(), True),
    StructField("CONTRACTUAL_SHADOW", StringType(), True),
    StructField("FWS_WORKDYS", StringType(), True),
    StructField("FMTH_WORKDYS", StringType(), True),
    StructField("FUSED_WORKDYS", StringType(), True),
    StructField("BPC_PRAC_DESC", StringType(), True),
    StructField("PERSK", StringType(), True),
    StructField("TRCAT", StringType(), True),
    StructField("BASE_PERNR", StringType(), True),
    StructField("HRS_DYS_CNV_FCTR", StringType(), True),
    StructField("ON_OFF", StringType(), True),
    StructField("BUTXT", StringType(), True),
    StructField("LAND1", StringType(), True),
    StructField("U_CALC_CTOC", StringType(), True),
    StructField("U_CTOC_CURR_BILLAMT", StringType(), True),
    StructField("U_CTOC_CURR_UBILLAMT", StringType(), True),
    StructField("DOJ_OLD", StringType(), True),
    StructField("UDESC1", StringType(), True),
    StructField("FXFLG1", StringType(), True),
    StructField("UDESC2", StringType(), True),
    StructField("FXFLG2", StringType(), True),
    StructField("UDESC3", StringType(), True),
    StructField("FXFLG3", StringType(), True),
    StructField("MTH_BILD_HRS", StringType(), True),
    StructField("MTH_BILD_OVRTM_HRS", StringType(), True),
    StructField("MTH_UBILD_HRS", StringType(), True),
    StructField("MTH_UBILD_OVRTM_HRS", StringType(), True),
    StructField("TOT_B_U_FTE", StringType(), True),
    StructField("FORCEDBLD", StringType(), True),
    StructField("CTOC_CURR_U_B_AMT", StringType(), True),
    StructField("U_CTOCCUR_U_B_AMT", StringType(), True),
    StructField("EmpHorizontal", StringType(), True),
    StructField("BPC_PRACTICECODE", StringType(), True),
    StructField("UpdatedTimeStamp", TimestampType(), True),
    StructField("SourceFileName", StringType(), True)
])

# 2) Create an empty DataFrame
empty_df = spark.createDataFrame([], schema)

# 3) Save as a managed Delta table (no rows will be written)
table_name = "t_stg_cvb_AllData"

empty_df.write.format("delta") \
    .mode("overwrite") \
    .option("overwriteSchema", "true") \
    .saveAsTable(table_name)

# 4) Verify: schema and zero rows
spark.sql(f"DESCRIBE DETAIL {table_name}").show(truncate=False)
spark.sql(f"SELECT COUNT(*) AS rows FROM {table_name}").show()


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# MAGIC %%sql
# MAGIC 
# MAGIC DROP TABLE t_stg_cvb

# METADATA ********************

# META {
# META   "language": "sparksql",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************


from pyspark.sql import SparkSession
from pyspark.sql.types import (
    StructType, StructField,
    StringType, IntegerType, DoubleType, DateType, TimestampType
)

spark = SparkSession.builder.getOrCreate()

# 1) Define the schema you want for the table
schema = StructType([
    StructField("MANDT", StringType(), True),
    StructField("TIME", StringType(), True),
    StructField("PERNR", StringType(), True),
    StructField("WBS_C", StringType(), True),
    StructField("SRNO", StringType(), True),
    StructField("BUKRS", StringType(), True),
    StructField("PERCENTAGE", StringType(), True),
    StructField("WAERS", StringType(), True),
    StructField("CALC_CTOC", StringType(), True),
    StructField("ZPROJTYPE", StringType(), True),
    StructField("ZPRPS_PROJTYPE", StringType(), True),
    StructField("REM", StringType(), True),
    StructField("REM2", StringType(), True),
    StructField("BILL_NOT_FOUND", StringType(), True),
    StructField("CTOC_CURR_UBILLAMT", StringType(), True),
    StructField("UGM_PERCENT", StringType(), True),
    StructField("LVL", StringType(), True),
    StructField("NAME", StringType(), True),
    StructField("WBS_NM", StringType(), True),
    StructField("KUNNR", StringType(), True),
    StructField("CUST_NAME", StringType(), True),
    StructField("BPC_PRACTICE", StringType(), True),
    StructField("BRSCH", StringType(), True),
    StructField("BRTXT", StringType(), True),
    StructField("PRCTR", StringType(), True),
    StructField("COSTGRP", StringType(), True),
    StructField("COSTGRP_DESC", StringType(), True),
    StructField("AEDTM", StringType(), True),
    StructField("UNAME", StringType(), True),
    StructField("LEAV_DYS", StringType(), True),
    StructField("LEAV_HRS", StringType(), True),
    StructField("LEAV_FTE", StringType(), True),
    StructField("MTH_BILD_DAYS", StringType(), True),
    StructField("MTH_BILD_FTE", StringType(), True),
    StructField("MTH_BILD_OVRTM_DAYS", StringType(), True),
    StructField("MTH_BILD_OVRTM_FTE", StringType(), True),
    StructField("MTH_BILD_TOT_DAYS", StringType(), True),
    StructField("MTH_BILD_TOT_FTE", StringType(), True),
    StructField("MTH_BILD_TOT_HRS", StringType(), True),
    StructField("WORKDAYS", StringType(), True),
    StructField("FTE_DYS", StringType(), True),
    StructField("FTE_HRS", StringType(), True),
    StructField("AVAIL_FTE", StringType(), True),
    StructField("AVAIL_DYS", StringType(), True),
    StructField("AVAIL_HRS", StringType(), True),
    StructField("DIS", StringType(), True),
    StructField("PERSG", StringType(), True),
    StructField("NTL_EXP", StringType(), True),
    StructField("PREV_EXP", StringType(), True),
    StructField("TOT_EXP", StringType(), True),
    StructField("DOJ", StringType(), True),
    StructField("OLD_PERSNO", StringType(), True),
    StructField("PTEXT", StringType(), True),
    StructField("PSTRT", StringType(), True),
    StructField("PENDE", StringType(), True),
    StructField("STAFFING_FR", StringType(), True),
    StructField("STAFFING_TO", StringType(), True),
    StructField("BILL_RATE", StringType(), True),
    StructField("BILL_CURR", StringType(), True),
    StructField("LVDATE", StringType(), True),
    StructField("VERT_BU", StringType(), True),
    StructField("VERT_DU", StringType(), True),
    StructField("SUPV_CD", StringType(), True),
    StructField("SUPV_NM", StringType(), True),
    StructField("CUSTOMER_GRP", StringType(), True),
    StructField("CUSTOMER_GRP_FND", StringType(), True),
    StructField("RATEPERHOUR", StringType(), True),
    StructField("PROV_BILL_STAT_DES", StringType(), True),
    StructField("PROV_BILL_MTHYR", StringType(), True),
    StructField("BILLING_STAT", StringType(), True),
    StructField("UNBILLED_REM", StringType(), True),
    StructField("GROUP_PRACTICE", StringType(), True),
    StructField("GROUP_PR_DESC", StringType(), True),
    StructField("BILLADVNUM1", StringType(), True),
    StructField("BILLADVNUM2", StringType(), True),
    StructField("BILLADVNUM3", StringType(), True),
    StructField("EMP_PRACTICE", StringType(), True),
    StructField("EMP_PRCT_DESC", StringType(), True),
    StructField("EMP_GRP_PRCT", StringType(), True),
    StructField("EMP_GRP_PR_DESC", StringType(), True),
    StructField("REM3", StringType(), True),
    StructField("MTH_UBILD_DAYS", StringType(), True),
    StructField("MTH_UBILD_FTE", StringType(), True),
    StructField("MTH_UBILD_OVRTM_DAYS", StringType(), True),
    StructField("MTH_UBILD_OVRTM_FTE", StringType(), True),
    StructField("MTH_UBILD_TOT_DAYS", StringType(), True),
    StructField("MTH_UBILD_TOT_FTE", StringType(), True),
    StructField("MTH_UBILD_TOT_HRS", StringType(), True),
    StructField("CTOC_CURR_BILLAMT", StringType(), True),
    StructField("GM_PERCENT", StringType(), True),
    StructField("NONENGGEFFORTFTM", StringType(), True),
    StructField("ASSUMED_BILLED", StringType(), True),
    StructField("WORKAHEADEFFORTFTM", StringType(), True),
    StructField("CONTRACTUAL_SHADOW", StringType(), True),
    StructField("FWS_WORKDYS", StringType(), True),
    StructField("FMTH_WORKDYS", StringType(), True),
    StructField("FUSED_WORKDYS", StringType(), True),
    StructField("BPC_PRAC_DESC", StringType(), True),
    StructField("PERSK", StringType(), True),
    StructField("TRCAT", StringType(), True),
    StructField("BASE_PERNR", StringType(), True),
    StructField("HRS_DYS_CNV_FCTR", StringType(), True),
    StructField("ON_OFF", StringType(), True),
    StructField("BUTXT", StringType(), True),
    StructField("LAND1", StringType(), True),
    StructField("U_CALC_CTOC", StringType(), True),
    StructField("U_CTOC_CURR_BILLAMT", StringType(), True),
    StructField("U_CTOC_CURR_UBILLAMT", StringType(), True),
    StructField("DOJ_OLD", StringType(), True),
    StructField("UDESC1", StringType(), True),
    StructField("FXFLG1", StringType(), True),
    StructField("UDESC2", StringType(), True),
    StructField("FXFLG2", StringType(), True),
    StructField("UDESC3", StringType(), True),
    StructField("FXFLG3", StringType(), True),
    StructField("MTH_BILD_HRS", StringType(), True),
    StructField("MTH_BILD_OVRTM_HRS", StringType(), True),
    StructField("MTH_UBILD_HRS", StringType(), True),
    StructField("MTH_UBILD_OVRTM_HRS", StringType(), True),
    StructField("TOT_B_U_FTE", StringType(), True),
    StructField("FORCEDBLD", StringType(), True),
    StructField("CTOC_CURR_U_B_AMT", StringType(), True),
    StructField("U_CTOCCUR_U_B_AMT", StringType(), True),
    StructField("EmpHorizontal", StringType(), True),
    StructField("BPC_PRACTICECODE", StringType(), True),
    StructField("UpdatedTimeStamp", TimestampType(), True),
    StructField("SourceFileName", StringType(), True)
])

# 2) Create an empty DataFrame
empty_df = spark.createDataFrame([], schema)

# 3) Save as a managed Delta table (no rows will be written)
table_name = "dbo.t_stg_cvb"

empty_df.write.format("delta") \
    .mode("overwrite") \
    .option("overwriteSchema", "true") \
    .saveAsTable(table_name)

# 4) Verify: schema and zero rows
spark.sql(f"DESCRIBE DETAIL {table_name}").show(truncate=False)
spark.sql(f"SELECT COUNT(*) AS rows FROM {table_name}").show()


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
