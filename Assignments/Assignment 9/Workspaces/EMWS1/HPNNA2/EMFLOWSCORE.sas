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

_H1 = -0.0698012398288
    + 0.07287517840967 * _I1
    + 0.55612024161664 * _I2
    - 1.03400418624274 * _I3
    - 0.14120111498207 * _I4_1
    + 0.5745588843226 * _I5_0
    + 0.03639327931466 * _I5_1
    - 0.69854820960456 * _I5_2
    - 0.24967640573789 * _I6_1
    + 0.27476039399545 * _I7_0
    - 0.38024074763784 * _I7_1
    + 0.02930904795372 * _I7_2
    - 0.08631846638463 * _I8_0
    + 0.36814151680643 * _I8_1
    - 0.36819398392848 * _I8_2
    - 0.0576442181392 * _I9_0
    + 0.0224448134489 * _I9_1
    - 0.05222792503192 * _I9_2
    + 0.08572432821748 * _I10_0
    - 0.35214502470379 * _I10_1
    + 0.19980488030654 * _I10_2
    + 0.35725036534757 * _I11_0
    - 0.36858597531045 * _I11_1
    - 0.06447039807231 * _I11_2
    + 0.11723502917836 * _I12_1
    + 0.23643116693713 * _I13_1
    - 0.24713127016425 * _I14_0
    + 0.11639180362023 * _I14_1
    + 0.39998728770954 * _I14_2
    - 0.29960899991477 * _I14_3
    - 0.08758994209206 * _I15_1
    - 0.05662266892395 * _I16_0
    - 0.38032413179189 * _I16_1
    + 0.36225491425105 * _I16_2
    + 0.08737557615567 * _I17_0
    - 0.35633398776612 * _I17_1
    + 0.20494270135722 * _I17_2
    + 0.37033764003124 * _I18_0
    - 0.36814964663186 * _I18_1
    - 0.06766979779438 * _I18_2
    + 0.17391901292406 * _I19_1;
IF ( _H1 GE 0 ) THEN DO;
    _H1 = EXP( -2 * _H1 );
    _H1 = ( 1 - _H1 ) / ( 1 + _H1 );
END;
ELSE DO;
    _H1 = EXP( 2 * _H1 );
    _H1 = ( _H1 - 1 ) / ( _H1 + 1 );
END;

_H2 = 0.35156939846265
    - 0.93478046979678 * _I1
    - 0.01532145671958 * _I2
    + 1.40365325092969 * _I3
    - 0.08131643302923 * _I4_1
    - 0.55202845993933 * _I5_0
    + 0.25463134544875 * _I5_1
    + 0.6594707046618 * _I5_2
    + 0.06275392960875 * _I6_1
    + 0.2117749792057 * _I7_0
    - 0.01774177600601 * _I7_1
    + 0.1813766611452 * _I7_2
    + 0.37145691125925 * _I8_0
    + 0.02360835486463 * _I8_1
    - 0.01595853223028 * _I8_2
    + 0.18051061711702 * _I9_0
    + 0.109640885087 * _I9_1
    + 0.02909138226707 * _I9_2
    + 0.13592063008663 * _I10_0
    - 0.01735170780971 * _I10_1
    + 0.22779398013724 * _I10_2
    + 0.08322365831231 * _I11_0
    - 0.02670308705236 * _I11_1
    + 0.28957509818771 * _I11_2
    - 0.19041230306994 * _I12_1
    - 0.02127370777 * _I13_1
    + 0.03266642327589 * _I14_0
    + 0.21087904896534 * _I14_1
    + 0.01489187977974 * _I14_2
    + 0.08235087893534 * _I14_3
    + 0.24705541998893 * _I15_1
    + 0.22049892612452 * _I16_0
    - 0.02918828339455 * _I16_1
    + 0.15242456722049 * _I16_2
    + 0.23335179918036 * _I17_0
    - 0.02484827776962 * _I17_1
    + 0.15845267145463 * _I17_2
    + 0.08991866769384 * _I18_0
    - 0.02807583795542 * _I18_1
    + 0.29148339646493 * _I18_2
    + 0.03034230133434 * _I19_1;
