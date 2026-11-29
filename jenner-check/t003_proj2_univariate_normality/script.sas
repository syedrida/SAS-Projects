*SAS Project 2
*Name: Rida Syed
*Date: 02/14/2023;

*Problem 1;

data glucose;
input ID $ Sex $ Age TRT $ Glucose1 Glucose2 Glucose3;
datalines;
BHK104N M 19 N 160 162 174
DGK110P M 18 N 154 151 158
BEL114N M 18 N 150 147 157
CFK118Q M 19 N 143 157 140
CHL126N M 21 N 166 157 142 
BEL129P M 21 N 155 154 138
BHI134N M 24 Y 162 119 116
BFL139Q M 24 Y 127 101 98
CGI145N M 24 Y 151 112 99
AGJ150Q M 18 Y 121 114 128
AFL153Q M 21 Y 142 121 108
DHK154N M 19 Y 162 130 116 
BEK158Q F 22 N 138 139 142
BFK161N F 21 N 141 171 143
AFK164Q F 19 N 153 140 154
DGL168Q F 18 N 124 144 177
AEL169Q F 24 N 160 134 157
DEJ175P F 24 N 139 151 164
CEI179P F 18 Y 161 133 108
CEK181Q F 23 Y 158 97 82
AEJ185N F 18 Y 150 123 109
CHL188P F 20 Y 135 123 107
CFK194Q F 21 Y 141 110 92
BFK196Q F 22 Y 146 135 95
;
run;
proc print data= glucose;
run;
quit;

*Problem3:
Does it appear the assumptions for the tests are met?  
Test the assumptions and put the results in the comments.


*For class = TRT
var = glucose1, glucose2, glucose3

*The assumption is that the treatment and no treatment is normally distributed for all glucose readings;


*Glucose1-->

*Now I want to obtain a QQ plot as a visual for normality
We broke this down by treatment where glucose1 is a quantitative variable;

proc univariate data=glucose;
class TRT;
var glucose1;
histogram glucose1 /normal;
ppplot glucose1/normal; *This ppplot provides us the qqplot;
run;
quit;

*Results= 
For the glucose1 reading, the test for normality concludes that patients with treatment
are  normally distributed with p-values greater than 0.1.

For the glucose1 reading, the test for normality concludes that patients without treatment are normally distributed,
with pvalues greater than 0.1.


Glucose 2-->;


proc univariate data=glucose;
class TRT;
var glucose2;
histogram glucose2 /normal;
ppplot glucose2/normal; *This ppplot provides us the qqplot;
run;
quit;



*Results= 
For the glucose2 reading, the test for normality concludes that patients with treatment
are normally distributed with p-values greater than 0.1.

For the glucose2 reading, the test for normality concludes that patients without treatment 
are normally distributed, with pvalues greater than 0.1.


Glucose 3-->;


proc univariate data=glucose;
class TRT;
var glucose3;
histogram glucose3 /normal;
ppplot glucose3/normal; *This ppplot provides us the qqplot;
run;
quit;



*Results= 
For the glucose3 reading, the test for normality concludes that patients with treatment
are normally distributed with p-values greater than 0.1.

For the glucose3 reading, the test for normality concludes that patients without treatment 
are normally distributed, with pvalues greater than 0.1.

Therefore, the results support the assumption that patients with treatment and wihout treatment are normally distributed 
for all glucose readings;


******************************************************************************************
*For class=sex
var= glucose1, glucose2, glucose3
The assumption is that gender M and F is normally distributed for all glucose readings ;

*For glucose 1 reading;

proc univariate data=glucose;
class sex;
var glucose1;
histogram glucose1 /normal;
ppplot glucose1/normal; *This ppplot provides us the qqplot;
run;
quit;

*Results= 
For the glucose1 reading, the test for normality concludes that the gender male is 
normally distributed with p-values greater than 0.1.

For the glucose1 reading, the test for normality concludes that the gender female is 
normally distributed with p-values greater than 0.1.


*For glucose 2 reading;


proc univariate data=glucose;
class sex;
var glucose2;
histogram glucose2 /normal;
ppplot glucose2/normal; *This ppplot provides us the qqplot;
run;
quit;
*Results= 
For the glucose2 reading, the test for normality concludes that the gender male is 
normally distributed with p-values greater than 0.1.

For the glucose2 reading, the test for normality concludes that the gender female is 
normally distributed with p-values greater than 0.1.


*For glucose 3 reading;

proc univariate data=glucose;
class sex;
var glucose3;
histogram glucose3 /normal;
ppplot glucose3/normal; *This ppplot provides us the qqplot;
run;
quit;

*Results= 
For the glucose3 reading, the test for normality concludes that the gender male is 
normally distributed with p-values greater than 0.1.

For the glucose3 reading, the test for normality concludes that the gender female is 
normally distributed with p-values greater than 0.1.

Therefore, the results support the assumption that  gender M and F is normally distributed 
for all glucose readings;
