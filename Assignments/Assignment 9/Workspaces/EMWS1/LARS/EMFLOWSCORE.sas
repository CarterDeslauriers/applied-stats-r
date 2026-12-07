 
/*-------------------------------------------------*/
/*LARs Score Code*/
/*-------------------------------------------------*/
 
length _warn_ $ 4;
label _warn_ = "Warnings";
length _lars_uname $32;
DROP _lars_uname _P;
_P = 0 ;
_lars_uname = put(CONTRACT ,$14. );
if _lars_uname = ' ' then do; 
substr(_warn_,1,1) = 'M';
  _p = 0.2651653479;
  goto foundmisLARS;
end;
%DMNORMIP( _lars_uname );
if _lars_uname = "MONTH-TO-MONTH"  then 
_P = _P + 0.0640710351 ;
else if _lars_uname ="ONE YEAR"  then 
_P = _P - 0.021964065 ;
_lars_uname = put(DEPENDENTS ,$3. );
if _lars_uname = ' ' then do; 
substr(_warn_,1,1) = 'M';
  _p = 0.2651653479;
  goto foundmisLARS;
end;
%DMNORMIP( _lars_uname );
if _lars_uname = "NO"  then 
_P = _P + 0.0104010369 ;
_lars_uname = put(DEVICEPROTECTION ,$19. );
if _lars_uname = ' ' then do; 
substr(_warn_,1,1) = 'M';
  _p = 0.2651653479;
  goto foundmisLARS;
end;
%DMNORMIP( _lars_uname );
if _lars_uname = "NO"  then 
_P = _P + 0.0143541113 ;
if IMP_TOTALCHARGES  = . then do; 
substr(_warn_,1,1) = 'M';
  _P = 0.2651653479;
  goto foundmisLARS;
end;
_P = _P - 0.0000345095  * IMP_TOTALCHARGES ;
_lars_uname = put(INTERNETSERVICE ,$11. );
if _lars_uname = ' ' then do; 
substr(_warn_,1,1) = 'M';
  _p = 0.2651653479;
  goto foundmisLARS;
end;
%DMNORMIP( _lars_uname );
if _lars_uname = "FIBER OPTIC"  then 
_P = _P + 0.1305626192 ;
if MONTHLYCHARGES  = . then do; 
substr(_warn_,1,1) = 'M';
  _P = 0.2651653479;
  goto foundmisLARS;
end;
_P = _P + 0.0014264946  * MONTHLYCHARGES ;
_lars_uname = put(MULTIPLELINES ,$16. );
if _lars_uname = ' ' then do; 
substr(_warn_,1,1) = 'M';
  _p = 0.2651653479;
  goto foundmisLARS;
end;
%DMNORMIP( _lars_uname );
if _lars_uname = "NO"  then 
_P = _P - 0.042799339 ;
_lars_uname = put(ONLINEBACKUP ,$19. );
if _lars_uname = ' ' then do; 
substr(_warn_,1,1) = 'M';
  _p = 0.2651653479;
  goto foundmisLARS;
end;
%DMNORMIP( _lars_uname );
if _lars_uname = "NO"  then 
_P = _P + 0.0204068883 ;
_lars_uname = put(ONLINESECURITY ,$19. );
if _lars_uname = ' ' then do; 
substr(_warn_,1,1) = 'M';
  _p = 0.2651653479;
  goto foundmisLARS;
end;
%DMNORMIP( _lars_uname );
if _lars_uname = "NO"  then 
_P = _P + 0.0714131402 ;
_lars_uname = put(PAPERLESSBILLING ,$3. );
if _lars_uname = ' ' then do; 
substr(_warn_,1,1) = 'M';
  _p = 0.2651653479;
  goto foundmisLARS;
end;
%DMNORMIP( _lars_uname );
if _lars_uname = "NO"  then 
_P = _P - 0.0363201146 ;
_lars_uname = put(PAYMENTMETHOD ,$25. );
if _lars_uname = ' ' then do; 
substr(_warn_,1,1) = 'M';
  _p = 0.2651653479;
  goto foundmisLARS;
