if (P_ChurnYes ge 0.71544080833306) then do;
b_Churn = 1;
end;
else
if (P_ChurnYes ge 0.64881565948064) then do;
b_Churn = 2;
end;
else
if (P_ChurnYes ge 0.58996552622879) then do;
b_Churn = 3;
end;
else
if (P_ChurnYes ge 0.52607090963808) then do;
b_Churn = 4;
end;
else
if (P_ChurnYes ge 0.4592763931771) then do;
b_Churn = 5;
end;
else
if (P_ChurnYes ge 0.39780453352757) then do;
b_Churn = 6;
end;
else
if (P_ChurnYes ge 0.33453653671774) then do;
b_Churn = 7;
end;
else
if (P_ChurnYes ge 0.27591252917349) then do;
b_Churn = 8;
end;
else
if (P_ChurnYes ge 0.22520433262892) then do;
b_Churn = 9;
end;
else
if (P_ChurnYes ge 0.18751146392202) then do;
b_Churn = 10;
end;
else
if (P_ChurnYes ge 0.1552728060798) then do;
b_Churn = 11;
end;
else
if (P_ChurnYes ge 0.12008191023911) then do;
b_Churn = 12;
end;
else
if (P_ChurnYes ge 0.09214829165917) then do;
b_Churn = 13;
end;
else
if (P_ChurnYes ge 0.06800867821344) then do;
b_Churn = 14;
end;
else
if (P_ChurnYes ge 0.04634775953844) then do;
b_Churn = 15;
end;
else
if (P_ChurnYes ge 0.03060791080577) then do;
b_Churn = 16;
end;
else
if (P_ChurnYes ge 0.01847726486779) then do;
b_Churn = 17;
end;
else
if (P_ChurnYes ge 0.01100786535276) then do;
b_Churn = 18;
end;
else
if (P_ChurnYes ge 0.00528322750023) then do;
b_Churn = 19;
end;
else
do;
b_Churn = 20;
end;
