-- Auto Generated (Do not modify) F644E34353C0FDD0FA75E63C11441771A699494AC819C8234BA01019D72BD61D
/****** Object:  View [mis].[v_di_arc]    Script Date: 1/5/2026 3:11:03 PM ******/


CREATE     view [mis].[v_di_arc]
as
SELECT  deliveryl1 AS DeliveryL1, deliveryl2 AS DeliveryL2
      ,a.month AS [Month]
      ,[location] AS Location
      ,[band] AS Band
      ,[di] AS DI
      ,[rectype] AS RECTYPE
      ,[empcount] AS EmpCount
      ,[averagectcinusd] AS AverageCTCInUSD,
	  hbu,
	  subibu, 
	  customergroup AS CustomerGroup,
      a.load_timestamp,
	  p.period_key AS Period_key,
	  projecttype AS ProjectType
     
  FROM [gold].[t_di_arc] a
  left join gold.t_dim_period p on  substring(a.month,1,6)=p.src_time
  where  report_flag='Y'