IF ( _H2 GE 0 ) THEN DO;
    _H2 = EXP( -2 * _H2 );
    _H2 = ( 1 - _H2 ) / ( 1 + _H2 );
END;
ELSE DO;
    _H2 = EXP( 2 * _H2 );
    _H2 = ( _H2 - 1 ) / ( _H2 + 1 );
END;

_H3 = 0.23661407344218
    - 0.73538761239513 * _I1
    + 0.60993089591122 * _I2
    - 1.44165405555456 * _I3
    + 0.23972345086859 * _I4_1
    + 1.2704592325049 * _I5_0
    - 0.29424076944968 * _I5_1
    - 0.70513749789193 * _I5_2
    - 0.47341275189038 * _I6_1
    + 0.72157684095069 * _I7_0
    - 0.41782800570476 * _I7_1
    - 0.06512030970956 * _I7_2
    - 0.26214778914568 * _I8_0
    + 0.924141714758 * _I8_1
    - 0.41356474552547 * _I8_2
    - 0.205594101116 * _I9_0
    - 0.02798594811019 * _I9_1
    + 0.47205065045428 * _I9_2
    + 0.77600585134361 * _I10_0
    - 0.42750950541792 * _I10_1
    - 0.07724723255888 * _I10_2
    + 1.02711434516293 * _I11_0
    - 0.4297223089925 * _I11_1
    - 0.33102347121234 * _I11_2
    + 0.76644145368318 * _I12_1
    - 0.27342490833669 * _I13_1
    - 0.26997904894302 * _I14_0
    - 0.20133792227971 * _I14_1
    + 0.74332098299179 * _I14_2
    - 0.01524930584553 * _I14_3
    + 0.26456209436331 * _I15_1
    + 0.4431369525839 * _I16_0
    - 0.43729906832462 * _I16_1
    + 0.23594188456657 * _I16_2
    + 0.4210899524706 * _I17_0
    - 0.43462249748217 * _I17_1
    + 0.25164582326097 * _I17_2
    + 0.99752520362471 * _I18_0
    - 0.43857460947645 * _I18_1
    - 0.32023895556867 * _I18_2
    - 0.15008298907068 * _I19_1;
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

_H4 = -0.25628706860958
    + 0.57451422893404 * _H1
    - 0.87197942775501 * _H2
    - 0.21236914268266 * _H3;
IF ( _H4 GE 0 ) THEN DO;
    _H4 = EXP( -2 * _H4 );
    _H4 = ( 1 - _H4 ) / ( 1 + _H4 );
END;
ELSE DO;
    _H4 = EXP( 2 * _H4 );
    _H4 = ( _H4 - 1 ) / ( _H4 + 1 );
END;

_H5 = -0.87591227846005
    - 0.18804349968613 * _H1
    + 0.10051705516214 * _H2
    - 0.17543518130236 * _H3;
IF ( _H5 GE 0 ) THEN DO;
    _H5 = EXP( -2 * _H5 );
    _H5 = ( 1 - _H5 ) / ( 1 + _H5 );
END;
ELSE DO;
    _H5 = EXP( 2 * _H5 );
    _H5 = ( _H5 - 1 ) / ( _H5 + 1 );
END;

_H6 = -0.17044878692262
    - 0.22002980697304 * _H1
    + 0.32158108342935 * _H2
    + 0.08952916513506 * _H3;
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

_H7 = 0.03146650751262
    - 0.16810290459136 * _H4
    + 0.48376864417948 * _H5
    + 0.66344047973646 * _H6;
IF ( _H7 GE 0 ) THEN DO;
    _H7 = EXP( -2 * _H7 );
    _H7 = ( 1 - _H7 ) / ( 1 + _H7 );
