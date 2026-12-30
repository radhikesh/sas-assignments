DATA simulated (drop=x);
CALL streaminit(123); 
    DO i=1 to 1000;	/* simulate 1000 customers */
      DO t=1 to 12;	/* t represent period */
      x=rand('BERNOULLI',rand('BETA',0.6681,3.8061));	/* here we use the               
                                                      theta we got */
      IF x=1 THEN leave;
      END;
      OUTPUT;
    END;
RUN;

PROC sql;  /* count how many customers leave in each period */
create table sumtable as
select t as period, count(i) as lost from simulated
group by t;
QUIT;
DATA sumtable2;
  set sumtable;
  retain remain 1000;
  remain = remain - lost;
RUN;
PROC sgplot data=sumtable2;
  scatter x = period y = remain;
  title "Survival Behaviour of Customers";
RUN;

