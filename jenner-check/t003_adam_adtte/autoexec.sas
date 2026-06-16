options obs=100;

/* ------------------------------------------------------------------ *
 * Bundle setup for prod/adam/code/ADTTE.sas
 *
 * ADTTE.sas derives the Time-to-Event analysis dataset: it pulls the
 * first dermatologic event per subject from ADAE, merges it onto ADSL,
 * and derives the analysis date (ADT), censor flag (CNSR), relative day
 * (ADY), parameter (TTDERM) and analysis value (AVAL), then sequences
 * the records (ASEQ) and labels the output.
 *
 * On the Domino platform the script's first line includes
 * config/domino.sas, which defines the ADAM library from environment
 * variables. This autoexec stands in for that setup: it points the
 * ADAM library at a local folder and builds small ADAE and ADSL
 * samples carrying exactly the columns ADTTE.sas reads. The script
 * body itself is unchanged apart from removing the platform %include.
 * ------------------------------------------------------------------ */

libname adam "./adamlib";

/* ADSL sample (subject-level): one record per subject, with the
   treatment, demographic, date and disposition variables ADTTE keeps.
   Pipe-delimited so multi-word values load cleanly; dates via DATE9. */
data adam.adsl;
  length studyid $9 siteid $3 usubjid $11 trt01a $20 race $14 agegr1 $5 sex $1
         saffl $1 eosstt $12;
  infile datalines dsd dlm='|';
  input studyid $ siteid $ usubjid $ trt01a $ trt01an age agegr1 $ agegr1n
        race $ racen sex $ saffl $
        trtsdt :date9. trtedt :date9. dthdt :date9. eosdt :date9. eosstt $;
  format trtsdt trtedt dthdt eosdt date9.;
datalines;
H2QMCLZZT|701|01-701-1001|Placebo|0|64|>64|3|WHITE|1|M|Y|02JAN2013|15JUN2013||15JUN2013|COMPLETED
H2QMCLZZT|701|01-701-1015|Xanomeline_High|81|70|>64|3|WHITE|1|F|Y|05JAN2013|20MAR2013|25MAR2013|25MAR2013|DISCONTINUED
H2QMCLZZT|701|01-701-1023|Xanomeline_Low|54|52|18-64|2|BLACK|2|M|Y|10JAN2013|18JUL2013||18JUL2013|COMPLETED
H2QMCLZZT|701|01-701-1028|Placebo|0|48|18-64|2|WHITE|1|F|Y|12JAN2013|30APR2013||12FEB2013|DISCONTINUED
;
run;

/* ADAE sample (adverse events): the script keeps only dermatologic,
   treatment-emergent events and takes the earliest per subject.
   Pipe-delimited so "DERMATOLOGIC EVENTS" loads as one value. */
data adam.adae;
  length usubjid $11 cq01nam $20 trtemfl $1;
  infile datalines dsd dlm='|';
  input usubjid $ cq01nam $ astdt :date9. trtemfl $;
  format astdt date9.;
datalines;
01-701-1001|DERMATOLOGIC EVENTS|14MAR2013|Y
01-701-1001|DERMATOLOGIC EVENTS|02MAY2013|Y
01-701-1023|DERMATOLOGIC EVENTS|11FEB2013|Y
01-701-1023|OTHER EVENTS|20FEB2013|Y
;
run;
