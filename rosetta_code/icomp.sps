     START RCTY                ,,, RETURN CARRIAGE
           WATYMSG1            ,,, PRINT TITLE
           RCTY
           RCTY
     ENTER WATYMSG2            ,,, PROMPT THE PLAYER
           RCTY
           RNTYNUM1-4          ,,, GET NUMBER FROM PLAYER
           WATYMSG3            ,,, PROMPT THE PLAYER
           RCTY
           RNTYNUM2-4          ,,, GET NUMBER FROM PLAYER
           C   NUM1,NUM2       ,,, COMPARE NUMBERS
           RCTY
           BNE T1
           WATYMSG4            ,,, EQUAL
           B   END
     T1    BH  T2
           WATYMSG5            ,,, SMALLER
           B   END
     T2    WATYMSG6            ,,, GREATER
     END   RCTY
           RCTY
           B   ENTER
           H
     NUM1  DC  6,0
     NUM2  DC  6,0
     MSG1  DAC 19,INTEGER COMPARISON@
     MSG2  DAC 21,ENTER FIRST NUMBER A@
     MSG3  DAC 22,ENTER SECOND NUMBER B@
     MSG4  DAC 18,A AND B ARE EQUAL@
     MSG5  DAC 17,A IS LESS THAN B@
     MSG6  DAC 20,A IS GREATER THAN B@
           DENDSTART
