/*Sample code 1*/
/*This code will run without any external DSN file*/
proc sql;
   connect to odbc (required="driver=sql server;Server=[Production_Server];
							  Trusted_Connection=Yes;
							  DATABASE=[NASS_QuickStats_DB];") ;
    	create table Demo1 as 
    		select * from connection to odbc 
    			( 	SELECT *
	  				FROM [[NASS_Schema]].[NASS_QuickStats_Survey]
	  				WHERE Year='2015');
quit; 
 






/*Sample code 2*/
/*This uses an external DSN file to access NASS quickstats data*/

libname NASSQS ODBC NOPROMPT="FILEDSN=Your-DSN-Filepath\[NASS_QuickStats_DB].dsn;"  	schema=[NASS_Schema];

Proc SQl;
	Create Table Demo2 as
		Select * 
		From NASSQS.NASS_QUICKSTATS_SURVEY
		Where Year='2015';
Quit;