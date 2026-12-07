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

_H1 = -0.11990934395386
    - 0.29374285690213 * _I1
    + 0.28748172086668 * _I2
    - 0.6567239274929 * _I3
    + 0.2058793976031 * _I4_1
    + 0.50504803544117 * _I5_0
    - 0.26147115057408 * _I5_1
    - 0.38128103494962 * _I5_2
    - 0.08328566315564 * _I6_1
    + 0.25958271020797 * _I7_0
    - 0.32456999507405 * _I7_1
    - 0.06129212494008 * _I7_2
    - 0.11591199817806 * _I8_0
    + 0.29195619191996 * _I8_1
    - 0.31252323136336 * _I8_2
    - 0.09768260855727 * _I9_0
    - 0.00402512112313 * _I9_1
    - 0.03582770416651 * _I9_2
    + 0.3082198754385 * _I10_0
    - 0.29647427213861 * _I10_1
    - 0.12846952359905 * _I10_2
    + 0.36047144995841 * _I11_0
    - 0.31291522274535 * _I11_1
    - 0.1734703393678 * _I11_2
    + 0.19043099507876 * _I12_1
    - 0.2549323922856 * _I13_1
    - 0.07344789054534 * _I14_0
    - 0.15612437852653 * _I14_1
    + 0.29790855278948 * _I14_2
    - 0.14880556659302 * _I14_3
    - 0.11122811164501 * _I15_1
    + 0.25738190651697 * _I16_0
    - 0.32465337922809 * _I16_1
    - 0.05752851787449 * _I16_2
    + 0.22023811726154 * _I17_0
    - 0.30066323520098 * _I17_1
    - 0.03369869643497 * _I17_2
    + 0.42242454889853 * _I18_0
    - 0.31247889406674 * _I18_1
    - 0.22553556334589 * _I18_2
    - 0.05779926942425 * _I19_1;
IF ( _H1 GE 0 ) THEN DO;
    _H1 = EXP( -2 * _H1 );
    _H1 = ( 1 - _H1 ) / ( 1 + _H1 );
END;
ELSE DO;
    _H1 = EXP( 2 * _H1 );
    _H1 = ( _H1 - 1 ) / ( _H1 + 1 );
END;

_H2 = 0.12840203737261
    + 0.18113108593682 * _I1
    - 0.01896670376402 * _I2
    + 0.09407804684457 * _I3
    - 0.13788675395204 * _I4_1
    - 0.21505925134094 * _I5_0
    + 0.2600161091379 * _I5_1
    + 0.09394937128103 * _I5_2
    - 0.02858559335354 * _I6_1
    - 0.09717805098135 * _I7_0
    + 0.03493206648047 * _I7_1
    + 0.21448848775159 * _I7_2
    + 0.07331927000825 * _I8_0
    + 0.04590479253659 * _I8_1
    + 0.03671531025623 * _I8_2
    - 0.04890544035278 * _I9_0
    + 0.1483391127627 * _I9_1
    - 0.0033581490297 * _I9_2
    + 0.00093308673203 * _I10_0
    + 0.03532213467682 * _I10_1
    + 0.08694031991346 * _I10_2
    - 0.08970558624209 * _I11_0
    + 0.02597075543422 * _I11_1
    + 0.18666313916618 * _I11_2
    + 0.03267742213493 * _I12_1
    + 0.01563879219196 * _I13_1
    + 0.14287389183036 * _I14_0
    + 0.04999834537491 * _I14_1
    - 0.16151015709058 * _I14_2
    + 0.08625878975595 * _I14_3
    - 0.01481016877702 * _I15_1
    + 0.00183257354861 * _I16_0
    + 0.02348555909634 * _I16_1
    + 0.09524971621424 * _I16_2
    + 0.06263361845268 * _I17_0
    + 0.02782556471697 * _I17_1
    + 0.05332964860117 * _I17_2
    - 0.09126836488445 * _I18_0
    + 0.02459800453117 * _I18_1
    + 0.19682922546782 * _I18_2
    - 0.12808766249947 * _I19_1;
IF ( _H2 GE 0 ) THEN DO;
    _H2 = EXP( -2 * _H2 );
    _H2 = ( 1 - _H2 ) / ( 1 + _H2 );
