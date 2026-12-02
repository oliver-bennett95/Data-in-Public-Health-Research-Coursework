/* cap input rows for the captured run */
options obs=100;

/* Stand-in for the MIMIC tables this assignment reads from the author's shared SAS OnDemand folder;
   same columns, a handful of invented rows. */
libname mimic ".";
data mimic.patients;
  length gender $1;
  input subject_id gender $ dob :date9. dod :date9.;
  format dob dod date9.;
  datalines;
249 F 15JAN2075 .
250 F 13MAR2164 11DEC2188
251 M 26MAR2078 .
252 M 27JAN2078 .
253 F 17OCT2094 .
254 F 15JUN2056 29JUN2123
255 M 21AUG2095 .
256 M 10NOV2048 02FEB2118
257 F 14SEP2052 12MAR2132
258 M 05JUL2090 21APR2150
259 F 30DEC2040 18NOV2124
260 M 08MAY2071 03OCT2101
;
run;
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
data mimic.caregivers;
  length label $4;
  input cgid label $;
  datalines;
1 RN
2 RN
3 MD
4 RT
5 RN
;
run;

data mimic.d_items;
  length label $24;
  input itemid label & $24.;
  datalines;
211 Heart Rate
618 Respiratory Rate
646 SpO2
455 NBP Systolic
742 Temperature F
;
run;

data mimic.chartevents;
  input subject_id charttime :datetime18. cgid itemid;
  format charttime datetime18.;
  datalines;
249 06FEB2107:08:00:00 1 211
249 06FEB2107:09:00:00 2 618
250 06FEB2107:10:30:00 1 646
251 06FEB2107:11:15:00 3 455
252 06FEB2107:12:00:00 5 742
252 06FEB2107:13:30:00 2 211
253 07FEB2107:08:00:00 1 211
254 06FEB2107:14:45:00 4 618
255 06FEB2107:15:00:00 5 646
;
run;
