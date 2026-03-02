CREATE TABLE [gold].[t_dim_practice] (

	[practice_key] bigint IDENTITY NOT NULL, 
	[practice_code] varchar(20) NULL, 
	[practice] varchar(20) NULL, 
	[practice_desc] varchar(250) NULL, 
	[group_practice] varchar(250) NULL, 
	[group_practice_desc] varchar(250) NULL, 
	[hbu] varchar(50) NULL, 
	[source_name] varchar(250) NULL, 
	[load_timestamp] datetime2(6) NULL, 
	[update_timestamp] datetime2(6) NULL, 
	[delete_flag] varchar(5) NULL, 
	[modified_user_id] varchar(25) NULL, 
	[Legacy_practice_key] int NULL
);