END;
ELSE DO;
    _H2 = EXP( 2 * _H2 );
    _H2 = ( _H2 - 1 ) / ( _H2 + 1 );
END;

_H3 = 0.03796858328068
    - 0.19787122414534 * _I1
    - 0.04707684904526 * _I2
    + 0.40072255574256 * _I3
    - 0.06148073796033 * _I4_1
    - 0.17817837218094 * _I5_0
    + 0.01589528804677 * _I5_1
    + 0.23471855911369 * _I5_2
    + 0.02226828912471 * _I6_1
    - 0.05898022460786 * _I7_0
    + 0.05555019519069 * _I7_1
    + 0.0434130647979 * _I7_2
    + 0.08591009414907 * _I8_0
    - 0.09593985959736 * _I8_1
    + 0.05981345537006 * _I8_2
    + 0.04718005002192 * _I9_0
    - 0.02990719488276 * _I9_1
    + 0.02255225592763 * _I9_2
    - 0.01216043946666 * _I10_0
    + 0.0458686954778 * _I10_1
    + 0.03889536718705 * _I10_2
    - 0.05639219711536 * _I11_0
    + 0.04365589190315 * _I11_1
    + 0.08045937999713 * _I11_2
    - 0.03781177155867 * _I12_1
    - 0.00109373976574 * _I13_1
    + 0.04198726023539 * _I14_0
    + 0.03794978501735 * _I14_1
    - 0.06906861214142 * _I14_2
    + 0.04724078264741 * _I14_3
    + 0.06783785097349 * _I15_1
    - 0.00561567860686 * _I16_0
    + 0.03607913257082 * _I16_1
    + 0.0126708246971 * _I16_2
    + 0.01317141490153 * _I17_0
    + 0.03875570341351 * _I17_1
    - 0.01245933022446 * _I17_2
    - 0.06279640993457 * _I18_0
    + 0.03480359141901 * _I18_1
    + 0.06805896694034 * _I18_2
    - 0.02547943481797 * _I19_1;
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

_H4 = 0.14037020911483
    - 0.11105606281517 * _H1
    + 0.98640076434896 * _H2
    - 1.96406165085797 * _H3;
IF ( _H4 GE 0 ) THEN DO;
    _H4 = EXP( -2 * _H4 );
    _H4 = ( 1 - _H4 ) / ( 1 + _H4 );
END;
ELSE DO;
    _H4 = EXP( 2 * _H4 );
    _H4 = ( _H4 - 1 ) / ( _H4 + 1 );
END;

_H5 = -0.25082194120397
    - 0.48376090643691 * _H1
    + 0.98004208086553 * _H2
    - 2.15258550170715 * _H3;
IF ( _H5 GE 0 ) THEN DO;
    _H5 = EXP( -2 * _H5 );
    _H5 = ( 1 - _H5 ) / ( 1 + _H5 );
END;
ELSE DO;
    _H5 = EXP( 2 * _H5 );
    _H5 = ( _H5 - 1 ) / ( _H5 + 1 );
END;

_H6 = 0.04978481973403
    - 0.08181010266084 * _H1
    + 0.10020606167768 * _H2
    - 0.74458668916886 * _H3;
IF ( _H6 GE 0 ) THEN DO;
    _H6 = EXP( -2 * _H6 );
    _H6 = ( 1 - _H6 ) / ( 1 + _H6 );
END;
ELSE DO;
    _H6 = EXP( 2 * _H6 );
    _H6 = ( _H6 - 1 ) / ( _H6 + 1 );
END;

/******************************************************************************/
/*                   Calculate Output of Hidden Layer 3                       */
/******************************************************************************/

_H7 = 0.18841057861231
    + 0.5105451406453 * _H4
    - 0.09076502436737 * _H5
    + 2.61557457254878 * _H6;
IF ( _H7 GE 0 ) THEN DO;
    _H7 = EXP( -2 * _H7 );
    _H7 = ( 1 - _H7 ) / ( 1 + _H7 );
END;
ELSE DO;
    _H7 = EXP( 2 * _H7 );
    _H7 = ( _H7 - 1 ) / ( _H7 + 1 );
END;

_H8 = -0.1690792943413
    + 0.1145780702648 * _H4
    + 0.06613192331483 * _H5
    + 0.35878006040677 * _H6;
