LENGTH _UFormat $ 32;
_UFormat = ' ';
LENGTH _WARN_ $4;
LABEL _WARN_ = 'Warnings';
_WARN_ = '    ';
_nInputMiss = 0;
_nInputOutRange = 0;

/******************************************************************************/
/*                    Calculate Standardized Inputs                           */
/******************************************************************************/

_I1 = IMP_TotalCharges;
IF MISSING(IMP_TotalCharges) THEN DO;
    _I1 = 2283.27743298659; /* impute average value */
    _nInputMiss = 1;
END;
_I1 = 2 * ( _I1 - 18.8 ) / 8666 - 1;

_I2 = MonthlyCharges;
IF MISSING(MonthlyCharges) THEN DO;
    _I2 = 64.7616924605991; /* impute average value */
    _nInputMiss = 1;
END;
_I2 = 2 * ( _I2 - 18.25 ) / 100.5 - 1;

_I3 = tenure;
IF MISSING(tenure) THEN DO;
    _I3 = 32.3711486582422; /* impute average value */
    _nInputMiss = 1;
END;
_I3 = 2 * ( _I3 ) / 72 - 1;

_I4_1 = 0;
IF MISSING(SeniorCitizen) THEN _nInputMiss = 1;
ELSE DO;
    _UFormat = LEFT(UPCASE(PUT( SeniorCitizen, BEST. )));
    SELECT ( _UFormat );
        WHEN ( "0" ) ;
        WHEN ( "1" ) _I4_1 = 1;
        OTHERWISE _nInputOutRange = 1;
    END;
END;

_I5_0 = 0;
_I5_1 = 0;
_I5_2 = 0;
IF MISSING(Contract) THEN DO;
    _I5_0 = 1; /* impute most frequent level */
    _nInputMiss = 1;
END;
ELSE DO;
    _UFormat = LEFT(UPCASE( Contract ));
    SELECT ( _UFormat );
        WHEN ( "MONTH-TO-MONTH" ) _I5_0 = 1;
        WHEN ( "ONE YEAR" ) _I5_1 = 1;
        WHEN ( "TWO YEAR" ) _I5_2 = 1;
        OTHERWISE DO;
            _I5_0 = 1; /* impute most frequent level */
            _nInputOutRange = 1;
        END;
    END;
END;

_I6_1 = 0;
IF MISSING(Dependents) THEN _nInputMiss = 1;
ELSE DO;
    _UFormat = LEFT(UPCASE( Dependents ));
    SELECT ( _UFormat );
        WHEN ( "NO" ) ;
        WHEN ( "YES" ) _I6_1 = 1;
        OTHERWISE _nInputOutRange = 1;
    END;
END;

_I7_0 = 0;
_I7_1 = 0;
_I7_2 = 0;
IF MISSING(DeviceProtection) THEN DO;
    _I7_0 = 1; /* impute most frequent level */
    _nInputMiss = 1;
END;
ELSE DO;
    _UFormat = LEFT(UPCASE( DeviceProtection ));
    SELECT ( _UFormat );
        WHEN ( "NO" ) _I7_0 = 1;
        WHEN ( "NO INTERNET SERVICE" ) _I7_1 = 1;
        WHEN ( "YES" ) _I7_2 = 1;
        OTHERWISE DO;
            _I7_0 = 1; /* impute most frequent level */
            _nInputOutRange = 1;
        END;
    END;
END;

_I8_0 = 0;
_I8_1 = 0;
_I8_2 = 0;
IF MISSING(InternetService) THEN DO;
    _I8_1 = 1; /* impute most frequent level */
    _nInputMiss = 1;
END;
ELSE DO;
    _UFormat = LEFT(UPCASE( InternetService ));
    SELECT ( _UFormat );
        WHEN ( "DSL" ) _I8_0 = 1;
        WHEN ( "FIBER OPTIC" ) _I8_1 = 1;
        WHEN ( "NO" ) _I8_2 = 1;
        OTHERWISE DO;
            _I8_1 = 1; /* impute most frequent level */
            _nInputOutRange = 1;
        END;
    END;
END;

_I9_0 = 0;
_I9_1 = 0;
_I9_2 = 0;
IF MISSING(MultipleLines) THEN DO;
    _I9_0 = 1; /* impute most frequent level */
    _nInputMiss = 1;
