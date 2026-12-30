/* Stand-in for the "survival" dataset: customers still active at the start of each year */
libname mydata '.';
data mydata.survival;
input year customers;
datalines;
0 1000
1 631
2 468
3 382
4 326
5 289
6 262
7 241
;
run;

data mydata.s4;
set mydata.survival end = eof;
output;
if eof then do
year =year +1;
customers = 0;
output;
end;
run;
data mydata.s3;
set mydata.s4;
keep year customers lost;
retain HoldCustomers;
Lost = HoldCustomers - Customers;
HoldCustomers = Customers;
if year > 0;
run;
proc print data = mydata.s3;
run;
