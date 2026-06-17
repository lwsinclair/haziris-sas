/* Builds the per-row JSON array body that the haziris Google Chart macros
   feed to google.visualization.arrayToDataTable(). Uses the hz_gg_area
   example data (Year/Sales/Expenses/Profit) and the library's own
   %hz_gg_put column formatter (defined in autoexec.sas). */

data temp;
  input Year $4. Sales Expenses Profit;
datalines;
2014 1000  400 200
2015 1170  460 250
2016  660 1120 300
2017 1030  540 350
;
run;

data _null_;
  file "hz_gg_area_rows.json";
  set temp end=last;

  put '{';
  %hz_gg_put(Year,     2);
  put ",";
  %hz_gg_put(Sales,    1);
  put ",";
  %hz_gg_put(Expenses, 1);
  put ",";
  %hz_gg_put(Profit,   1);
  if last then put '}';
  else        put '},';
run;
