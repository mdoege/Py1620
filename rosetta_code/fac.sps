     START RCTY                ,,, RETURN CARRIAGE
     LOOP  WNTYFACN-1          ,,, PRINT FACN
           SPTY
           BT  FAC,FACN        ,,, PASS FACN VALUE TO SUBROUTINE FAC
           AM  FACN,1          ,,, ADD 1 TO FACN
           CM  FACN,20         ,,, LOOP OVER FACTORIALS
           BNH LOOP            ,,, JUMP BACK TO LOOP IF 20 NOT YET REACHED
           H                   ,,, HALT WHEN DONE
     N     DC  5,0             ,,, INPUT VALUE N GOES HERE
     FAC   CM  FAC-1,2         ,,, START OF FACTORIAL SUBROUTINE
           BL  PRINT           ,,, JUMP TO PRINT AND OUTPUT 1 IF N LESS THAN 2
           TFM L2,2            ,,, OTHERWISE SET UP VARIABLES FOR LOOP
           TFM F,1
     LOOP2 NOP                 ,,, ITERATIVE LOOP FOR FACTORIAL
           M   F,L2
           SF  80              ,,, LIMIT MULTIPLICATION RESULT TO 20 DIGITS
           TF  F,99
           AM  L2,1
           C   L2,FAC-1
           BNH LOOP2
           WNTYF-18            ,,, OUTPUT F
           RCTY
           BB                  ,,, BRANCH BACK TO MAIN LOOP
     PRINT WNTYONE-18          ,,, OUTPUT 1
           RCTY
           BB                  ,,, BRANCH BACK TO MAIN LOOP
     FACN  DC  5,0             ,,, WHICH FACTORIAL TO PRINT
           DC  1,@             ,,, ADD A RECORD MARK SO FACN CAN BE PRINTED
     ONE   DC  20,1
           DC  1,@             ,,, ADD A RECORD MARK SO ONE CAN BE PRINTED
     L2    DC  5,0             ,,, LOOP 2 INDEX
     F     DC  20,0
           DC  1,@             ,,, ADD A RECORD MARK SO F CAN BE PRINTED
           DENDSTART
