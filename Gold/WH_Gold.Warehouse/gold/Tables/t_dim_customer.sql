CREATE TABLE [gold].[t_dim_customer] (

	[customer_key] bigint IDENTITY NOT NULL, 
	[customer] varchar(250) NULL, 
	[cust_name] varchar(250) NULL, 
	[customer_group] varchar(250) NULL, 
	[customer_group_found] varchar(250) NULL, 
	[customer_group_cat] varchar(250) NULL, 
	[source_name] varchar(250) NULL, 
	[load_timestamp] datetime2(6) NULL, 
	[update_timestamp] datetime2(6) NULL, 
	[delete_flag] varchar(20) NULL, 
	[modified_user_id] varchar(25) NULL, 
	[Legacy_customer_key] int NULL
);