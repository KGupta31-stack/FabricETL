CREATE TABLE [gold].[t_ref_code] (

	[code_type] varchar(250) NULL, 
	[code] varchar(250) NULL, 
	[code_data_element] varchar(250) NULL, 
	[code_description] varchar(250) NULL, 
	[load_timestamp] datetime2(6) NULL, 
	[update_timestamp] datetime2(6) NULL, 
	[modified_user_id] varchar(25) NULL
);