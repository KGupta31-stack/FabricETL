CREATE TABLE [gold].[t_dim_account] (

	[account_key] bigint IDENTITY NOT NULL, 
	[acct_no] varchar(250) NULL, 
	[acct_name] varchar(250) NULL, 
	[source_name] varchar(250) NULL, 
	[load_timestamp] datetime2(6) NULL, 
	[update_timestamp] datetime2(6) NULL, 
	[delete_flag] varchar(5) NULL, 
	[Legacy_account_key] int NULL
);