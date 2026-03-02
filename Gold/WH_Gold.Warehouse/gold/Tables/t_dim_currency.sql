CREATE TABLE [gold].[t_dim_currency] (

	[currency_key] int NOT NULL, 
	[currency] varchar(250) NULL, 
	[currency_code] varchar(250) NULL, 
	[currency_unicode] int NULL, 
	[load_timestamp] datetime2(6) NULL, 
	[modified_user_id] varchar(25) NULL
);