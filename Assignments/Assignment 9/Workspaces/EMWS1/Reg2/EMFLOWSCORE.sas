*************************************;
*** begin scoring code for regression;
*************************************;

length _WARN_ $4;
label _WARN_ = 'Warnings' ;

length I_Churn $ 3;
label I_Churn = 'Into: Churn' ;
*** Target Values;
array REG2DRF [2] $3 _temporary_ ('YES' 'NO' );
label U_Churn = 'Unnormalized Into: Churn' ;
format U_Churn $3.;
length U_Churn $ 3;
*** Unnormalized target values;
array REG2DRU[2] $ 3 _temporary_ ('Yes'  'No ' );

*** Generate dummy variables for Churn ;
drop _Y ;
label F_Churn = 'From: Churn' ;
length F_Churn $ 3;
F_Churn = put( Churn , $3. );
%DMNORMIP( F_Churn )
if missing( Churn ) then do;
   _Y = .;
end;
else do;
   if F_Churn = 'NO'  then do;
      _Y = 1;
   end;
   else if F_Churn = 'YES'  then do;
      _Y = 0;
   end;
   else do;
      _Y = .;
   end;
end;

drop _DM_BAD;
_DM_BAD=0;

*** Check IMP_TotalCharges for missing values ;
if missing( IMP_TotalCharges ) then do;
   substr(_warn_,1,1) = 'M';
   _DM_BAD = 1;
end;

*** Check tenure for missing values ;
if missing( tenure ) then do;
   substr(_warn_,1,1) = 'M';
   _DM_BAD = 1;
end;

*** Generate dummy variables for Contract ;
drop _1_0 _1_1 ;
if missing( Contract ) then do;
   _1_0 = .;
   _1_1 = .;
   substr(_warn_,1,1) = 'M';
   _DM_BAD = 1;
end;
else do;
   length _dm14 $ 14; drop _dm14 ;
   _dm14 = put( Contract , $14. );
   %DMNORMIP( _dm14 )
   if _dm14 = 'MONTH-TO-MONTH'  then do;
      _1_0 = 1;
      _1_1 = 0;
   end;
   else if _dm14 = 'TWO YEAR'  then do;
      _1_0 = -1;
      _1_1 = -1;
   end;
   else if _dm14 = 'ONE YEAR'  then do;
      _1_0 = 0;
      _1_1 = 1;
   end;
   else do;
      _1_0 = .;
      _1_1 = .;
      substr(_warn_,2,1) = 'U';
      _DM_BAD = 1;
   end;
end;

*** Generate dummy variables for InternetService ;
drop _4_0 _4_1 ;
if missing( InternetService ) then do;
   _4_0 = .;
   _4_1 = .;
   substr(_warn_,1,1) = 'M';
   _DM_BAD = 1;
end;
else do;
   length _dm11 $ 11; drop _dm11 ;
   _dm11 = put( InternetService , $11. );
   %DMNORMIP( _dm11 )
   if _dm11 = 'FIBER OPTIC'  then do;
      _4_0 = 0;
      _4_1 = 1;
   end;
   else if _dm11 = 'DSL'  then do;
      _4_0 = 1;
      _4_1 = 0;
   end;
   else if _dm11 = 'NO'  then do;
      _4_0 = -1;
      _4_1 = -1;
   end;
   else do;
      _4_0 = .;
      _4_1 = .;
      substr(_warn_,2,1) = 'U';
      _DM_BAD = 1;
   end;
end;

*** Generate dummy variables for MultipleLines ;
drop _5_0 _5_1 ;
if missing( MultipleLines ) then do;
   _5_0 = .;
   _5_1 = .;
   substr(_warn_,1,1) = 'M';
   _DM_BAD = 1;
end;
else do;
   length _dm16 $ 16; drop _dm16 ;
   _dm16 = put( MultipleLines , $16. );
   %DMNORMIP( _dm16 )
   if _dm16 = 'NO'  then do;
      _5_0 = 1;
      _5_1 = 0;
   end;
   else if _dm16 = 'YES'  then do;
      _5_0 = -1;
      _5_1 = -1;
   end;
   else if _dm16 = 'NO PHONE SERVICE'  then do;
      _5_0 = 0;
      _5_1 = 1;
   end;
   else do;
      _5_0 = .;
      _5_1 = .;
      substr(_warn_,2,1) = 'U';
      _DM_BAD = 1;
   end;
end;

*** Generate dummy variables for OnlineSecurity ;
drop _7_0 _7_1 ;
if missing( OnlineSecurity ) then do;
   _7_0 = .;
   _7_1 = .;
   substr(_warn_,1,1) = 'M';
   _DM_BAD = 1;
