     START RCTY                ,,, RETURN CARRIAGE
     LOOP  TF  SQ,N            ,,, COPY N TO SQ
           M   SQ,N            ,,, MULTIPLY SQ WITH N
           TF  SQ,99           ,,, GET RESULT FROM MULTIPLICATION AREA
           SF  SQ-5            ,,, SET FLAG FOR TESTING
           C   SQ,TAR          ,,, COMPARE SQUARE AND TARGET VALUE
           CF  SQ-5            ,,, CLEAR FLAG
           BNE SKIP            ,,, JUMP TO SKIP IF UNEQUAL
           WNTYN-4             ,,, PRINT N
           RCTY                ,,, RETURN CARRIAGE
           H                   ,,, HALT COMPUTER, RESULT FOUND
     SKIP  AM  N,1             ,,, INCREASE N
           C   N,MAX           ,,, COMPARE N TO MAX
           BL  LOOP            ,,, JUMP BACK TO LOOP IF MAX NOT REACHED
           H                   ,,, HALT COMPUTER, NO RESULT
     MAX   DC  10,100000       ,,, MAXIMUM NUMBER
     N     DC  10,2            ,,, CURRENT VALUE
           DC  1,@             ,,, ADD A RECORD MARK SO N CAN BE PRINTED
     SQ    DC  20,0            ,,, SQUARE OF N
     TAR   DC  6,269696        ,,, TARGET END DIGITS
           DENDSTART
