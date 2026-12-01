/* Stand-in rows with the same variable names as Program1.sas (SC_Final). */
/* Store A has many sales rows, store B has few, at similar distances.      */
data SC_Final;
  length Store_Postcode $ 8;
  do i = 1 to 60; Store_Postcode = 'N1 1AA'; distance = 3 + mod(i, 5); output; end;
  do i = 1 to 12; Store_Postcode = 'E8 2BB'; distance = 4 + mod(i, 5); output; end;
  drop i;
run;

/* What the bar in "AVG Distance Travelled" draws today: vbar ... response=distance */
/* The default STAT= for VBAR with RESPONSE= is SUM. */
proc means data=SC_Final noprint nway;
  class Store_Postcode;
  var distance;
  output out=bar_now(drop=_type_ _freq_) sum=Bar_Height_Now;
run;

/* What the title says: the average distance per store. */
proc means data=SC_Final noprint nway;
  class Store_Postcode;
  var distance;
  output out=bar_avg(drop=_type_ _freq_) mean=Bar_Height_With_STAT_MEAN;
run;

data compare;
  merge bar_now bar_avg;
  by Store_Postcode;
run;

proc print data=compare noobs; run;

/* The chart statement as written, and with the one-word fix. */
proc sgplot data=SC_Final;
  title 'AVG Distance Travelled By Customers To Different Stores (as written)';
  vbar Store_Postcode / response=distance;
run;

proc sgplot data=SC_Final;
  title 'AVG Distance Travelled By Customers To Different Stores (stat=mean)';
  vbar Store_Postcode / response=distance stat=mean;
run;