end;
else do;
   length _dm19 $ 19; drop _dm19 ;
   _dm19 = put( OnlineSecurity , $19. );
   %DMNORMIP( _dm19 )
   if _dm19 = 'NO'  then do;
      _7_0 = 1;
      _7_1 = 0;
   end;
   else if _dm19 = 'YES'  then do;
      _7_0 = -1;
      _7_1 = -1;
   end;
   else if _dm19 = 'NO INTERNET SERVICE'  then do;
      _7_0 = 0;
      _7_1 = 1;
   end;
   else do;
      _7_0 = .;
      _7_1 = .;
      substr(_warn_,2,1) = 'U';
      _DM_BAD = 1;
   end;
end;

*** Generate dummy variables for PaperlessBilling ;
drop _8_0 ;
if missing( PaperlessBilling ) then do;
   _8_0 = .;
   substr(_warn_,1,1) = 'M';
   _DM_BAD = 1;
end;
else do;
   length _dm3 $ 3; drop _dm3 ;
   _dm3 = put( PaperlessBilling , $3. );
   %DMNORMIP( _dm3 )
   if _dm3 = 'YES'  then do;
      _8_0 = -1;
   end;
   else if _dm3 = 'NO'  then do;
      _8_0 = 1;
   end;
   else do;
      _8_0 = .;
      substr(_warn_,2,1) = 'U';
      _DM_BAD = 1;
   end;
end;

*** Generate dummy variables for PaymentMethod ;
drop _10_0 _10_1 _10_2 ;
if missing( PaymentMethod ) then do;
   _10_0 = .;
   _10_1 = .;
   _10_2 = .;
   substr(_warn_,1,1) = 'M';
   _DM_BAD = 1;
end;
else do;
   length _dm25 $ 25; drop _dm25 ;
   _dm25 = put( PaymentMethod , $25. );
   %DMNORMIP( _dm25 )
   if _dm25 = 'ELECTRONIC CHECK'  then do;
      _10_0 = 0;
      _10_1 = 0;
      _10_2 = 1;
   end;
   else if _dm25 = 'MAILED CHECK'  then do;
      _10_0 = -1;
      _10_1 = -1;
      _10_2 = -1;
   end;
   else if _dm25 = 'BANK TRANSFER (AUTOMATIC)'  then do;
      _10_0 = 1;
      _10_1 = 0;
      _10_2 = 0;
   end;
   else if _dm25 = 'CREDIT CARD (AUTOMATIC)'  then do;
      _10_0 = 0;
      _10_1 = 1;
      _10_2 = 0;
   end;
   else do;
      _10_0 = .;
      _10_1 = .;
      _10_2 = .;
      substr(_warn_,2,1) = 'U';
      _DM_BAD = 1;
   end;
end;

*** Generate dummy variables for SeniorCitizen ;
drop _12_0 ;
if missing( SeniorCitizen ) then do;
   _12_0 = .;
   substr(_warn_,1,1) = 'M';
   _DM_BAD = 1;
end;
else do;
   length _dm12 $ 12; drop _dm12 ;
   _dm12 = put( SeniorCitizen , BEST12. );
   %DMNORMIP( _dm12 )
   if _dm12 = '0'  then do;
      _12_0 = 1;
   end;
   else if _dm12 = '1'  then do;
      _12_0 = -1;
   end;
   else do;
      _12_0 = .;
      substr(_warn_,2,1) = 'U';
      _DM_BAD = 1;
   end;
end;

*** Generate dummy variables for StreamingTV ;
drop _14_0 _14_1 ;
if missing( StreamingTV ) then do;
   _14_0 = .;
   _14_1 = .;
   substr(_warn_,1,1) = 'M';
   _DM_BAD = 1;
end;
else do;
   length _dm19 $ 19; drop _dm19 ;
   _dm19 = put( StreamingTV , $19. );
   %DMNORMIP( _dm19 )
   if _dm19 = 'NO'  then do;
      _14_0 = 1;
      _14_1 = 0;
   end;
   else if _dm19 = 'YES'  then do;
      _14_0 = -1;
      _14_1 = -1;
   end;
   else if _dm19 = 'NO INTERNET SERVICE'  then do;
      _14_0 = 0;
      _14_1 = 1;
   end;
   else do;
      _14_0 = .;
      _14_1 = .;
      substr(_warn_,2,1) = 'U';
      _DM_BAD = 1;
   end;
end;

*** Generate dummy variables for TechSupport ;
drop _15_0 _15_1 ;
if missing( TechSupport ) then do;
   _15_0 = .;
   _15_1 = .;
   substr(_warn_,1,1) = 'M';
   _DM_BAD = 1;
