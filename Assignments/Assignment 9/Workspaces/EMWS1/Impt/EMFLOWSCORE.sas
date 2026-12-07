*;
*MEAN-MAX-MIN-MEDIAN-MIDRANGE AND ROBUST ESTIMATES;
*;
format IMP_TotalCharges BEST12.0;
label IMP_TotalCharges = 'Imputed TotalCharges';
length IMP_TotalCharges 8;
IMP_TotalCharges = TotalCharges;
if missing(TotalCharges) then IMP_TotalCharges = 2268.5691386;