end;
%DMNORMIP( _lars_uname );
if _lars_uname = "ELECTRONIC CHECK"  then 
_P = _P + 0.0779033836 ;
_lars_uname = put(SENIORCITIZEN ,BEST12.0 );
%DMNORMIP( _lars_uname );
if _lars_uname = ' ' then do; 
substr(_warn_,1,1) = 'M';
  _p = 0.2651653479;
  goto foundmisLARS;
end;
if _lars_uname = "0"  then 
_P = _P - 0.0375737587 ;
_lars_uname = put(STREAMINGMOVIES ,$19. );
if _lars_uname = ' ' then do; 
substr(_warn_,1,1) = 'M';
  _p = 0.2651653479;
  goto foundmisLARS;
end;
%DMNORMIP( _lars_uname );
if _lars_uname = "NO"  then 
_P = _P - 0.0156273261 ;
_lars_uname = put(STREAMINGTV ,$19. );
if _lars_uname = ' ' then do; 
substr(_warn_,1,1) = 'M';
  _p = 0.2651653479;
  goto foundmisLARS;
end;
%DMNORMIP( _lars_uname );
if _lars_uname = "NO"  then 
_P = _P - 0.0162890419 ;
_lars_uname = put(TECHSUPPORT ,$19. );
if _lars_uname = ' ' then do; 
substr(_warn_,1,1) = 'M';
  _p = 0.2651653479;
  goto foundmisLARS;
end;
%DMNORMIP( _lars_uname );
if _lars_uname = "NO"  then 
_P = _P + 0.0548408732 ;
if TENURE  = . then do; 
substr(_warn_,1,1) = 'M';
  _P = 0.2651653479;
  goto foundmisLARS;
end;
_P = _P - 0.0022350517  * TENURE ;
_P = _P + 0.2030140584 ;
if ((3.2366189607)+ (-6.759796586)*_P) > 15 then _P = 0; 
else
_P = 1/(1+exp((3.2366189607)+(-6.759796586)*_P)) ;
 foundmisLARS : ;

P_ChurnYes = _P;
label P_ChurnYes = 'Predicted: Churn=Yes';
P_ChurnNo = 1 - _P;
label P_ChurnNo = 'Predicted: Churn=No';
*------------------------------------------------------------*;
*Computing Classification Vars: Churn;
*------------------------------------------------------------*;
length I_Churn $3;
label  I_Churn = 'Into: Churn';
length _format200 $200;
drop _format200;
length F_Churn $3;
label  F_Churn = 'From: Churn';
_format200= PUT( Churn, $3. );
F_Churn=dmnorm(_format200,32); ;
_format200= ' ' ;
length _p_ 8;
_p_= 0 ;
drop _p_ ;
if P_ChurnYes - _p_ > 1E-8 then do ;
   _p_= P_ChurnYes ;
   _format200='YES';
end;
if P_ChurnNo - _p_ > 1E-8 then do ;
   _p_= P_ChurnNo ;
   _format200='NO';
end;
I_Churn=dmnorm(_format200,32); ;
length U_Churn $3;
label U_Churn = 'Unnormalized Into: Churn';
format U_Churn $3.;
if I_Churn='YES' then
U_Churn='YES';
if I_Churn='NO' then
U_Churn='NO';
*------------------------------------------------------------*;
*Computing Residual Vars: Churn;
*------------------------------------------------------------*;
Length R_ChurnYes 8;
Label R_ChurnYes='Residual: Churn=Yes';
Length R_ChurnNo 8;
Label R_ChurnNo='Residual: Churn=No';
if 
 F_Churn ne 'YES'
and F_Churn ne 'NO'
 then do;
R_ChurnYes=.;
R_ChurnNo=.;
end;
else do;
R_ChurnYes= - P_ChurnYes;
R_ChurnNo= - P_ChurnNo;
select(F_Churn);
when('YES')R_ChurnYes= R_ChurnYes+1;
when('NO')R_ChurnNo= R_ChurnNo+1;
otherwise;
end;
end;
