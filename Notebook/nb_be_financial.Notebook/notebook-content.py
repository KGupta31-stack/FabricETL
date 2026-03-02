# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "5d4f5f18-3976-44a1-895c-10083552a811",
# META       "default_lakehouse_name": "LH_Bronze",
# META       "default_lakehouse_workspace_id": "453352c4-de06-4d2b-bc72-1cc77ffdb87c",
# META       "known_lakehouses": [
# META         {
# META           "id": "5d4f5f18-3976-44a1-895c-10083552a811"
# META         }
# META       ]
# META     },
# META     "warehouse": {
# META       "default_warehouse": "d14640c1-9512-9a2b-4c9e-a216cfbb0ad4",
# META       "known_warehouses": [
# META         {
# META           "id": "d14640c1-9512-9a2b-4c9e-a216cfbb0ad4",
# META           "type": "Datawarehouse"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

import com.microsoft.spark.fabric
from com.microsoft.spark.fabric.Constants import Constants
from pyspark.sql import functions as F

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df = spark.read.synapsesql("WH_Gold.gold.t_di_be")
filtered_df = df.filter(F.col("category").isin("Revenue BE", "GM BE (%)"))
display(filtered_df)



# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": true,
# META   "editable": false
# META }

# CELL ********************

df = spark.read.synapsesql("WH_Gold.gold.t_di_be")

df.createOrReplaceTempView("vw_t_di_be")

result = spark.sql("""
SELECT *
FROM vw_t_di_be
WHERE category IN ('Revenue BE', 'GM BE (%)')
""")

display(result.limit(20))


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df_renamed_derived = (df
.withColumnRenamed("deliveryl1","DeliveryL1")
.withColumn("DeliveryL1",F.col("DeliveryL1").cast("string"))
.withColumnRenamed("DeliveryL2","DeliveryL2")
.withColumn("DeliveryL2",F.col("DeliveryL2").cast("string"))
.withColumnRenamed("subibu","SubIBUBE")
.withColumn("SubIBUBE",F.col("SubIBUBE").cast("string"))
.withColumnRenamed("customergroup","CustomerGroupBE")
.withColumn("CustomerGroupBE",F.col("CustomerGroupBE").cast("string"))
.withColumnRenamed("quarter","QuarterBE")
.withColumn("QuarterBE",F.col("QuarterBE").cast("string"))
.withColumnRenamed("category","fin_catg_code")
.withColumn("fin_catg_code",F.col("fin_catg_code").cast("string"))
.withColumnRenamed("value","key_fig")
.withColumn("key_fig",F.col("key_fig").cast("decimal(20,7)"))
.withColumn( "source_name",F.when(F.lit(True), F.lit("BE")).otherwise(F.lit(None)).cast("string"))
.withColumn( "load_timestamp",F.when(F.lit(True), F.current_timestamp()).otherwise(F.lit(None)).cast("timestamp"))
.withColumn("report_flag", F.when(F.lit(True), F.lit("Y")).otherwise(F.lit(None)).cast("string"))
.withColumn("currency_key", F.when(F.lit(True), F.lit(149)).otherwise(F.lit(None)).cast("integer"))
 )
display(df_renamed_derived)



# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

#spark.sql("DELETE FROM gold.t_fact_financial WHERE source_name = 'BE'")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": true,
# META   "editable": false
# META }

# CELL ********************

df_renamed_derived.write.mode("append").synapsesql("WH_Gold.gold.t_fact_financial")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df_renamed_derived.write \
.option("mergeSchema","true") \
.mode("append") \
.synapsesql("WH_Gold.gold.t_fact_financial")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df_renamed_derived.write \
.format("delta") \
.mode("append") \
.save("")
.synapsesql("WH_Gold.gold.t_fact_financial")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
