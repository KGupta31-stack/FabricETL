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

# --- Configuration ---
from notebookutils import mssparkutils
import smtplib
from email.mime.text import MIMEText
from email.mime.multipart import MIMEMultipart

# Email settings
smtp_server = "smtp.office365.com"
smtp_port = 587
sender_email = "kulbhushan.1@coforge.com"
receiver_email = "Dharmendra.4.K@coforge.com"
# Use Key Vault to store password securely
password = mssparkutils.credentials.getSecret("https://your-kv.vault.azure.net", "EmailPassword")

# --- Query Logs for Past 24 Hours ---
# Note: Requires workspace monitoring to be enabled
spark.sql("SET spark.sql.legacy.timeParserPolicy = CORRECTED")
df = spark.sql("""
    SELECT 
        ItemName, 
        JobType, 
        Status, 
        StartTime, 
        EndTime, 
        ErrorMessage 
    FROM 
        [KQL databases].ItemJobEventLogs 
    WHERE 
        StartTime >= date_sub(current_timestamp(), 1)
        AND ItemType = 'Pipeline'
""").toPandas()

# Format results into an HTML table
html_report = df.to_html(index=False)

# --- Send Email ---
msg = MIMEMultipart()
msg['From'] = sender_email
msg['To'] = receiver_email
msg['Subject'] = "Daily Fabric Pipeline Report"
msg.attach(MIMEText(html_report, 'html'))

server = smtplib.SMTP(smtp_server, smtp_port)
server.starttls()
server.login(sender_email, password)
server.sendmail(sender_email, receiver_email, msg.as_string())
server.quit()


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
