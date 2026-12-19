     START RCTY                ,,, RETURN CARRIAGE
           WATYMSG1
           RCTY
           RCTY
           TF  MAXM,ARR
           A   MAXM,MAX        ,,, CALCULATE HIGHEST ARRAY ADDRESS
           AM  MAXM,1
     LOOPO NOP                 ,,, OUTER LOOP OVER VALUES N
           AM  N,1
           TF  CUR,ARR
     LOOPI NOP                 ,,, INNER LOOP TO ADD FLAG BITS TO ARRAY
           TF  FLIP+11,CUR
     FLIP  BNF ONE,CUR
           TF  CF1+6,CUR
     CF1   CF  CUR
           B   DONE
     ONE   TF  SF1+6,CUR
     SF1   SF  CUR
     DONE  A   CUR,N
           C   CUR,MAXM
           BL  LOOPI
           C   N,MAX
           BL  LOOPO
           TF  CUR,ARR         ,,, OUTPUT RESULTS
     OUT   TF  GET+11,CUR
     GET   BNF INC,CUR
           WNTYCUR-2           ,,, PRINT OPEN DOOR NUMBER
           RCTY
     INC   AM  CUR,1
           C   CUR,MAXM
           BL  OUT
           H                   ,,, HALT COMPUTER
     MAX   DC  5,100           ,,, MAXIMUM DOOR INTERVAL
     MAXM  DC  5,0             ,,, HIGHEST ARRAY ADDRESS
     N     DC  5,0             ,,, CURRENT DOOR INTERVAL
     ARR   DC  5,10000         ,,, START ADDRESS OF ARRAY
     CUR   DC  5,0             ,,, POINTER INTO ARRAY
           DC  1,@             ,,, RECORD MARK SO CUR CAN BE PRINTED
     MSG1  DAC 10,100 DOORS@
           DENDSTART
