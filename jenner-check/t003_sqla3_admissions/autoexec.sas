/* cap input rows for the captured run */
options obs=100;

/* Stand-in for the MIMIC tables this assignment reads from the author's shared SAS OnDemand folder;
   same columns, a handful of invented rows. */
libname mimic ".";
data mimic.admissions;
  length admission_type $10 insurance $10 discharge_location $24;
  input subject_id hadm_id admittime :datetime18. admission_type $ insurance $ discharge_location & $24.;
  format admittime datetime18.;
  datalines;
249 100001 14JAN2152:08:00:00 EMERGENCY Medicare  HOME
250 100002 13MAR2164:10:15:00 ELECTIVE  Private   SNF
251 100003 02JUN2149:23:00:00 URGENT    Medicaid  HOME
252 100004 15MAY2151:06:30:00 EMERGENCY Medicare  DEAD/EXPIRED
253 100005 17OCT2096:13:00:00 ELECTIVE  Private   HOME
254 100006 30NOV2127:02:00:00 EMERGENCY Medicare  REHAB
255 100007 21AUG2095:09:00:00 EMERGENCY Private   HOME
256 100008 04FEB2110:11:00:00 URGENT    Medicare  SNF
257 100009 14SEP2099:07:45:00 EMERGENCY Medicaid  DEAD/EXPIRED
258 100010 25JUL2140:16:00:00 ELECTIVE  Private   HOME
;
run;
