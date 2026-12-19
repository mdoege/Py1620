     START RCTY                ,,, RETURN CARRIAGE
           RCTY
           RATYINP             ,,, READ STRING
     LOOP  BNR DOIT,INP        ,,, TEST IF END OF STRING REACHED
           B   START           ,,, YES, STRING IS DONE, GET NEW INPUT
     DOIT  SF  INP-1
           CF  INP
           TF  CHAR,INP        ,,, COPY FIRST CHARACTER CODE TO CHAR
           CM  CHAR,40         ,,, SKIP
           BL  OUT             ,,,      ROT-13
           CM  CHAR,69         ,,,             IF
           BH  OUT             ,,,                NOT
           CM  CHAR,50         ,,,                    A
           BE  OUT             ,,,                      LETTER
           TFM I,0             ,,, INITIALIZE LOOP INDEX I TO 0
     SHIFT AM  CHAR,1          ,,, ADD 1 TO CHARACTER CODE
           CM  CHAR,50         ,,, CHECK IF AT CHARACTER CODE 50 (])
           BNE NO50
           AM  CHAR,1          ,,, IF SO, MOVE TO CHARACTER CODE 51 (J)
     NO50  CM  CHAR,70         ,,, CHECK IF AT CHARACTER CODE 70 (0)
           BNE NO70
           TFM CHAR,41         ,,, IF SO, MOVE TO CHARACTER CODE 41 (A)
     NO70  CM  CHAR,60         ,,, CHECK IF AT CHARACTER CODE 60
           BNE NO60
           AM  CHAR,2          ,,, IF SO, SKIP TWO CODES
     NO60  AM  I,1             ,,, INCREASE LOOP COUNTER
           C   I,SH            ,,, CHECK IF SHIFTED ENOUGH
           BE  OUT             ,,, IF SO, JUMP TO OUT
           B   SHIFT           ,,, OTHERWISE, SHIFT SOME MORE
     OUT   TF  PR,CHAR         ,,, MOVE CHARACTER TO OUTPUT
           WATYPR              ,,, PRINT CHARACTER
           TR  INP-1,INP+1     ,,, SHIFT INPUT STRING LEFT BY ONE CHARACTER
           B   LOOP            ,,, REPEAT LOOP FOR NEXT CHARACTER
     CHAR  DC  5,0             ,,, INPUT CHARACTER
     SH    DC  5,13            ,,, NUMBER OF CHARACTERS TO SHIFT BY
     I     DC  5,0             ,,, LOOP INDEX
     PR    DAC 2,A@            ,,, OUTPUT CHARACTER
     INP   DAC 20,
           DAC 20,
           DAC 20,
           DAC 20,
           DAC 1,@
           DENDSTART
