/*Question 3 Chisqure test for contingency table*/
title "Question 3";
proc format;
 value Results 1='Yes'
 2='No'
	3='Uncertain';
 value Gender 1='Women'
 2='Men';
run;

proc format;
 value case 1='Case'
 0='Noncase';
 value age 1='>=30'
 0='<=29';
run;

data marry;
 input Gender Results Count;

 datalines;
1 1 125
1 2 59
1 3 21
2 1 101
2 2 79
2 3 16
;
run;

proc print data=marry;
run;

ods trace on;
ods output "Chi-Square Tests"=Chisquare;
proc freq data=marry order=data;
 format Gender Gender. Results Results.;
 tables Gender*Results / expected chisq relrisk nocol norow nopercent;
 weight Count;
run;
ods trace off;

*Chisqure test (with and without continuity correction);
data Chisq; set chisquare;
if statistic in ("Chi-Square","Continuity Adj. Chi-Square");
drop table;
run;

options nodate nonumber;
proc print data=Chisq noobs;
title "Chisqure Test of 2x3 Contingency Table";
run;


