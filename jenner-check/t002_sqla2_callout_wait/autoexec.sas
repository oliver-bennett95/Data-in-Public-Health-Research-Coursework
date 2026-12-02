/* cap input rows for the captured run */
options obs=100;

/* Stand-in for the MIMIC tables this assignment reads from the author's shared SAS OnDemand folder;
   same columns, a handful of invented rows. */
libname mimic ".";
data mimic.callout;
  input hadm_id createtime :datetime18. acknowledgetime :datetime18. outcometime :datetime18.;
  format createtime acknowledgetime outcometime datetime18.;
  datalines;
100001 05MAR2150:08:00:00 05MAR2150:09:30:00 05MAR2150:14:00:00
100002 11APR2133:10:15:00 11APR2133:10:45:00 11APR2133:18:15:00
100003 22JUN2141:23:00:00 . 23JUN2141:05:00:00
100004 02JAN2162:06:30:00 02JAN2162:12:30:00 02JAN2162:15:30:00
100005 19SEP2119:13:00:00 19SEP2119:13:20:00 19SEP2119:20:00:00
100006 30NOV2127:02:00:00 30NOV2127:03:00:00 30NOV2127:09:00:00
;
run;