end;
else do;
   length _dm19 $ 19; drop _dm19 ;
   _dm19 = put( TechSupport , $19. );
   %DMNORMIP( _dm19 )
   if _dm19 = 'NO'  then do;
      _15_0 = 1;
      _15_1 = 0;
   end;
   else if _dm19 = 'YES'  then do;
      _15_0 = -1;
      _15_1 = -1;
   end;
   else if _dm19 = 'NO INTERNET SERVICE'  then do;
      _15_0 = 0;
      _15_1 = 1;
   end;
   else do;
      _15_0 = .;
      _15_1 = .;
      substr(_warn_,2,1) = 'U';
      _DM_BAD = 1;
   end;
end;

*** If missing inputs, use averages;
if _DM_BAD > 0 then do;
   _P0 = 0.2651653479;
   _P1 = 0.7348346521;
   goto REG2DR1;
end;

*** Compute Linear Predictor;
drop _TEMP;
drop _LP0;
_LP0 = 0;

***  Effect: Contract ;
_TEMP = 1;
_LP0 = _LP0 + (    0.61972342410328) * _TEMP * _1_0;
_LP0 = _LP0 + (    0.06950883546114) * _TEMP * _1_1;

***  Effect: IMP_TotalCharges ;
_TEMP = IMP_TotalCharges ;
_LP0 = _LP0 + (    0.00027078715696 * _TEMP);

***  Effect: InternetService ;
_TEMP = 1;
_LP0 = _LP0 + (   -0.06776138937672) * _TEMP * _4_0;
_LP0 = _LP0 + (    0.71069903850108) * _TEMP * _4_1;

***  Effect: MultipleLines ;
_TEMP = 1;
_LP0 = _LP0 + (   -0.29499448315231) * _TEMP * _5_0;
_LP0 = _LP0 + (    0.29011035796075) * _TEMP * _5_1;

***  Effect: OnlineSecurity ;
_TEMP = 1;
_LP0 = _LP0 + (    0.22837233773512) * _TEMP * _7_0;
_LP0 = _LP0 + (                   0) * _TEMP * _7_1;

***  Effect: PaperlessBilling ;
_TEMP = 1;
_LP0 = _LP0 + (   -0.16040523050112) * _TEMP * _8_0;

***  Effect: PaymentMethod ;
_TEMP = 1;
_LP0 = _LP0 + (   -0.03405984480345) * _TEMP * _10_0;
_LP0 = _LP0 + (   -0.10051273402713) * _TEMP * _10_1;
_LP0 = _LP0 + (    0.28754351648091) * _TEMP * _10_2;

***  Effect: SeniorCitizen ;
_TEMP = 1;
_LP0 = _LP0 + (   -0.11296857262519) * _TEMP * _12_0;

***  Effect: StreamingTV ;
_TEMP = 1;
_LP0 = _LP0 + (   -0.11263885607364) * _TEMP * _14_0;
_LP0 = _LP0 + (                   0) * _TEMP * _14_1;

***  Effect: TechSupport ;
_TEMP = 1;
_LP0 = _LP0 + (    0.16987645312961) * _TEMP * _15_0;
_LP0 = _LP0 + (                   0) * _TEMP * _15_1;

***  Effect: tenure ;
_TEMP = tenure ;
_LP0 = _LP0 + (   -0.05745477411897 * _TEMP);

*** Naive Posterior Probabilities;
drop _MAXP _IY _P0 _P1;
_TEMP =    -0.78002056020637 + _LP0;
if (_TEMP < 0) then do;
   _TEMP = exp(_TEMP);
   _P0 = _TEMP / (1 + _TEMP);
end;
else _P0 = 1 / (1 + exp(-_TEMP));
_P1 = 1.0 - _P0;

REG2DR1:

*** Residuals;
if (_Y = .) then do;
   R_ChurnYes = .;
   R_ChurnNo = .;
end;
else do;
    label R_ChurnYes = 'Residual: Churn=Yes' ;
    label R_ChurnNo = 'Residual: Churn=No' ;
   R_ChurnYes = - _P0;
   R_ChurnNo = - _P1;
   select( _Y );
      when (0)  R_ChurnYes = R_ChurnYes + 1;
      when (1)  R_ChurnNo = R_ChurnNo + 1;
   end;
end;

*** Posterior Probabilities and Predicted Level;
label P_ChurnYes = 'Predicted: Churn=Yes' ;
label P_ChurnNo = 'Predicted: Churn=No' ;
P_ChurnYes = _P0;
_MAXP = _P0;
_IY = 1;
P_ChurnNo = _P1;
if (_P1 >  _MAXP + 1E-8) then do;
   _MAXP = _P1;
   _IY = 2;
end;
I_Churn = REG2DRF[_IY];
U_Churn = REG2DRU[_IY];

*************************************;
***** end scoring code for regression;
*************************************;
