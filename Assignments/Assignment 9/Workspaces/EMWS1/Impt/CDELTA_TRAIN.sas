if NAME = "TotalCharges" then delete;
else 
if NAME    = "IMP_TotalCharges"  then do;
   ROLE    = "INPUT" ;
   FAMILY  = "" ;
   REPORT  = "N" ;
   LEVEL   = "INTERVAL" ;
   ORDER   = "" ;
end;
