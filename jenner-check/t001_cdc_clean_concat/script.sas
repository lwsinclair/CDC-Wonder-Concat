/*********************************************************
Program Name: CDC_Wonder_SASOUT.sas (adapted)
Programmer: Stephen Li
Purpose: Concatenate CDC Wonder mortality data across years
-- Adapted for Jenner: external TAB files replaced with
   inline DATALINES mocks; LIBNAME CDC replaced with WORK.
   Core data-cleaning logic and SET concat are unchanged.
*********************************************************/

OPTIONS pageno=1;

/* ---- Mock 2008 data (mimics CDC WONDER tab-delimited output) ---- */
DATA WORK.DATA2008_raw;
  Length State $50 State_Code $3 Notes $50
         Deaths 8 Population 8 Crude_Rate 8;
  Input State $ State_Code $ Notes $ Deaths Population Crude_Rate;
  Datalines;
Alabama AL . 52145 4618989 11.3
Alaska  AK . 3748  686293  5.5
Arizona AZ . 43827 6166318 7.1
California CA . 227876 36756666 6.2
Total   US . 2471984 304059724 8.1
;
RUN;

DATA WORK.DATA2008;
  Set WORK.DATA2008_raw;
  Drop Notes State_Code;
  If Deaths = . then delete;
  If State = "" then State = "Total / Average";
  Year = 2008;
RUN;

/* ---- Mock 2009 data ---- */
DATA WORK.DATA2009_raw;
  Length State $50 State_Code $3 Notes $50
         Deaths 8 Population 8 Crude_Rate 8;
  Input State $ State_Code $ Notes $ Deaths Population Crude_Rate;
  Datalines;
Alabama AL . 53012 4708708 11.3
Alaska  AK . 3821  698473  5.5
Arizona AZ . 45203 6324865 7.1
California CA . 232100 36961664 6.3
Total   US . 2437163 306771529 7.9
;
RUN;

DATA WORK.DATA2009;
  Set WORK.DATA2009_raw;
  Drop Notes State_Code;
  If Deaths = . then delete;
  If State = "" then State = "Total / Average";
  Year = 2009;
RUN;

/* ---- Mock 2010 data ---- */
DATA WORK.DATA2010_raw;
  Length State $50 State_Code $3 Notes $50
         Deaths 8 Population 8 Crude_Rate 8;
  Input State $ State_Code $ Notes $ Deaths Population Crude_Rate;
  Datalines;
Alabama AL . 53742 4779736 11.2
Alaska  AK . 3895  710231  5.5
Arizona AZ . 47021 6392017 7.4
California CA . 234350 37253956 6.3
Total   US . 2468435 308745538 8.0
;
RUN;

DATA WORK.DATA2010;
  Set WORK.DATA2010_raw;
  Drop Notes State_Code;
  If Deaths = . then delete;
  If State = "" then State = "Total / Average";
  Year = 2010;
RUN;

/* ---- Concatenate all years ---- */
Data WORK.ALL;
  Set WORK.DATA2008
      WORK.DATA2009
      WORK.DATA2010;
Run;

/* ---- Summarize the combined dataset ---- */
PROC MEANS Data=WORK.ALL N Mean Min Max;
  Var Deaths Population Crude_Rate;
  Class Year;
  Title "CDC Wonder Mortality Data - Summary by Year";
RUN;

PROC PRINT Data=WORK.ALL(Obs=15);
  Title "CDC Wonder Mortality Data - First 15 Rows";
RUN;
