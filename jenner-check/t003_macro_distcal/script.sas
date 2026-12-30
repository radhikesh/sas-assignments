%MACRO distcal(dist=);
data distval;
call streaminit(123);
if &dist='Binomial' then
do;
do i =1 to 1000;
x=rand('Binomial',0.2,200);
output;
end;
end;

else if &dist='Normal' then
do;
do i =1 to 1000;
x=rand('Normal',90,8);
output;
end;
end;

else if &dist='Poisson' then
do;
do i =1 to 1000;
x=rand('Poisson',8);
output;
end;
end;

else if &dist='Exponential' then
do;
do i =1 to 1000;
x=rand('Exponential')/8;
output;
end;
end;

else if &dist='Gamma' then
do;
do i =1 to 1000;
x=rand('Gamma',3,8);
output;
end;
end;
run;

proc sgplot data=distval;
histogram x;
title "&dist Distribution";
run;

%MEND distcal;
%distcal(dist='Binomial')
%distcal(dist='Exponential')
%distcal(dist='Normal')
%distcal(dist='Poisson')
%distcal(dist='Gamma')

