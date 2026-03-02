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

from datetime import datetime
current_date = datetime.utcnow().strftime("%Y-%m-%d")
"""timestamp = datetime.utcnow()
print("Current Date:", current_date)
print(current_date)
print(timestamp)"""


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df = spark.read.jdbc(url=jdbc_url, table=query, properties=connection_properties)
display(df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": true,
# META   "editable": false
# META }

# CELL ********************

file_path = f"Files/ARC/di_arc_{current_date}.csv"
print(file_path)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df = spark.read.csv(file_path, header=True, inferSchema=True)
#df.show()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark",
# META   "frozen": false,
# META   "editable": true
# META }

# CELL ********************

df_renamed_derived = (df
.withColumnRenamed("DeliveryL1","deliveryl1")
.withColumn("deliveryl1",F.col("deliveryl1").cast("string"))
.withColumnRenamed("DeliveryL2","deliveryl2")
.withColumn("deliveryl2",F.col("deliveryl2").cast("string"))
.withColumnRenamed("ZMonth","month")
.withColumn("month",F.col("month").cast("string"))
.withColumnRenamed("Location","location")
.withColumn("location",F.col("location").cast("string"))
.withColumnRenamed("Band","band")
.withColumn("band",F.col("band").cast("string"))
.withColumnRenamed("DI","di")
.withColumn("di",F.col("di").cast("string"))
.withColumnRenamed("RECTYPE","rectype")
.withColumn("rectype",F.col("rectype").cast("string"))
.withColumnRenamed("EmpCount","empcount")
.withColumn("empcount",F.col("empcount").cast("string"))
.withColumnRenamed("AverageCTCInUSD","averagectcinusd")
.withColumn("averagectcinusd",F.col("averagectcinusd").cast("decimal(38,6)"))
.withColumnRenamed("SubIBU","subibu")
.withColumn("subibu",F.col("subibu").cast("string"))
.withColumnRenamed("EmpHorizontal","hbu")
.withColumn("hbu",F.col("hbu").cast("string"))
.withColumnRenamed("CustomerGroup","customergroup")
.withColumn("customergroup",F.col("customergroup").cast("string"))
.withColumnRenamed("ProjectType","projecttype")
.withColumn("projecttype",F.col("projecttype").cast("string"))
.withColumn( "source_name",F.when(F.lit(True), F.lit("IEARC")).otherwise(F.lit(None)).cast("string"))
.withColumn( "load_timestamp",F.when(F.lit(True), F.current_timestamp()).otherwise(F.lit(None)).cast("timestamp"))
.withColumn("report_flag", F.when(F.lit(True), F.lit("Y")).otherwise(F.lit(None)).cast("string"))
 )
display(df_renamed_derived)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

#df_renamed_derived.write.mode("overwrite").format("delta").saveAsTable("WH_Gold.gold.t_di_arc")
# This will write this transformed column into 't_di_arc'table
df_renamed_derived.write.mode("overwrite").synapsesql("WH_Gold.gold.t_di_arc")


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
