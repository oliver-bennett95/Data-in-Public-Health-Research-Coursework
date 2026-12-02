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
