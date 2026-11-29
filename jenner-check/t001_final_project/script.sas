/* Generated Code (IMPORT) */
/* Source File: Debernardi et al 2020 data.csv */
/* The CSV is not in the repo; a small sample with the same columns used below stands in for it. */

data WORK.IMPORT;
	infile datalines;
	input sample_id $ age sex $ diagnosis creatinine lyve1 reg1b tff1;
datalines;
S001 55 F 1 1.72964 0.28832 49.92583 478.58986
S002 48 F 2 0.56557 0.37244 8.47466 664.3274
S003 57 F 3 1.61131 0.85315 89.11531 374.31927
S004 43 M 1 0.74862 0.55939 23.28106 158.00824
S005 75 M 2 0.59295 2.87723 37.39278 406.95293
S006 63 M 3 1.567 3.77543 40.04176 1252.86751
S007 54 F 1 1.42032 2.94484 22.8892 107.03507
S008 56 F 2 0.74206 0.25291 44.24759 470.56979
S009 63 F 3 1.11725 5.09258 120.38538 170.31113
S010 79 M 1 1.19373 2.83582 44.14608 661.88194
S011 59 M 2 1.62666 3.76853 25.02698 401.98134
S012 61 M 3 0.79195 4.06176 131.43765 734.66105
S013 43 F 1 1.79706 1.18584 27.29635 717.13191
S014 44 F 2 0.48353 2.66822 5.86719 156.58825
S015 52 F 3 1.22926 5.77183 146.53441 840.0348
S016 78 M 1 1.49004 3.49682 60.56416 455.4073
S017 60 M 2 0.75174 0.34277 6.01733 141.28
S018 46 M 3 0.91649 5.48203 145.53863 132.97018
S019 59 F 1 0.61924 1.45482 23.09985 689.5981
S020 64 F 2 1.08044 0.66206 48.93252 394.33985
S021 76 F 3 1.00552 5.40051 26.83974 67.48012
S022 76 M 1 1.77042 1.11835 23.4705 624.62428
S023 67 M 2 0.84009 3.26489 63.37378 654.16708
S024 57 M 3 1.00628 7.37729 152.4171 767.8821
S025 73 F 1 1.76708 3.75438 64.06925 300.04651
S026 49 F 2 1.07997 1.98235 62.181 19.69036
S027 65 F 3 1.58193 6.69071 140.60364 1209.52422
S028 46 M 1 1.18202 0.43832 60.43288 382.587
S029 40 M 2 1.32724 0.59545 14.44215 648.45213
S030 81 M 3 2.10303 3.66647 84.08228 51.24185
S031 76 F 1 0.80835 0.64308 60.18044 700.63836
S032 48 F 2 0.80113 2.3871 18.39759 121.73836
S033 65 F 3 1.99825 8.19671 82.85792 1408.68354
S034 44 M 1 0.98991 1.81649 11.82303 642.89578
S035 65 M 2 1.165 0.34085 43.91118 398.15315
S036 78 M 3 0.66952 0.66144 19.17831 72.07401
S037 39 F 1 1.18249 2.07166 34.68118 372.15274
S038 65 F 2 1.08391 2.14052 57.32167 747.03432
S039 55 F 3 1.66057 1.43581 68.07515 400.86733
S040 77 M 1 0.75479 3.13004 59.64806 301.56277
S041 43 M 2 1.6676 3.81477 26.93346 799.49045
S042 53 M 3 1.91526 4.18715 66.42135 168.96013
S043 56 F 1 1.24049 0.17052 23.67801 415.26582
S044 49 F 2 1.61559 1.1357 7.23069 224.81842
S045 70 F 3 1.94245 9.47352 65.0603 837.80805
S046 55 M 1 0.44506 2.784 26.45578 757.00623
S047 51 M 2 0.83698 0.35983 54.17259 282.90748
S048 60 M 3 1.32982 7.16798 145.71964 435.42487
;
run;

PROC CONTENTS DATA=WORK.IMPORT; RUN;

data pancreas;
set work.import;
run;

proc freq data=pancreas; 
table Diagnosis; 
run;

title "Diagnosis Based on Gender";
proc sgplot data=pancreas;
vbar sex/ group=diagnosis stat=percent missing;
run;

title "Diagnosis Based on Age";
proc sgplot data=pancreas;
   vbox age / category=diagnosis;
run;

proc sgplot data=pancreas;
   vbox age / category=diagnosis group=sex;
run;


data pancreas_bin;
set pancreas;
if diagnosis in (1,2) then cancer = 0;
else cancer = 1;
age_10 = floor(age / 10) * 10;
run;

data pancreas_bin_chart;
set pancreas;
length cancer $3;
if diagnosis in (1,2) then cancer = "No";
else cancer = "Yes";
age_10 = floor(age / 10) * 10;
run;

proc sgplot data=pancreas_bin_chart;
   vbox age / category=cancer group=sex;
   title 'Pancreatic Cancer Based on Age and Gender';
run;

proc sgplot data=pancreas_bin_chart;
   vbox creatinine / category=cancer group=sex;
   title 'Pancreatic Cancer Based on Creatinine';
run;

proc sgplot data=pancreas_bin_chart;
   vbox lyve1 / category=cancer group=sex;
   title 'Pancreatic Cancer Based on LYVE1';
run;

proc sgplot data=pancreas_bin_chart;
   vbox reg1b / category=cancer group=sex;
   title 'Pancreatic Cancer Based on REG1B';
run;

proc sgplot data=pancreas_bin_chart;
   vbox tff1 / category=cancer group=sex;
   title 'Pancreatic Cancer Based on TFF1';
run;

/* Creating Logistic regression model */
proc genmod descending data=pancreas_bin;
class sex;
model Cancer = age_10 sex creatinine lyve1 reg1b tff1/ dist=bin link=logit;
output out=out p=pred upper=ucl lower=lcl;
*run*;

*locate odds ratio;
proc logistic descending data=pancreas_bin;
class sex;
model Cancer = age_10 sex creatinine lyve1 reg1b tff1/ lackfit influence outroc=classif1;
run;

data pancreas_cancer;
set pancreas_bin;
length cr_levels $6;
if creatinine < 0.2 then cr_levels = "Low";
else if creatinine > 2.75 and sex = "F" then cr_levels = "High";
else if creatinine > 3.20 and sex = "M" then cr_levels = "High";
else cr_levels = "Normal";
run;


/*Creatinine Levels*/
proc sgplot data=pancreas_cancer;
vbar cr_levels;
title "Creatinine Levels";
run;


