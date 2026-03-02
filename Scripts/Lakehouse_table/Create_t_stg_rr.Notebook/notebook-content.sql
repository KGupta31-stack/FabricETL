-- Fabric notebook source

-- METADATA ********************

-- META {
-- META   "kernel_info": {
-- META     "name": "synapse_pyspark"
-- META   },
-- META   "dependencies": {
-- META     "lakehouse": {
-- META       "default_lakehouse": "67d4b3b4-6603-474e-ba6e-1eacc89f3f9b",
-- META       "default_lakehouse_name": "LH_Silver",
-- META       "default_lakehouse_workspace_id": "453352c4-de06-4d2b-bc72-1cc77ffdb87c",
-- META       "known_lakehouses": [
-- META         {
-- META           "id": "67d4b3b4-6603-474e-ba6e-1eacc89f3f9b"
-- META         }
-- META       ]
-- META     }
-- META   }
-- META }

-- MARKDOWN ********************

--                         Lakeshouse Table - t_stg_rr

-- CELL ********************

#/*==========================================================================================================================================================
#Table_Name : t_stg_rr
#author  : Dharmendra/Kulbhushan
#created on : 10/12/2025

#update log
#sr	updated_on	    updated_by	ticket#		desc	
#1    20251210     DK/KB       ititial     creating sp based on current logi.



#select * from t_stg_rr

#=======================================================================================================================================================================*/


-- METADATA ********************

-- META {
-- META   "language": "sparksql",
-- META   "language_group": "synapse_pyspark"
-- META }

-- CELL ********************

-- MAGIC %%pyspark
-- MAGIC 
-- MAGIC 
-- MAGIC spark.sql("""
-- MAGIC CREATE TABLE if not EXISTS t_stg_RR(requestid INT ,
-- MAGIC                             parentrr INT ,
-- MAGIC                             requiredby_date VARCHAR(100) ,
-- MAGIC                   
-- MAGIC                             rdglast_rcvddate varchar(100) ,
-- MAGIC                             ageing_rdgrcvddate varchar(100) ,
-- MAGIC                             talast_recvddate varchar(100) ,
-- MAGIC                             ageing_tarecvddate varchar(100) ,
-- MAGIC                             ageing_range varchar(100) ,
-- MAGIC                             rr_status varchar(100) ,
-- MAGIC                             requested_roleband varchar(100) ,
-- MAGIC                             openposition int ,
-- MAGIC                             wip int ,
-- MAGIC                             offered int ,
-- MAGIC                             pendingoffer int ,
-- MAGIC                             skillcategory varchar(500) ,
-- MAGIC                             primaryskills varchar(1000) ,
-- MAGIC                             vdu varchar(200) ,
-- MAGIC                             vbu varchar(200) ,
-- MAGIC                             bu varchar(200) ,
-- MAGIC                             offshore_onsite varchar(100) ,
-- MAGIC                             customergroup varchar(500) ,
-- MAGIC                             customercode varchar(100) ,
-- MAGIC                             customername varchar(500) ,
-- MAGIC                             project_code varchar(100) ,
-- MAGIC                             projectdescription varchar(200) ,
-- MAGIC                             opportunitystage varchar(100) ,
-- MAGIC                             position varchar(100) ,
-- MAGIC                             replacement_name varchar(500) ,
-- MAGIC                             replacement_empcode varchar(500) ,
-- MAGIC                             projecttype varchar(100) ,
-- MAGIC                             bill_startdate date ,
-- MAGIC                             bill_rate decimal(18, 0) ,
-- MAGIC                             currency varchar(100) ,
-- MAGIC                             createdon varchar(100) ,
-- MAGIC                             createdby_empcode char(100) ,
-- MAGIC                             createdby_empname varchar(100) ,
-- MAGIC                             rmg_firstreceivedate varchar(100) ,
-- MAGIC                             practicedescription varchar(100) ,
-- MAGIC                             projectgrouppractice varchar(500) ,
-- MAGIC                             sourcer varchar(100) ,
-- MAGIC                             allocationenddate varchar(4000) ,
-- MAGIC                             plannedfullfillmentdate varchar(4000) ,
-- MAGIC                             padesc varchar(4000) ,
-- MAGIC                             psadesc varchar(4000) ,
-- MAGIC                             substatus varchar(200) ,
-- MAGIC                             employeepractice varchar(30) ,
-- MAGIC                             secondaryskills varchar(1000) ,
-- MAGIC                             designation varchar(100) ,
-- MAGIC                             technologygroup varchar(500) ,
-- MAGIC                             empgrpprac varchar(100) ,
-- MAGIC                             position_type varchar(100) ,
-- MAGIC                             tamanager varchar(4000) ,
-- MAGIC                             drop_closed_date varchar(100) ,
-- MAGIC                             dropreason varchar(1000) ,
-- MAGIC                             companytype varchar(100) ,
-- MAGIC                             source_name varchar(250) ,
-- MAGIC                             load_timestamp timestamp ,
-- MAGIC                             cc_code varchar(100) ,
-- MAGIC                             employee_practice_code varchar(50) ,
-- MAGIC                             project_practice_code varchar(50) ,
-- MAGIC                             opportunityid varchar(100) ,
-- MAGIC                             resourcefinalized int ) USING delta"""
-- MAGIC )
-- MAGIC 
-- MAGIC 


-- METADATA ********************

-- META {
-- META   "language": "python",
-- META   "language_group": "synapse_pyspark"
-- META }
