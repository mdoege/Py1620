     START RCTY                ,,, RETURN CARRIAGE
           TF  MAXM,ARR
           A   MAXM,MAX        ,,, CALCULATE HIGHEST ARRAY ADDRESS
     LOOPO NOP                 ,,, OUTER LOOP OVER CANDIDATE VALUES N
           AM  N,1
           TF  CUR,ARR
           A   CUR,N
           TF  GET+11,CUR      ,,, SELF-MODIFYING CODE TO ACCESS
     GET   TD  TEST,CUR        ,,,   THE SIEVE ARRAY
           CM  TEST,1
           BE  SKIP            ,,, JUMP TO LABEL SKIP IF N IS NOT PRIME
           WNTYN-4             ,,, PRINT NUMBER
           RCTY
     LOOPI NOP                 ,,, INNER LOOP TO ADD ONES TO SIEVE ARRAY
           A   CUR,N
           TF  SET+6,CUR       ,,, SELF-MODIFYING CODE TO ACCESS
     SET   TDM CUR,1           ,,,   THE SIEVE ARRAY
           C   CUR,MAXM        ,,, CHECK IF END OF ARRAY HAS BEEN REACHED
           BL  LOOPI           ,,, IF NOT, JUMP BACK TO INNER LOOP
     SKIP  C   N,MAX
           BL  LOOPO           ,,, JUMP BACK TO OUTER LOOP IF MAX NOT REACHED
           H                   ,,, HALT COMPUTER
     MAX   DC  5,100           ,,, MAXIMUM NUMBER TO CHECK
     MAXM  DC  5,0             ,,, HIGHEST ARRAY ADDRESS
     N     DC  5,1             ,,, CURRENT CANDIDATE VALUE
           DC  1,@             ,,, PUT A RECORD MARK HERE, SO N CAN BE PRINTED
     ARR   DC  5,10000         ,,, START ADDRESS OF SIEVE ARRAY
     CUR   DC  5,0             ,,, POINTER INTO ARRAY
     TEST  DC  5,0             ,,, TEST VALUES TO GET FROM ARRAY
           DENDSTART
