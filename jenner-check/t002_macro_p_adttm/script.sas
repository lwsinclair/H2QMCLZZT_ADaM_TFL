/* ------------------------------------------------------------------ *
 * Exercises share/macros/p_adttm.sas on the core conversion path:
 * turn the SDTM ISO datetime string AESTDTC into numeric ADaM date
 * (ASTDT), time (ASTTM) and datetime (ASTDTM) variables, with no
 * imputation and no comparator merge. The formatted values let the
 * date/time/datetime derivation be read directly in the listing.
 * ------------------------------------------------------------------ */

%p_adttm(inds=ds_in,
         outds=ds_out,
         isodt=aestdtc,
         adamdt=astdt,
         adamtm=asttm,
         adamdtm=astdtm);

proc print data=ds_out;
  var aestdtc astdt asttm astdtm;
run;