END;
ELSE DO;
    _H7 = EXP( 2 * _H7 );
    _H7 = ( _H7 - 1 ) / ( _H7 + 1 );
END;

_H8 = -0.23889493898425
    - 0.15537740205122 * _H4
    - 0.50603042648761 * _H5
    + 0.25341106273306 * _H6;
IF ( _H8 GE 0 ) THEN DO;
    _H8 = EXP( -2 * _H8 );
    _H8 = ( 1 - _H8 ) / ( 1 + _H8 );
END;
ELSE DO;
    _H8 = EXP( 2 * _H8 );
    _H8 = ( _H8 - 1 ) / ( _H8 + 1 );
END;

_H9 = -0.22550185689687
    + 0.7023126218348 * _H4
    - 0.32445182651815 * _H5
    - 0.60048353387282 * _H6;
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

_H10 = 0.04266405953436
    + 0.61134615650657 * _H7
    + 0.16537837485801 * _H8
    - 0.40188891437553 * _H9;
IF ( _H10 GE 0 ) THEN DO;
    _H10 = EXP( -2 * _H10 );
    _H10 = ( 1 - _H10 ) / ( 1 + _H10 );
END;
ELSE DO;
    _H10 = EXP( 2 * _H10 );
    _H10 = ( _H10 - 1 ) / ( _H10 + 1 );
END;

_H11 = 0.23710855956294
    - 0.42567427097516 * _H7
    + 0.16056671011459 * _H8
    + 0.99583091939819 * _H9;
IF ( _H11 GE 0 ) THEN DO;
    _H11 = EXP( -2 * _H11 );
    _H11 = ( 1 - _H11 ) / ( 1 + _H11 );
END;
ELSE DO;
    _H11 = EXP( 2 * _H11 );
    _H11 = ( _H11 - 1 ) / ( _H11 + 1 );
END;

_H12 = 0.05196412772567
    + 0.70962077001529 * _H7
    - 0.1113624278766 * _H8
    - 0.41854023673964 * _H9;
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

_H13 = -0.00513901816928
    - 0.46800037276337 * _H10
    + 1.0289194146873 * _H11
    - 0.33850482702513 * _H12;
IF ( _H13 GE 0 ) THEN DO;
    _H13 = EXP( -2 * _H13 );
    _H13 = ( 1 - _H13 ) / ( 1 + _H13 );
END;
ELSE DO;
    _H13 = EXP( 2 * _H13 );
    _H13 = ( _H13 - 1 ) / ( _H13 + 1 );
END;

_H14 = -0.0285610940483
    - 0.62248650911187 * _H10
    + 0.82377145373863 * _H11
    - 0.68143256214438 * _H12;
IF ( _H14 GE 0 ) THEN DO;
    _H14 = EXP( -2 * _H14 );
    _H14 = ( 1 - _H14 ) / ( 1 + _H14 );
END;
ELSE DO;
    _H14 = EXP( 2 * _H14 );
    _H14 = ( _H14 - 1 ) / ( _H14 + 1 );
END;

_H15 = -0.0028460058272
    + 0.21519597837413 * _H10
    - 1.03406481602688 * _H11
    + 0.44674374983862 * _H12;
IF ( _H15 GE 0 ) THEN DO;
    _H15 = EXP( -2 * _H15 );
    _H15 = ( 1 - _H15 ) / ( 1 + _H15 );
END;
ELSE DO;
    _H15 = EXP( 2 * _H15 );
    _H15 = ( _H15 - 1 ) / ( _H15 + 1 );
END;

/******************************************************************************/
/*                   Calculate Output of Target Layer                         */
/******************************************************************************/

_T1_0 = -0.69628643758099
    + 1.75811964986375 * _H13
    + 2.12167360487905 * _H14
    - 0.96495701570288 * _H15;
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
DROP _H11 _H12 _H13 _H14 _H15;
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
