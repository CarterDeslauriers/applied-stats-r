*------------------------------------------------------------*;
* Reg2: Create decision matrix;
*------------------------------------------------------------*;
data WORK.Churn(label="Churn");
  length   Churn                            $  32
           COUNT                                8
           DATAPRIOR                            8
           TRAINPRIOR                           8
           DECPRIOR                             8
           DECISION1                            8
           DECISION2                            8
           ;

  label    COUNT="Level Counts"
           DATAPRIOR="Data Proportions"
           TRAINPRIOR="Training Proportions"
           DECPRIOR="Decision Priors"
           DECISION1="YES"
           DECISION2="NO"
           ;
Churn="YES"; COUNT=1307; DATAPRIOR=0.26516534794075; TRAINPRIOR=0.26516534794075; DECPRIOR=.; DECISION1=1; DECISION2=0;
output;
Churn="NO"; COUNT=3622; DATAPRIOR=0.73483465205924; TRAINPRIOR=0.73483465205924; DECPRIOR=.; DECISION1=0; DECISION2=1;
output;
;
run;
proc datasets lib=work nolist;
modify Churn(type=PROFIT label=Churn);
label DECISION1= 'YES';
label DECISION2= 'NO';
run;
quit;
data EM_DMREG / view=EM_DMREG;
set EMWS1.Impt_TRAIN(keep=
Churn Contract Dependents DeviceProtection IMP_TotalCharges InternetService
MonthlyCharges MultipleLines OnlineBackup OnlineSecurity PaperlessBilling
Partner PaymentMethod PhoneService SeniorCitizen StreamingMovies StreamingTV
TechSupport gender tenure );
run;
*------------------------------------------------------------* ;
* Reg2: DMDBClass Macro ;
*------------------------------------------------------------* ;
%macro DMDBClass;
    Churn(DESC) Contract(ASC) Dependents(ASC) DeviceProtection(ASC)
   InternetService(ASC) MultipleLines(ASC) OnlineBackup(ASC) OnlineSecurity(ASC)
   PaperlessBilling(ASC) Partner(ASC) PaymentMethod(ASC) PhoneService(ASC)
   SeniorCitizen(ASC) StreamingMovies(ASC) StreamingTV(ASC) TechSupport(ASC)
   gender(ASC)
%mend DMDBClass;
*------------------------------------------------------------* ;
* Reg2: DMDBVar Macro ;
*------------------------------------------------------------* ;
%macro DMDBVar;
    IMP_TotalCharges MonthlyCharges tenure
%mend DMDBVar;
*------------------------------------------------------------*;
* Reg2: Create DMDB;
*------------------------------------------------------------*;
proc dmdb batch data=WORK.EM_DMREG
dmdbcat=WORK.Reg2_DMDB
maxlevel = 513
;
class %DMDBClass;
var %DMDBVar;
target
Churn
;
run;
quit;
*------------------------------------------------------------*;
* Reg2: Run DMREG procedure;
*------------------------------------------------------------*;
proc dmreg data=EM_DMREG dmdbcat=WORK.Reg2_DMDB
validata = EMWS1.Impt_VALIDATE
outest = EMWS1.Reg2_EMESTIMATE
outterms = EMWS1.Reg2_OUTTERMS
outmap= EMWS1.Reg2_MAPDS namelen=200
;
class
Churn
Contract
Dependents
DeviceProtection
InternetService
MultipleLines
OnlineBackup
OnlineSecurity
PaperlessBilling
Partner
PaymentMethod
PhoneService
SeniorCitizen
StreamingMovies
StreamingTV
TechSupport
gender
;
model Churn =
Contract
Dependents
DeviceProtection
IMP_TotalCharges
InternetService
MonthlyCharges
MultipleLines
OnlineBackup
OnlineSecurity
PaperlessBilling
Partner
PaymentMethod
PhoneService
SeniorCitizen
StreamingMovies
StreamingTV
TechSupport
gender
tenure
/error=binomial link=LOGIT
coding=DEVIATION
nodesignprint
selection=STEPWISE choose=VERROR
Hierarchy=CLASS
Rule=NONE
;
;
code file="C:\Users\student\OneDrive - Bryant University\Documents\GitHub\Projects_in_R\Assignments\Assignment 9\Workspaces\EMWS1\Reg2\EMPUBLISHSCORE.sas"
group=Reg2
;
code file="C:\Users\student\OneDrive - Bryant University\Documents\GitHub\Projects_in_R\Assignments\Assignment 9\Workspaces\EMWS1\Reg2\EMFLOWSCORE.sas"
group=Reg2
residual
;
run;
quit;