END;
ELSE DO;
    _UFormat = LEFT(UPCASE( MultipleLines ));
    SELECT ( _UFormat );
        WHEN ( "NO" ) _I9_0 = 1;
        WHEN ( "NO PHONE SERVICE" ) _I9_1 = 1;
        WHEN ( "YES" ) _I9_2 = 1;
        OTHERWISE DO;
            _I9_0 = 1; /* impute most frequent level */
            _nInputOutRange = 1;
        END;
    END;
END;

_I10_0 = 0;
_I10_1 = 0;
_I10_2 = 0;
IF MISSING(OnlineBackup) THEN DO;
    _I10_0 = 1; /* impute most frequent level */
    _nInputMiss = 1;
END;
ELSE DO;
    _UFormat = LEFT(UPCASE( OnlineBackup ));
    SELECT ( _UFormat );
        WHEN ( "NO" ) _I10_0 = 1;
        WHEN ( "NO INTERNET SERVICE" ) _I10_1 = 1;
        WHEN ( "YES" ) _I10_2 = 1;
        OTHERWISE DO;
            _I10_0 = 1; /* impute most frequent level */
            _nInputOutRange = 1;
        END;
    END;
END;

_I11_0 = 0;
_I11_1 = 0;
_I11_2 = 0;
IF MISSING(OnlineSecurity) THEN DO;
    _I11_0 = 1; /* impute most frequent level */
    _nInputMiss = 1;
END;
ELSE DO;
    _UFormat = LEFT(UPCASE( OnlineSecurity ));
    SELECT ( _UFormat );
        WHEN ( "NO" ) _I11_0 = 1;
        WHEN ( "NO INTERNET SERVICE" ) _I11_1 = 1;
        WHEN ( "YES" ) _I11_2 = 1;
        OTHERWISE DO;
            _I11_0 = 1; /* impute most frequent level */
            _nInputOutRange = 1;
        END;
    END;
END;

_I12_1 = 0;
IF MISSING(PaperlessBilling) THEN DO;
    _I12_1 = 1; /* impute most frequent level */
    _nInputMiss = 1;
END;
ELSE DO;
    _UFormat = LEFT(UPCASE( PaperlessBilling ));
    SELECT ( _UFormat );
        WHEN ( "NO" ) ;
        WHEN ( "YES" ) _I12_1 = 1;
        OTHERWISE DO;
            _I12_1 = 1; /* impute most frequent level */
            _nInputOutRange = 1;
        END;
    END;
END;

_I13_1 = 0;
IF MISSING(Partner) THEN _nInputMiss = 1;
ELSE DO;
    _UFormat = LEFT(UPCASE( Partner ));
    SELECT ( _UFormat );
        WHEN ( "NO" ) ;
        WHEN ( "YES" ) _I13_1 = 1;
        OTHERWISE _nInputOutRange = 1;
    END;
END;

_I14_0 = 0;
_I14_1 = 0;
_I14_2 = 0;
_I14_3 = 0;
IF MISSING(PaymentMethod) THEN DO;
    _I14_2 = 1; /* impute most frequent level */
    _nInputMiss = 1;
END;
ELSE DO;
    _UFormat = LEFT(UPCASE( PaymentMethod ));
    SELECT ( _UFormat );
        WHEN ( "BANK TRANSFER (AUTOMATIC)" ) _I14_0 = 1;
        WHEN ( "CREDIT CARD (AUTOMATIC)" ) _I14_1 = 1;
        WHEN ( "ELECTRONIC CHECK" ) _I14_2 = 1;
        WHEN ( "MAILED CHECK" ) _I14_3 = 1;
        OTHERWISE DO;
            _I14_2 = 1; /* impute most frequent level */
            _nInputOutRange = 1;
        END;
    END;
END;

_I15_1 = 0;
IF MISSING(PhoneService) THEN DO;
    _I15_1 = 1; /* impute most frequent level */
    _nInputMiss = 1;
END;
ELSE DO;
    _UFormat = LEFT(UPCASE( PhoneService ));
    SELECT ( _UFormat );
        WHEN ( "NO" ) ;
        WHEN ( "YES" ) _I15_1 = 1;
        OTHERWISE DO;
            _I15_1 = 1; /* impute most frequent level */
            _nInputOutRange = 1;
        END;
    END;
END;

