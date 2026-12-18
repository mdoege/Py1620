     START RCTY                ,,, RETURN CARRIAGE
           WATYMSG1            ,,, PRINT TITLE
           RCTY
           RCTY
     WAIT  AM  NUM,1           ,,, INCREASE SECRET NUMBER
           CM  NUM,101         ,,, CHECK IF LIMIT REACHED
           BNE SKIP
           TFM NUM,1           ,,, RESET NUM TO 1
     SKIP  BNI WAIT,100        ,,, WAIT FOR SENSE SWITCH 1
           WATYMSG2            ,,, PROMPT THE PLAYER
     ENTER RCTY
           RNTYGUESS-2         ,,, GET NUMBER FROM PLAYER
           C   GUESS,NUM       ,,, COMPARE NUMBERS
           RCTY
           BNE T1
           WATYMSG3            ,,, CORRECT GUESS
           H
     T1    BH  T2
           WATYMSG4            ,,, TOO LOW
           B   ENTER
     T2    WATYMSG5            ,,, TOO HIGH
           B   ENTER
           H
     NUM   DC  5,1             ,,, THE SECRET NUMBER
     GUESS DC  5,0             ,,, PLAYER GUESS
     MSG1  DAC 28,WELCOME TO GUESS THE NUMBER@
     MSG2  DAC 26,PLEASE ENTER A THREE-DIGIT
           DAC 26, NUMBER BETWEEN 1 AND 100@
     MSG3  DAC 22,CORRECT, YOU HAVE WON@
     MSG4  DAC 19,TOO LOW, TRY AGAIN@
     MSG5  DAC 20,TOO HIGH, TRY AGAIN@
           DENDSTART
