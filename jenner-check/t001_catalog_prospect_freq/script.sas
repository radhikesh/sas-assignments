/* Stand-in for the Catalog.xls "Testing" sheet read by PROC IMPORT in assignment-01.sas */
data work.Catalog;
input CustomerID Money NGIF RFA1 RAMN Order;
datalines;
1 12 1 1 15 0
2 35 3 2 40 1
3 20 2 1 22 1
4 48 5 3 60 1
5 8 1 1 10 0
6 27 2 2 30 0
7 61 6 3 75 1
8 19 4 2 25 1
9 33 2 2 38 0
10 15 1 1 18 0
11 42 3 3 50 1
12 24 2 2 28 1
13 9 1 1 12 0
14 55 7 3 66 1
15 21 2 2 26 0
16 30 3 2 34 1
17 17 1 1 20 0
18 72 8 3 90 1
19 26 4 2 31 1
20 11 2 1 14 0
;
run;

libname mydata '.';
data mydata.catalog;
set work.Catalog;
run;

/* Q2 */
DATA mydata.Catalog_Prospect;
SET mydata.Catalog;
IF (Money =< 20) THEN Prospect = 0; 
IF (Money > 20)THEN Prospect = 1;
Proc Print data = mydata.catalog_prospect; 
RUN;

/* Q6 */
data  mydata.ques6;
set mydata.catalog;
IF NGIF >= 2;
run;
PROC SORT DATA = mydata.ques6;
BY NGIF Money;
run;

proc print data = mydata.ques6(firstobs=1 obs=10);
VAR CustomerID NGIF Money Order;
Title "First 10 Observations";
run;

/* Q7 */
Proc Means data = Mydata.Ques6;
Run;

/* Q8 */
Proc freq data=mydata.catalog;
tables NGIF NGIF*order;
run;