_I16_0 = 0;
_I16_1 = 0;
_I16_2 = 0;
IF MISSING(StreamingMovies) THEN DO;
    _I16_0 = 1; /* impute most frequent level */
    _nInputMiss = 1;
END;
ELSE DO;
    _UFormat = LEFT(UPCASE( StreamingMovies ));
    SELECT ( _UFormat );
        WHEN ( "NO" ) _I16_0 = 1;
        WHEN ( "NO INTERNET SERVICE" ) _I16_1 = 1;
        WHEN ( "YES" ) _I16_2 = 1;
        OTHERWISE DO;
            _I16_0 = 1; /* impute most frequent level */
            _nInputOutRange = 1;
        END;
    END;
END;

_I17_0 = 0;
_I17_1 = 0;
_I17_2 = 0;
IF MISSING(StreamingTV) THEN DO;
    _I17_0 = 1; /* impute most frequent level */
    _nInputMiss = 1;
END;
ELSE DO;
    _UFormat = LEFT(UPCASE( StreamingTV ));
    SELECT ( _UFormat );
        WHEN ( "NO" ) _I17_0 = 1;
        WHEN ( "NO INTERNET SERVICE" ) _I17_1 = 1;
        WHEN ( "YES" ) _I17_2 = 1;
        OTHERWISE DO;
            _I17_0 = 1; /* impute most frequent level */
            _nInputOutRange = 1;
        END;
    END;
END;

_I18_0 = 0;
_I18_1 = 0;
_I18_2 = 0;
IF MISSING(TechSupport) THEN DO;
    _I18_0 = 1; /* impute most frequent level */
    _nInputMiss = 1;
END;
ELSE DO;
    _UFormat = LEFT(UPCASE( TechSupport ));
    SELECT ( _UFormat );
        WHEN ( "NO" ) _I18_0 = 1;
        WHEN ( "NO INTERNET SERVICE" ) _I18_1 = 1;
        WHEN ( "YES" ) _I18_2 = 1;
        OTHERWISE DO;
            _I18_0 = 1; /* impute most frequent level */
            _nInputOutRange = 1;
        END;
    END;
END;

_I19_1 = 0;
IF MISSING(gender) THEN DO;
    _I19_1 = 1; /* impute most frequent level */
    _nInputMiss = 1;
END;
ELSE DO;
    _UFormat = LEFT(UPCASE( gender ));
    SELECT ( _UFormat );
        WHEN ( "FEMALE" ) ;
        WHEN ( "MALE" ) _I19_1 = 1;
        OTHERWISE DO;
            _I19_1 = 1; /* impute most frequent level */
            _nInputOutRange = 1;
        END;
    END;
END;

/******************************************************************************/
/*                              Set _WARN_ Value                              */
/******************************************************************************/
IF ( _nInputMiss GT 0) THEN DO;
    SUBSTR( _WARN_, 1, 1) = 'M';
END;
IF ( _nInputOutRange GT 0) THEN DO;
    SUBSTR( _WARN_, 2, 1) = 'U';
END;

/******************************************************************************/
/*                   Calculate Output of Hidden Layer 1                       */
/******************************************************************************/

_H1 = -0.52674732870981
    + 0.53883525893695 * _I1
    + 0.18648282523763 * _I2
    - 1.91432710238913 * _I3
    + 0.08745664161457 * _I4_1
    + 0.29702378981015 * _I5_0
    - 0.20687142755492 * _I5_1
    - 0.6251633406293 * _I5_2
    + 0.18401699177793 * _I6_1
    - 0.26013497176515 * _I7_0
    - 0.16504157378242 * _I7_1
    - 0.13891240673382 * _I7_2
    - 0.12447781482386 * _I8_0
    - 0.2608562228595 * _I8_1
    - 0.13518240982502 * _I8_2
    - 0.07251676169244 * _I9_0
    - 0.37991044721387 * _I9_1
    - 0.10842449347296 * _I9_2
    - 0.09655199194371 * _I10_0
    - 0.13719730987844 * _I10_1
    - 0.28905590339606 * _I10_2
    - 0.07522677428476 * _I11_0
    - 0.13194129022764 * _I11_1
    - 0.32646931430115 * _I11_2
    + 0.03161548903531 * _I12_1
    - 0.06210867565024 * _I13_1
    - 0.07993786360561 * _I14_0
    - 0.2510827189838 * _I14_1
    - 0.21929771168712 * _I14_2
    + 0.03465409526018 * _I14_3
    - 0.17890243124317 * _I15_1
    - 0.17928524119761 * _I16_0
    - 0.13001312965181 * _I16_1
    - 0.23024409520181 * _I16_2
    - 0.18873655813598 * _I17_0
    - 0.15325828949733 * _I17_1
    - 0.21839163708621 * _I17_2
    - 0.13247332963084 * _I18_0
    - 0.16447444863498 * _I18_1
    - 0.28575452533373 * _I18_2
    - 0.09943934759088 * _I19_1;
