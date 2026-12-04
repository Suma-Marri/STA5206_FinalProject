/* Question 5 Two-way Anova method*/
title "Question 5";
 data AA;
 input Executive Method $ Confidence;
 datalines;
1 Utility 1.3
1 Worry 4.8
1 Comparison 9.2
2 Utility 2.5
2 Worry 6.9
2 Comparison 14.4
3 Utility 7.2
3 Worry 9.1
3 Comparison 16.5
4 Utility 6.8
4 Worry 13.2
4 Comparison 17.6
5 Utility 12.6
5 Worry 13.6
5 Comparison 15.5

;
run;

options nodate nonumber;
proc print; run;
*ANOVA model without detergent and temperature interaction;

proc glm data=aa;
 class Executive Method;
 model Confidence=Method Executive / ss1;
run;
Proc GLM data =AA;
Class Executive Method;
Model Confidence=Executive Method / ss1;
CONTRAST 'Equality of confidence ratings among 1st and 3rd methods' Method 1 0 -1;
CONTRAST 'Equality of confidence ratings among 1st and 2nd methods' Method 1 -1 0;
CONTRAST 'Equality of confidence ratings among 2nd and 3rd methods' Method 0 1 -1;
CONTRAST 'Equality of confidence ratings among 1st and 2nd executives' Executive 1 -1 0 0 0;
CONTRAST 'Equality of confidence ratings among 1st and 3rd executives' Executive 1 0 -1 0 0;
CONTRAST 'Equality of confidence ratings among 1st and 4th executives' Executive 1 0 0 -1 0;
CONTRAST 'Equality of confidence ratings among 1st and 5th executives' Executive 1 0 0 0 -1;
CONTRAST 'Equality of confidence ratings among 2nd and 3rd executives' Executive 0 1 -1 0 0;
CONTRAST 'Equality of confidence ratings among 2nd and 4th executives' Executive 0 1 0 -1 0;
CONTRAST 'Equality of confidence ratings among 2nd and 5th executives' Executive 0 1 0 0 -1;
CONTRAST 'Equality of confidence ratings among 3rd and 4th executives' Executive 0 0 1 -1 0;
CONTRAST 'Equality of confidence ratings among 3rd and 5th executives' Executive 0 0 1 0 -1;
CONTRAST 'Equality of confidence ratings among 4th and 5th executives' Executive 0 0 0 1 -1;
title '2-Way ANOVA For Test';
run;
