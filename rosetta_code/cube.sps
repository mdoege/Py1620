     START RCTY                ,,, RETURN CARRIAGE
     LOOP  M   N,N
           TF  PROD,99
           M   PROD,N
           TF  PROD,99
           A   SUM,PROD
           WNTYSUM-8           ,,, PRINT CURRENT SUM
           SPTY
           AM  N,1
           C   N,MAX
           BL  LOOP
           RCTY
           H                   ,,, HALT COMPUTER
     N     DC  5,0
     MAX   DC  5,50
     PROD  DC  15,0
     SUM   DC  15,0
           DC  1,@             ,,, PUT A RECORD MARK HERE, SO SUM CAN BE PRINTED
           DENDSTART
