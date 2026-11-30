/* cap input rows for the captured run */
options obs=100;

/* stand-ins for the Domino environment normally set by domino.sas */
%let __prog_name = t_pop;
libname adam "%sysfunc(pathname(work))";
libname metadata "%sysfunc(pathname(work))";
libname tfl "%sysfunc(pathname(work))";

/* mock SDTM-derived ADSL with the columns t_pop.sas reads */
data adam.adsl;
  length usubjid $8 actarm $30 sex $1;
  infile datalines dsd dlm=',';
  input actarm : $30. age sex $ usubjid $;
datalines;
Placebo,67,M,S001
Xanomeline Low Dose,75,F,S002
Xanomeline High Dose,56,M,S003
Placebo,82,F,S004
Xanomeline Low Dose,87,M,S005
Xanomeline High Dose,64,F,S006
Placebo,86,F,S007
Xanomeline Low Dose,77,M,S008
Xanomeline High Dose,66,M,S009
Placebo,85,F,S010
Xanomeline Low Dose,52,M,S011
Xanomeline High Dose,62,M,S012
Placebo,71,M,S013
Xanomeline Low Dose,69,F,S014
Xanomeline High Dose,76,F,S015
Placebo,77,F,S016
Xanomeline Low Dose,60,F,S017
Xanomeline High Dose,58,M,S018
Placebo,60,F,S019
Xanomeline Low Dose,65,F,S020
Xanomeline High Dose,79,F,S021
Placebo,78,F,S022
Xanomeline Low Dose,88,F,S023
Xanomeline High Dose,86,F,S024
Placebo,66,F,S025
Xanomeline Low Dose,53,F,S026
Xanomeline High Dose,62,F,S027
Placebo,86,M,S028
Xanomeline Low Dose,65,F,S029
Xanomeline High Dose,70,M,S030
;
run;

/* mock metadata row for the display (normally imported from the metadata workbook) */
data metadata.t_pop;
  length DisplayName DisplayTitle Title1 Footer1 Footer2 Footer3 $80;
  DisplayName="Table 14.1.1"; DisplayTitle="Summary of Populations";
  Title1="Safety Population"; Footer1="Percentages use the arm total as denominator.";
  Footer2="Source: ADSL"; Footer3="Program: t_pop.sas";
run;

/* tfl_metadata macro, from share/macros/tfl_metadata.sas */
%macro tfl_metadata();
	data metadata;
		set metadata.&__prog_name.;
	run;

	** create macro variables for all variable names;
	data _null_;
		set metadata;

		* numeric variables;
		array xxx{*} _numeric_;
		do i =1 to dim(xxx);
			call symput(vname(xxx[i]),xxx[i]);
		end;

		* character variables;
		array yyy{*} $ _character_;
		do i =1 to dim(yyy);
			call symput(vname(yyy[i]),yyy[i]);
		end;
	run; 
%mend;
