CREATE TABLE [gold].[t_dim_period] (

	[System_period_key] bigint IDENTITY NOT NULL, 
	[period_key] int NULL, 
	[month] varchar(15) NULL, 
	[quarter] varchar(20) NULL, 
	[year] varchar(20) NULL, 
	[src_time] varchar(20) NULL, 
	[load_timestamp] datetime2(6) NULL
);