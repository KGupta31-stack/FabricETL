CREATE TABLE [gold].[t_dim_wbs] (

	[wbs_key] bigint IDENTITY NOT NULL, 
	[wbs] varchar(250) NULL, 
	[wbs_name] varchar(250) NULL, 
	[wbs_projtype_ps] varchar(250) NULL, 
	[parent_wbs] varchar(250) NULL, 
	[parent_wbs_code] varchar(250) NULL, 
	[source_name] varchar(250) NULL, 
	[load_timestamp] datetime2(6) NULL, 
	[update_timestamp] datetime2(6) NULL, 
	[delete_flag] varchar(5) NULL, 
	[modified_user_id] varchar(25) NULL, 
	[Legacy_wbs_key] int NULL
);