IF ( _H8 GE 0 ) THEN DO;
    _H8 = EXP( -2 * _H8 );
    _H8 = ( 1 - _H8 ) / ( 1 + _H8 );
END;
ELSE DO;
    _H8 = EXP( 2 * _H8 );
    _H8 = ( _H8 - 1 ) / ( _H8 + 1 );
END;

_H9 = -0.26309518892472
    + 0.70820105741304 * _H4
    + 0.0182451459221 * _H5
    + 2.69836303715916 * _H6;
IF ( _H9 GE 0 ) THEN DO;
    _H9 = EXP( -2 * _H9 );
    _H9 = ( 1 - _H9 ) / ( 1 + _H9 );
END;
ELSE DO;
    _H9 = EXP( 2 * _H9 );
    _H9 = ( _H9 - 1 ) / ( _H9 + 1 );
END;

/******************************************************************************/
/*                   Calculate Output of Hidden Layer 4                       */
/******************************************************************************/

_H10 = 0.00110179352025
    + 1.02500367431905 * _H7
    + 1.4130019858632 * _H8
    - 0.69302413165305 * _H9;
IF ( _H10 GE 0 ) THEN DO;
    _H10 = EXP( -2 * _H10 );
    _H10 = ( 1 - _H10 ) / ( 1 + _H10 );
END;
ELSE DO;
    _H10 = EXP( 2 * _H10 );
    _H10 = ( _H10 - 1 ) / ( _H10 + 1 );
END;

_H11 = 0.18115550098084
    + 0.20616502609245 * _H7
    - 0.13630015443127 * _H8
    + 0.17964086554415 * _H9;
IF ( _H11 GE 0 ) THEN DO;
    _H11 = EXP( -2 * _H11 );
    _H11 = ( 1 - _H11 ) / ( 1 + _H11 );
END;
ELSE DO;
    _H11 = EXP( 2 * _H11 );
    _H11 = ( _H11 - 1 ) / ( _H11 + 1 );
END;

_H12 = 0.23653212354397
    + 2.74571944672205 * _H7
    + 2.51632376500093 * _H8
    - 1.044884738014 * _H9;
IF ( _H12 GE 0 ) THEN DO;
    _H12 = EXP( -2 * _H12 );
    _H12 = ( 1 - _H12 ) / ( 1 + _H12 );
END;
ELSE DO;
    _H12 = EXP( 2 * _H12 );
    _H12 = ( _H12 - 1 ) / ( _H12 + 1 );
END;

/******************************************************************************/
/*                   Calculate Output of Hidden Layer 5                       */
/******************************************************************************/

_H13 = -0.11461070229276
    + 1.35911298528872 * _H10
    - 0.33046759227102 * _H11
    - 0.02892226885607 * _H12;
IF ( _H13 GE 0 ) THEN DO;
    _H13 = EXP( -2 * _H13 );
    _H13 = ( 1 - _H13 ) / ( 1 + _H13 );
END;
ELSE DO;
    _H13 = EXP( 2 * _H13 );
    _H13 = ( _H13 - 1 ) / ( _H13 + 1 );
END;

_H14 = 0.07554737814295
    - 4.47778009928379 * _H10
    + 1.95824939081797 * _H11
    + 0.69326082081032 * _H12;
IF ( _H14 GE 0 ) THEN DO;
    _H14 = EXP( -2 * _H14 );
    _H14 = ( 1 - _H14 ) / ( 1 + _H14 );
END;
ELSE DO;
    _H14 = EXP( 2 * _H14 );
    _H14 = ( _H14 - 1 ) / ( _H14 + 1 );
END;

_H15 = 0.11411912480391
    - 0.45991345651134 * _H10
    - 0.10092591751851 * _H11
    + 0.29746018536749 * _H12;
IF ( _H15 GE 0 ) THEN DO;
    _H15 = EXP( -2 * _H15 );
    _H15 = ( 1 - _H15 ) / ( 1 + _H15 );
END;
ELSE DO;
    _H15 = EXP( 2 * _H15 );
    _H15 = ( _H15 - 1 ) / ( _H15 + 1 );
END;

/******************************************************************************/
/*                   Calculate Output of Hidden Layer 6                       */
/******************************************************************************/

_H16 = -0.11528785154929
    - 0.29439971749983 * _H13
    + 0.8876277941082 * _H14
    + 1.99540059226122 * _H15;