IF ( _H1 GE 0 ) THEN DO;
    _H1 = EXP( -2 * _H1 );
    _H1 = ( 1 - _H1 ) / ( 1 + _H1 );
END;
ELSE DO;
    _H1 = EXP( 2 * _H1 );
    _H1 = ( _H1 - 1 ) / ( _H1 + 1 );
END;

_H2 = 0.27269458000679
    - 0.37393603916886 * _I1
    - 0.25941359535405 * _I2
    + 0.62526175885137 * _I3
    - 0.00202265440395 * _I4_1
    - 0.20462662330174 * _I5_0
    + 0.20892072095624 * _I5_1
    + 0.29252075115038 * _I5_2
    + 0.31282151458404 * _I6_1
    - 0.02664681492816 * _I7_0
    + 0.18458481365908 * _I7_1
    + 0.10555165008213 * _I7_2
    + 0.63333863663479 * _I8_0
    - 0.53578534409903 * _I8_1
    + 0.19714493143079 * _I8_2
    + 0.50121708020176 * _I9_0
    - 0.39030324217518 * _I9_1
    + 0.18492914346156 * _I9_2
    + 0.05361590848458 * _I10_0
    + 0.21144520599806 * _I10_1
    + 0.05272567182708 * _I10_2
    - 0.05878158698298 * _I11_0
    + 0.20945329999917 * _I11_1
    + 0.10681069547492 * _I11_2
    - 0.30441452387528 * _I12_1
    - 0.10822937198875 * _I13_1
    - 0.03111626321667 * _I14_0
    + 0.04967847014385 * _I14_1
    - 0.14263772844362 * _I14_2
    + 0.39510185442426 * _I14_3
    + 0.68163177287446 * _I15_1
    + 0.09887861019724 * _I16_0
    + 0.18386002372271 * _I16_1
    - 0.02152015834711 * _I16_2
    + 0.12832295033685 * _I17_0
    + 0.2142725238018 * _I17_1
    - 0.0025621172345 * _I17_2
    - 0.04139231873019 * _I18_0
    + 0.21081501706483 * _I18_1
    + 0.10404050187496 * _I18_2
    - 0.06276902183196 * _I19_1;
IF ( _H2 GE 0 ) THEN DO;
    _H2 = EXP( -2 * _H2 );
    _H2 = ( 1 - _H2 ) / ( 1 + _H2 );
END;
ELSE DO;
    _H2 = EXP( 2 * _H2 );
    _H2 = ( _H2 - 1 ) / ( _H2 + 1 );
END;

_H3 = -0.04996293071357
    + 0.26806193085645 * _I1
    - 0.1834778736393 * _I2
    + 0.60665990170286 * _I3
    - 0.20511645893166 * _I4_1
    - 0.58283848865092 * _I5_0
    - 0.22357476046995 * _I5_1
    + 0.78426519005249 * _I5_2
    + 0.3209399969148 * _I6_1
    - 0.08616378097505 * _I7_0
    + 0.10508211512336 * _I7_1
    - 0.07044357793408 * _I7_2
    + 0.05123490444019 * _I8_0
    - 0.19120538292573 * _I8_1
    + 0.07587108870231 * _I8_2
    + 0.00782853510941 * _I9_0
    + 0.0399942632445 * _I9_1
    - 0.16551053739116 * _I9_2
    + 0.04948045178718 * _I10_0
    + 0.08960697366642 * _I10_1
    - 0.20288801709805 * _I10_2
    - 0.18105746278433 * _I11_0
    + 0.10420264740851 * _I11_1
    + 0.01128107482907 * _I11_2
    - 0.1101652993384 * _I12_1
    - 0.32507059490503 * _I13_1
    + 0.16357663858595 * _I14_0
    - 0.01365532314068 * _I14_1
    - 0.69610371922028 * _I14_2
    + 0.49287393478544 * _I14_3
    - 0.13976373000164 * _I15_1
    + 0.19217707647806 * _I16_0
    + 0.06761398322825 * _I16_1
    - 0.37258724865695 * _I16_2
    + 0.00321697729299 * _I17_0
    + 0.06243232170746 * _I17_1
    - 0.15856017464917 * _I17_2
    - 0.19342665965522 * _I18_0
    + 0.06655234169432 * _I18_1
    + 0.06520402247044 * _I18_2
    - 0.09706060011161 * _I19_1;
