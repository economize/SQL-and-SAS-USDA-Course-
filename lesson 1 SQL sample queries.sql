use [NASS_QuickStats_DB]

use [USDA_Farm_Income_DB]
/*A basic SQL query requires 2 clauses: Select and From.*/
/*From tells the query where to get the data.*/
/*Select tells the query which columns you want to see.*/
/*The easiest query is one that returns all the columns using the * in the select clause.*/

	/*This statement selects every column from the NASS_QuickStats_All table in the [NASS_Schema] schema, in the NASSQUICKTATS database, in the [Production_Server] server*/

	SELECT *
	FROM [NASS_Schema].NASS_QuickStats_All


	Select*
	FROM [USDA_Farm_Income_DB].[Public_Access_Schema].public_data

--You'll notice it takes awhile to load. Very large table.

	SELECT COUNT(*)
	FROM [NASS_Schema].NASS_QuickStats_All

	SELECT Count(*)
	FROM [USDA_Farm_Income_DB].[Public_Access_Schema].public_data

	SELECT *
	fROM [USDA_Farm_Income_DB].[Public_Access_Schema].public_data

	/* use parse (Ctrl+F5) (instead of validate) to check the statement for syntax and access privileges*/
	/*Keep in mind this tests syntax, not logic of your query -- it may run, but not neccessarily return what you want.*/
	SELECT *
	FROM [NASS_Schema].NASS_QuickStats_All


		SELT VALUE, SECTOR_DESC, GROUP_DESC, SHORT_DESC
	FROM [NASS_Schema].NASS_QuickStats_All

	SELECT VALUE, SECTOR_DESC, GROUP_DESC, SHORT_DESC
	FROM [NASS_Schema].NASS_QuickStats_All

	/*You can also create calculated columns within a query.*/
/*Here we run two queries in the same proc sql step. */
/* Each of the two queries creates new column(s) not in the input dataset.*/

	/*This creates a new fixed character and a new fixed numeric columns*/
	--USE SELECT TOP if necessary


	SELECT 99, 'US', SECTOR_DESC, GROUP_DESC, SHORT_DESC
	FROM [NASS_Schema].NASS_QuickStats_All

	Select YYYY, MM, vgroup, artificialKey, 99, 'US' AS us
	From [USDA_Farm_Income_DB].[Public_Access_Schema].public_data

	
	/*This creates a column based on an arithmetic operator. However, NASS_Quickstats has no integer characters, and variable characters,
	 despite being numbers, can not be added. Conversion will be needed aka convert() */
	 --Note: Similar to mutate in R
	
Select SHORT_DESC, VALUE, COUNTRY_CODE, cast(COUNTRY_CODE as int)+1
	FROM [NASS_Schema].NASS_QuickStats_All
	
Select YYYY, MM, vgroup, artificialKey, decade, cast(decade as int)+1
	From [USDA_Farm_Income_DB].[Public_Access_Schema].public_data

	/*This concatenates character columns.*/
	/*Note: Concatenation in SQL Server Management Studio, we use SQL concatenation operators. SAS uses SAS concatenation operators */
	
	Select VALUE, 
			SHORT_DESC,
			VALUE+'_'+'Percent',
			concat(VALUE,'_','Percent')
	from [NASS_Schema].NASS_QuickStats_All


	Select YYYY, MM, vgroup, artificialKey, decade, MM+'_'+'Percent', concat(MM,'_', 'percent')
	From [USDA_Farm_Income_DB].[Public_Access_Schema].public_data

--A more manageable search results with help from LLAMAS

	Select VALUE, 
			SHORT_DESC,
			VALUE+'_'+'Percent',
			concat(VALUE,'_','Percent')
	from [NASS_Schema].NASS_QuickStats_All
	where COMMODITY_DESC='LLAMAS'

	/*This creates a new fixed character and a new fixed numeric columns*/
	Select SHORT_DESC, VALUE, 'US' As Country, SECTOR_DESC, 99 As CountryValue
	From [NASS_Schema].NASS_QuickStats_All
	where COMMODITY_DESC='LLAMAS'

	/*This creates a column based on an arithmetic operator (Hypothetical).*/
	Select SHORT_DESC, VALUE, COUNTRY_CODE, cast(COUNTRY_CODE as int)+1
	FROM [NASS_Schema].NASS_QuickStats_All
	WHERE COMMODITY_DESC='LLAMAS' 


	/*This concatenates character columns.*/
	/*Note: Concatenation in SAS uses SAS concatenation operators */
	/*      -- in SQL Server Management Studio, we'll use SQL concatenation operators.*/
	
	Select 	VALUE, SHORT_DESC, 
			STATE_ALPHA+'_'+'US' As  [State Country Combo via +], 
			Concat(STATE_ALPHA,'_', 'US') As [State Country Combo via concat()]
			FROM [NASS_Schema].NASS_QuickStats_All
			WHERE COMMODITY_DESC='LLAMAS' 

	
