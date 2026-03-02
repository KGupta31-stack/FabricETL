CREATE TABLE [gold].[t_dim_costcentre] (

	[cost_centre_key ] bigint IDENTITY NOT NULL, 
	[cost_centre] varchar(250) NULL, 
	[cost_centre_name] varchar(250) NULL, 
	[vertical_bu] varchar(250) NULL, 
	[vertical_du] varchar(250) NULL, 
	[cost_grp] varchar(250) NULL, 
	[cost_grp_desc] varchar(250) NULL, 
	[source_name] varchar(250) NULL, 
	[load_timestamp] datetime2(6) NULL, 
	[update_timestamp] datetime2(6) NULL, 
	[delete_flag] varchar(5) NULL, 
	[modified_user_id] varchar(250) NULL, 
	[Legacy_cost_centre_key] int NULL
);