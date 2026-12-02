/* cap input rows for the captured run */
options obs=100;

/* Stand-in for the MIMIC tables this assignment reads from the author's shared SAS OnDemand folder;
   same columns, a handful of invented rows. */
libname mimic ".";
data mimic.icustays;
  length first_careunit $5;
  input subject_id icustay_id first_careunit $ los;
  datalines;
249 200001 MICU 2.1
249 200002 CCU 5.4
250 200003 SICU 1.2
251 200004 MICU 8.9
251 200005 MICU 12.3
251 200006 TSICU 3.0
252 200007 CSRU 4.4
253 200008 NICU 6.7
254 200009 CCU 0.9
255 200010 MICU 22.5
256 200011 NWARD 3.3
256 200012 SICU 2.8
257 200013 MICU 1.7
258 200014 CSRU 3.9
;
run;
