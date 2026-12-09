options obs=100; /* cap input rows for the captured run */

/* setup for the bundle: stand-in files and tables for the paths the script reads */
libname SAM1 ".";
%let cur_date = %substr(%sysfunc(putn(%sysfunc(intnx(day, %sysfunc(today()), -1)), date9.)),1,5);

data _null_;
file "./dhaniwallet_&cur_date..csv";
put "mobile_number,wallet_balance";
put "9000000001,120";
put "9000000002,45";
put "9000000003,300";
put "9000000002,45";
run;

data _null_;
file "./kycdata_&cur_date..csv";
put "mobile_number,kyc_status";
put "9000000001,FULL";
put "9000000004,MIN";
put "9000000005,FULL";
run;

data sam1.fullkyc;
length kyc_status $4;
input mobile_number kyc_status $;
datalines;
9000000001 MIN
9000000006 FULL
;
run;

data sam1.dhani_wallet;
input mobile_number wallet_balance;
datalines;
9000000003 10
9000000007 75
;
run;
