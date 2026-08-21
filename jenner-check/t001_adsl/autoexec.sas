/* cap input rows for the captured run */
options obs=100;

/* Mock input standing in for the repo's undefined "pqr" source dataset.
   production/adsl.sas is subject-level analysis data (ADSL) practice code
   from a Clinical Study Report course repo, so the mock mirrors a minimal
   ADSL shape: subject id, treatment arm, age, sex. */
data pqr;
  length usubjid $10 trt01p $10 sex $1;
  input usubjid $ trt01p $ age sex $;
  datalines;
SUBJ-001 PLACEBO   34 F
SUBJ-002 ACTIVE    41 M
SUBJ-003 ACTIVE    29 F
SUBJ-004 PLACEBO   55 M
SUBJ-005 ACTIVE    47 F
SUBJ-006 PLACEBO   38 M
SUBJ-007 ACTIVE    62 F
SUBJ-008 PLACEBO   50 M
;
run;
