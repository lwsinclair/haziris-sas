options obs=100;

/* %hz_gg_put — verbatim from haziris-sas/macros/haziris_google.sas.
   Emits one "name": value JSON pair for a column. type=2 → quoted string
   (or null when missing); otherwise → BEST12.-formatted number (or NaN). */
%macro hz_gg_put(var, type);
    put '  "' "&var." '":'@; 
    
    %if &type. = 2 %then %do; 
      if missing(&var.) then put 'null'@;
      else put '"' &var. +(-1) '"'@;
    %end;
    %else %do;
      if missing(&var.) then put 'NaN';
      else put &var. BEST12.@;
    %end;
%mend;
