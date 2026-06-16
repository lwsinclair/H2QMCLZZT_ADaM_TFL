options obs=100;

/* ------------------------------------------------------------------ *
 * Bundle setup for share/macros/p_occflag.sas
 *
 * p_occflag is the occurrence-flag macro from the shared ADaM macro
 * library. It sorts an input dataset, then flags the first record of
 * each BY group with an occurrence flag (e.g. AOCCFL / AOCCSFL /
 * AOCCPFL) for records meeting a WHERE condition.
 *
 * This autoexec loads the macro unchanged from the repository and
 * builds a small ADAE-shaped sample so the macro can run in isolation.
 * ------------------------------------------------------------------ */

%macro p_occflag (inds     = ,
                  newflg   = ,
                  sortby   = ,
                  byvar    = ,
                  firstvar = ,
                  wherecls = );

proc sort data = &inds.;
  by &sortby.;
run;

data &inds.;
  set &inds.;
    by &byvar.;

  length &newflg $ 200;

  if first.&firstvar. and &wherecls. then &newflg. = "Y";

run;

%mend p_occflag;

/* Small ADAE-shaped sample: 3 subjects, treatment-emergent adverse
   events across a couple of system organ classes and preferred terms. */
data adae;
  length usubjid $11 aebodsys $24 aedecod $20 trtemfl $1;
  input usubjid $ aebodsys $ aedecod $ aeseq trtemfl $;
datalines;
01-701-1001 GASTROINTESTINAL NAUSEA 1 Y
01-701-1001 GASTROINTESTINAL NAUSEA 2 Y
01-701-1001 NERVOUS HEADACHE 3 Y
01-701-1015 GASTROINTESTINAL DIARRHOEA 1 Y
01-701-1015 GASTROINTESTINAL NAUSEA 2 Y
01-701-1023 NERVOUS DIZZINESS 1 Y
01-701-1023 NERVOUS HEADACHE 2 Y
01-701-1023 SKIN RASH 3 N
;
run;
