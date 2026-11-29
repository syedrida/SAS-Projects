*SAS Project 3
*Name: Rida Syed
*Date: 02/22/2023;


*Problem 1;
data measurements;
input x1 x2 x3 x4 x5 y ;
datalines; 
 30 66.125 46.75 23.25 40.00 134
 31 65.875 42.00 21.25 36.75 135
 26 62.5 45.5 16.75 29.5 124
 34 62.625 42.5 15.5 38.75 130 
 27 65.25 41.00 18.25 39.00 151 
 21 74.00 43.75 17.75 37.00 280
 24 71.75 43.5 16.5 28.00 175
 32 60.00 43.25 16.25 32.5 120
 40 69.5 44.75 20.00 39.75 190
 38 70.25 37.5 17.00 32.75 195
;
run;

proc print data= measurements; *the proc statements allows SAS to perform a specific processing function;
run;
quit;

*1. Create a scatterplot of y and x2 using PROC PLOT and appropriately comment on the relationship 
and appropriately comment on the relationship.  (10 points);


proc plot data= measurements;
plot y*x2; *the y var goes first;
run;
quit;


*can also do this as; 

title1 "Weight(y) vs Height (x2) for Measurements";
*change the axis labels;
axis1 label= ("Weight(y) in lbs");
axis2 label= ("Height (x2) in cm");
symbol color= red value= dot interpol= spline;

proc gplot data= measurements;
plot y*x2/ vaxis= axis1 haxis= axis2; *the y var goes first;
run;
quit;

*
Analysis of results:
The scatterplot shows that as the height (x2) increases, the weight (y) increases.
Using proc gplot we can see that the plot is shaped as a polynomial curve with 
an eventual increase in weight (y) as height (x2) increases;

**************************************************************************
*2.Use PROC REG to fit an overall regression line for x2 and y.
Report and appropriately interpret the coefficients. (10 points);

proc reg data= measurements;
model y=x2; *y var goes first;
run;
quit;

*
Analysis of results:
Here the p-value is 0.0008 which is less than alpha= 0.1, indicating statistical significance between the variances
of y and x2. 
The R^2 value = 0.7714 indicates that approximately 77% of the weight variable can be explained by the height variable.  
Intercept= -479.81619 indicates that when height=0, the weight would be -479.81619 lbs.
The slope parameter= 9.63079 indicating a positive slope.
The p value for parameter estimates is also statistically significant.
p value for intercept= 0.0048 and p value for x2=0.0008, which is less than alpha=0.1, indicating that as 
height increases, the weight will also increase. 

************************************************************************************************
