data infarction1;
input Vehicle CompoundX CompoundY ;
datalines; 
120.07 114.48 50.54
87.43 100.19 26.74
194.72 104.61 66.58
101.88 121.73 25.68 
74.64 85.03 63.81 
52.14 110.31 5.64 
42.19 151.75 7.33
42.89 75.63 37.69 
112.29 162.72 1.79 
131.27 32.03 53.94
;
run;


*2.2- Conduct an ANOVA test to determine if differences in the effects of infarction volume using the vehicle,
Compound X and Compound Y.  Be sure to state your hypothesis, significance level, decision rule and
conclusion in the comments. Note: In order to do the ANOVA, you will need to modify the data using techniques 
we have covered in class. Likewise, when making this modification, Vehicle is the Control, Compound X is Treatment A 
and Compound Y is Treatment B;

data infarction11;
set infarction1; *we are pulling from the dataset we put in the sas.data library;
Volume= Vehicle;
Type= "Control";
drop Vehicle CompoundX CompoundY;
run;
quit;


data infarction12;
set infarction1; *we are pulling from the dataset we put in the sas.data library;
Volume= CompoundX;
Type= "TrtA";
drop Vehicle CompoundX CompoundY;
run;
quit;

data infarction13;
set infarction1; *we are pulling from the dataset we put in the sas.data library;
Volume= CompoundY;
Type= "TrtB";
drop Vehicle CompoundX CompoundY;
run;
quit;

data Infarctionall;
set Infarction11 Infarction12 Infarction13;
run;
quit;

*This creates a wide data set with the following column headers given in the question;


*Hypothesis:
H0: mu1=mu2=mu3=mu4
HA: mui=/=muj for some i=/=j
alpha= 0.01
ANOVA FOR READING1;


*Volume vs Treatment Type-;

proc glm data= infarctionall;
class Type;*This gives the groupings;
model Volume=Type; 
run;
quit;

*Analysis of results=

P value for F statistic is 0.0004 which is less than alpha, therefore the decision is to reject H0 and 
conclude that there are differences in infarction volume across the different treatment types;

*******************************************************************************************************
3-Conduct a post hoc test to determine where the differences exist in the data using Tukey's HSD procedure;

proc glm data= infarctionall;
class Type;
model Volume=Type;
LSMEANS Type/adjust = Tukey;
run;
quit;


*Notice the p-values in the matrix, and notice the numbering for the individual groups;
*1= Control
2=TRtA
3= TRtB

Control and trtA are not different with a pvalue= 0.8261
Control and trtB are  different with a pvalue=0.0027
trtA and trtB are different with a pvalue=0.0006