IF ( _H16 GE 0 ) THEN DO;
    _H16 = EXP( -2 * _H16 );
    _H16 = ( 1 - _H16 ) / ( 1 + _H16 );
END;
ELSE DO;
    _H16 = EXP( 2 * _H16 );
    _H16 = ( _H16 - 1 ) / ( _H16 + 1 );
END;

_H17 = 0.31671933312185
    - 0.57560973442934 * _H13
    + 0.66351468661912 * _H14
    + 1.15834973274256 * _H15;
IF ( _H17 GE 0 ) THEN DO;
    _H17 = EXP( -2 * _H17 );
    _H17 = ( 1 - _H17 ) / ( 1 + _H17 );
END;
ELSE DO;
    _H17 = EXP( 2 * _H17 );
    _H17 = ( _H17 - 1 ) / ( _H17 + 1 );
END;

_H18 = 0.0683866551646
    + 0.41185913677321 * _H13
    - 0.6309121609592 * _H14
    - 0.82089125505194 * _H15;
IF ( _H18 GE 0 ) THEN DO;
    _H18 = EXP( -2 * _H18 );
    _H18 = ( 1 - _H18 ) / ( 1 + _H18 );
END;
ELSE DO;
    _H18 = EXP( 2 * _H18 );
    _H18 = ( _H18 - 1 ) / ( _H18 + 1 );
END;

/******************************************************************************/
/*                   Calculate Output of Hidden Layer 7                       */
/******************************************************************************/

_H19 = -0.00543354071022
    + 0.78966776505567 * _H16
    - 0.41388826141468 * _H17
    - 0.12607757229402 * _H18;
IF ( _H19 GE 0 ) THEN DO;
    _H19 = EXP( -2 * _H19 );
    _H19 = ( 1 - _H19 ) / ( 1 + _H19 );
END;
ELSE DO;
    _H19 = EXP( 2 * _H19 );
    _H19 = ( _H19 - 1 ) / ( _H19 + 1 );
END;

_H20 = -0.01962702860809
    - 2.47265689703055 * _H16
    + 1.54379053951089 * _H17
    + 0.61239242258439 * _H18;
IF ( _H20 GE 0 ) THEN DO;
    _H20 = EXP( -2 * _H20 );
    _H20 = ( 1 - _H20 ) / ( 1 + _H20 );
END;
ELSE DO;
    _H20 = EXP( 2 * _H20 );
    _H20 = ( _H20 - 1 ) / ( _H20 + 1 );
END;

_H21 = -0.06360969052984
    + 0.70749679193967 * _H16
    - 0.39497483113502 * _H17
    - 0.23066200253508 * _H18;
IF ( _H21 GE 0 ) THEN DO;
    _H21 = EXP( -2 * _H21 );
    _H21 = ( 1 - _H21 ) / ( 1 + _H21 );
END;
ELSE DO;
    _H21 = EXP( 2 * _H21 );
    _H21 = ( _H21 - 1 ) / ( _H21 + 1 );
END;

/******************************************************************************/
/*                   Calculate Output of Hidden Layer 8                       */
/******************************************************************************/

_H22 = -0.16505250515427
    + 0.60114834754999 * _H19
    - 0.26523033722649 * _H20
    + 0.74130104295935 * _H21;
IF ( _H22 GE 0 ) THEN DO;
    _H22 = EXP( -2 * _H22 );
    _H22 = ( 1 - _H22 ) / ( 1 + _H22 );
END;
ELSE DO;
    _H22 = EXP( 2 * _H22 );
    _H22 = ( _H22 - 1 ) / ( _H22 + 1 );
END;

_H23 = 0.26672662442054
    - 1.23064254453229 * _H19
    + 0.50280735482998 * _H20
    - 1.25866302229431 * _H21;
IF ( _H23 GE 0 ) THEN DO;
    _H23 = EXP( -2 * _H23 );
    _H23 = ( 1 - _H23 ) / ( 1 + _H23 );
END;
ELSE DO;
    _H23 = EXP( 2 * _H23 );
    _H23 = ( _H23 - 1 ) / ( _H23 + 1 );
END;

_H24 = 0.00904117799126
    - 0.6570391535307 * _H19
    + 0.46950415402871 * _H20
    - 1.12696799732781 * _H21;
