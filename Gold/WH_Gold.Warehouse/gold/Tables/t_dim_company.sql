CREATE TABLE [gold].[t_dim_company] (

	[company_key] bigint IDENTITY NOT NULL, 
	[co_code] varchar(250) NULL, 
	[co_name] varchar(250) NULL, 
	[source_name] varchar(250) NULL, 
	[load_timestamp] datetime2(6) NULL, 
	[update_timestamp] datetime2(6) NULL, 
	[delete_flag] varchar(250) NULL, 
	[modified_user_id] varchar(250) NULL, 
	[Legacy_company_key] int NULL
);