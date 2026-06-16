/* ------------------------------------------------------------------ *
 * Exercises share/macros/p_occflag.sas using the three example calls
 * documented in the macro header: subject-level (AOCCFL), SOC-level
 * (AOCCSFL) and preferred-term-level (AOCCPFL) occurrence flags on
 * treatment-emergent adverse events.
 * ------------------------------------------------------------------ */

%p_occflag (inds = adae, newflg = aoccfl,
            sortby = trtemfl usubjid aebodsys aedecod aeseq,
            byvar  = trtemfl usubjid aebodsys aedecod,
            firstvar = usubjid, wherecls = trtemfl eq "Y");

%p_occflag (inds = adae, newflg = aoccsfl,
            sortby = trtemfl usubjid aebodsys aedecod aeseq,
            byvar  = trtemfl usubjid aebodsys aedecod,
            firstvar = aebodsys, wherecls = trtemfl eq "Y");

%p_occflag (inds = adae, newflg = aoccpfl,
            sortby = trtemfl usubjid aebodsys aedecod aeseq,
            byvar  = trtemfl usubjid aebodsys aedecod,
            firstvar = aedecod, wherecls = trtemfl eq "Y");

proc print data = adae;
  var usubjid aebodsys aedecod aeseq trtemfl aoccfl aoccsfl aoccpfl;
run;
