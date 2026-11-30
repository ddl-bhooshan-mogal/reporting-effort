/* cap input rows for the captured run */
options obs=100;

/* stand-ins for the Domino environment normally set by domino.sas */
%let __prog_name = t_ae_rel;
libname adam "%sysfunc(pathname(work))";
libname metadata "%sysfunc(pathname(work))";
libname tfl "%sysfunc(pathname(work))";

/* mock ADAE and ADSL with the columns t_ae_rel.sas reads */
data adam.adae;
  length usubjid $8 actarm $30 aesoc aedecod $60 aerel $12;
  infile datalines dsd dlm=',';
  input usubjid $ actarm : $30. aesoc : $60. aedecod : $60. aerel $;
datalines;
S001,Placebo,Nervous system disorders,Headache,REMOTE
S001,Placebo,Nervous system disorders,Dizziness,NONE
S002,Xanomeline Low Dose,Skin disorders,Erythema,REMOTE
S002,Xanomeline Low Dose,Nervous system disorders,Dizziness,POSSIBLE
S004,Placebo,Nervous system disorders,Headache,REMOTE
S004,Placebo,Cardiac disorders,Palpitations,POSSIBLE
S005,Xanomeline Low Dose,Skin disorders,Erythema,UNLIKELY
S005,Xanomeline Low Dose,Nervous system disorders,Headache,NONE
S005,Xanomeline Low Dose,Skin disorders,Rash,REMOTE
S006,Xanomeline High Dose,Skin disorders,Rash,POSSIBLE
S007,Placebo,Cardiac disorders,Tachycardia,UNLIKELY
S007,Placebo,Skin disorders,Erythema,NONE
S008,Xanomeline Low Dose,Cardiac disorders,Palpitations,NONE
S008,Xanomeline Low Dose,Nervous system disorders,Headache,DEFINITE
S009,Xanomeline High Dose,Skin disorders,Erythema,UNLIKELY
S012,Xanomeline High Dose,Skin disorders,Pruritus,POSSIBLE
S014,Xanomeline Low Dose,Nervous system disorders,Headache,POSSIBLE
S014,Xanomeline Low Dose,Skin disorders,Erythema,NONE
S018,Xanomeline High Dose,Nervous system disorders,Dizziness,REMOTE
S019,Placebo,Skin disorders,Erythema,NONE
S020,Xanomeline Low Dose,Cardiac disorders,Palpitations,NONE
S021,Xanomeline High Dose,Cardiac disorders,Palpitations,POSSIBLE
S023,Xanomeline Low Dose,Nervous system disorders,Dizziness,DEFINITE
S023,Xanomeline Low Dose,Cardiac disorders,Palpitations,REMOTE
S023,Xanomeline Low Dose,Skin disorders,Erythema,PROBABLE
S025,Placebo,Cardiac disorders,Tachycardia,REMOTE
S025,Placebo,Nervous system disorders,Headache,NONE
S025,Placebo,Skin disorders,Erythema,DEFINITE
S027,Xanomeline High Dose,Nervous system disorders,Headache,PROBABLE
S028,Placebo,Nervous system disorders,Dizziness,DEFINITE
S028,Placebo,Cardiac disorders,Palpitations,DEFINITE
S029,Xanomeline Low Dose,Nervous system disorders,Dizziness,PROBABLE
S029,Xanomeline Low Dose,Skin disorders,Rash,REMOTE
S030,Xanomeline High Dose,Cardiac disorders,Palpitations,REMOTE
S030,Xanomeline High Dose,Cardiac disorders,Tachycardia,POSSIBLE
S030,Xanomeline High Dose,Nervous system disorders,Dizziness,POSSIBLE
;
run;

data adam.adsl;
  length usubjid $8 actarm $30;
  infile datalines dsd dlm=',';
  input usubjid $ actarm : $30.;
datalines;
S001,Placebo
S002,Xanomeline Low Dose
S003,Xanomeline High Dose
S004,Placebo
S005,Xanomeline Low Dose
S006,Xanomeline High Dose
S007,Placebo
S008,Xanomeline Low Dose
S009,Xanomeline High Dose
S010,Placebo
S011,Xanomeline Low Dose
S012,Xanomeline High Dose
S013,Placebo
S014,Xanomeline Low Dose
S015,Xanomeline High Dose
S016,Placebo
S017,Xanomeline Low Dose
S018,Xanomeline High Dose
S019,Placebo
S020,Xanomeline Low Dose
S021,Xanomeline High Dose
S022,Placebo
S023,Xanomeline Low Dose
S024,Xanomeline High Dose
S025,Placebo
S026,Xanomeline Low Dose
S027,Xanomeline High Dose
S028,Placebo
S029,Xanomeline Low Dose
S030,Xanomeline High Dose
;
run;


/* mock metadata row for the display */
data metadata.t_ae_rel;
  length DisplayName DisplayTitle Title1 Footer1 Footer2 Footer3 Footer4 Footer5 $80;
  DisplayName="Table 14.3.2"; DisplayTitle="Adverse Events by Relationship";
  Title1="Safety Population"; Footer1="n = subjects, e = events"; Footer2="Percent uses arm N.";
  Footer3="Related = possible, probable, definite."; Footer4="Source: ADAE"; Footer5="Source: ADSL";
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
