label M_TotalCharges = "Imputation Indicator for TotalCharges";
if missing(TotalCharges) then M_TotalCharges = 1;
else M_TotalCharges= 0;
