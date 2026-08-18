/* Adapted from SAS_02_Advanced_Programming/SAS_02_Advanced_Programming.sas
   (three14consulting/SAS) — the PROC SQL SELECT INTO + %print_report macro
   section, unmodified in logic. Uses sashelp.baseball directly (already
   built into Jenner, no data substitution needed) instead of copying it
   into a local sasout library first. */

options symbolgen mprint mlogic;

proc sql noprint;
    select distinct
        team into: team1-
    from sashelp.baseball;
quit;

%macro print_report(dataset=dataset, variab=variab);
    %do i = 1 %to &sqlobs;
	    proc sort data = &dataset(where=(team=%str("&&team&i")))
	    out = sorteddataset;
	        by &variab;
	    run;
		Title "Roster of &&team&i";
        proc print data = sorteddataset;
            var &variab;
        run;
        proc datasets nodetails nolist;
            delete sorteddataset;
        run;
    %end;
%mend print_report;

%print_report(dataset=sashelp.baseball, variab=name position);