IF ( _H3 GE 0 ) THEN DO;
    _H3 = EXP( -2 * _H3 );
    _H3 = ( 1 - _H3 ) / ( 1 + _H3 );
END;
ELSE DO;
    _H3 = EXP( 2 * _H3 );
    _H3 = ( _H3 - 1 ) / ( _H3 + 1 );
END;

/******************************************************************************/
/*                   Calculate Output of Hidden Layer 2                       */
/******************************************************************************/

_H4 = 0.24528586618005
    + 1.09822650765164 * _H1
    - 0.46859032126613 * _H2
    - 0.5354955733719 * _H3;
IF ( _H4 GE 0 ) THEN DO;
    _H4 = EXP( -2 * _H4 );
    _H4 = ( 1 - _H4 ) / ( 1 + _H4 );
END;
ELSE DO;
    _H4 = EXP( 2 * _H4 );
    _H4 = ( _H4 - 1 ) / ( _H4 + 1 );
END;

_H5 = 0.30245967953877
    + 0.42515088323539 * _H1
    - 0.27053842987265 * _H2
    - 0.68658573454017 * _H3;
IF ( _H5 GE 0 ) THEN DO;
    _H5 = EXP( -2 * _H5 );
    _H5 = ( 1 - _H5 ) / ( 1 + _H5 );
END;
ELSE DO;
    _H5 = EXP( 2 * _H5 );
    _H5 = ( _H5 - 1 ) / ( _H5 + 1 );
END;

_H6 = -0.28325921564659
    - 0.6873062355094 * _H1
    + 0.5101859155239 * _H2
    + 0.23811970917163 * _H3;
IF ( _H6 GE 0 ) THEN DO;
    _H6 = EXP( -2 * _H6 );
    _H6 = ( 1 - _H6 ) / ( 1 + _H6 );
END;
ELSE DO;
    _H6 = EXP( 2 * _H6 );
    _H6 = ( _H6 - 1 ) / ( _H6 + 1 );
END;

/******************************************************************************/
/*                   Calculate Output of Target Layer                         */
/******************************************************************************/

_T1_0 = -0.41535201514407
    + 2.16940737514589 * _H4
    + 2.00742349074743 * _H5
    - 0.84971213230027 * _H6;
LABEL P_ChurnYES = "Predicted: Churn=YES";
IF ABS(_T1_0) < 36 THEN
    P_ChurnYES = 1.0 / (1.0 + EXP(-_T1_0));
ELSE
    IF _T1_0 < 0 THEN
        P_ChurnYES = 0;
    ELSE
        P_ChurnYES = 1;
LABEL P_ChurnNO = "Predicted: Churn=NO";
P_ChurnNO = 1.0 - P_ChurnYES;

/******************************************************************************/
/*                        Drop temporary variables                            */
/******************************************************************************/
DROP _UFormat _nInputMiss _nInputOutRange;
DROP _I1 _I2 _I3 _I4_1 _I5_0 _I5_1 _I5_2 _I6_1 _I7_0 _I7_1;
DROP _I7_2 _I8_0 _I8_1 _I8_2 _I9_0 _I9_1 _I9_2 _I10_0 _I10_1 _I10_2;
DROP _I11_0 _I11_1 _I11_2 _I12_1 _I13_1 _I14_0 _I14_1 _I14_2 _I14_3 _I15_1;
DROP _I16_0 _I16_1 _I16_2 _I17_0 _I17_1 _I17_2 _I18_0 _I18_1 _I18_2 _I19_1;
DROP _H1 _H2 _H3 _H4 _H5 _H6;
DROP _T1_0;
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