IF ( _H24 GE 0 ) THEN DO;
    _H24 = EXP( -2 * _H24 );
    _H24 = ( 1 - _H24 ) / ( 1 + _H24 );
END;
ELSE DO;
    _H24 = EXP( 2 * _H24 );
    _H24 = ( _H24 - 1 ) / ( _H24 + 1 );
END;

/******************************************************************************/
/*                   Calculate Output of Hidden Layer 9                       */
/******************************************************************************/

_H25 = 0.17100230266463
    + 0.17650194541385 * _H22
    + 0.15659513918348 * _H23
    + 0.13842672774108 * _H24;
IF ( _H25 GE 0 ) THEN DO;
    _H25 = EXP( -2 * _H25 );
    _H25 = ( 1 - _H25 ) / ( 1 + _H25 );
END;
ELSE DO;
    _H25 = EXP( 2 * _H25 );
    _H25 = ( _H25 - 1 ) / ( _H25 + 1 );
END;

_H26 = -0.29981124272793
    + 0.55927871903533 * _H22
    - 0.45397382796166 * _H23
    - 0.71671030700207 * _H24;
IF ( _H26 GE 0 ) THEN DO;
    _H26 = EXP( -2 * _H26 );
    _H26 = ( 1 - _H26 ) / ( 1 + _H26 );
END;
ELSE DO;
    _H26 = EXP( 2 * _H26 );
    _H26 = ( _H26 - 1 ) / ( _H26 + 1 );
END;

_H27 = 0.06713559217383
    - 0.88436840827256 * _H22
    + 0.45425808213881 * _H23
    + 0.92194850756164 * _H24;
IF ( _H27 GE 0 ) THEN DO;
    _H27 = EXP( -2 * _H27 );
    _H27 = ( 1 - _H27 ) / ( 1 + _H27 );
END;
ELSE DO;
    _H27 = EXP( 2 * _H27 );
    _H27 = ( _H27 - 1 ) / ( _H27 + 1 );
END;

/******************************************************************************/
/*                   Calculate Output of Hidden Layer 10                      */
/******************************************************************************/

_H28 = -0.11217828641288
    - 0.36148391753081 * _H25
    + 0.97984316459238 * _H26
    - 0.78967752590578 * _H27;
IF ( _H28 GE 0 ) THEN DO;
    _H28 = EXP( -2 * _H28 );
    _H28 = ( 1 - _H28 ) / ( 1 + _H28 );
END;
ELSE DO;
    _H28 = EXP( 2 * _H28 );
    _H28 = ( _H28 - 1 ) / ( _H28 + 1 );
END;

_H29 = 0.08115546936723
    + 0.02216576170163 * _H25
    - 0.90053789158745 * _H26
    + 0.56799038819122 * _H27;
IF ( _H29 GE 0 ) THEN DO;
    _H29 = EXP( -2 * _H29 );
    _H29 = ( 1 - _H29 ) / ( 1 + _H29 );
END;
ELSE DO;
    _H29 = EXP( 2 * _H29 );
    _H29 = ( _H29 - 1 ) / ( _H29 + 1 );
END;

_H30 = 0.13819292762321
    - 0.06241260856875 * _H25
    - 0.65411510239892 * _H26
    + 0.57640542645253 * _H27;
IF ( _H30 GE 0 ) THEN DO;
    _H30 = EXP( -2 * _H30 );
    _H30 = ( 1 - _H30 ) / ( 1 + _H30 );
END;
ELSE DO;
    _H30 = EXP( 2 * _H30 );
    _H30 = ( _H30 - 1 ) / ( _H30 + 1 );
END;

/******************************************************************************/
/*                   Calculate Output of Target Layer                         */
/******************************************************************************/

_T1_0 = -0.89593028278048
    - 1.5415805313956 * _H28
    + 1.17141998681144 * _H29
    + 1.01540352243195 * _H30;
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
DROP _H1 _H2 _H3 _H4 _H5 _H6 _H7 _H8 _H9 _H10;
DROP _H11 _H12 _H13 _H14 _H15 _H16 _H17 _H18 _H19 _H20;
DROP _H21 _H22 _H23 _H24 _H25 _H26 _H27 _H28 _H29 _H30;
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
