       IDENTIFICATION DIVISION.
       PROGRAM-ID. fizzbuzz .
        DATA DIVISION.
       WORKING-STORAGE SECTION.
            01 i PIC 999 VALUE  0 .
       PROCEDURE DIVISION.
          PERFORM VARYING i FROM 1 BY 1 UNTIL i > 100
            IF FUNCTION MOD(i, 3) = 0 AND FUNCTION MOD(i, 5) = 0
            THEN
              DISPLAY "FIZZBUZZ"
            ELSE IF FUNCTION MOD(i, 3) = 0
            THEN
              DISPLAY "FIZZ"
            ELSE IF FUNCTION MOD(i, 5) = 0
            THEN
              DISPLAY "BUZZ"
            ELSE
              DISPLAY ""
            END-IF
          END-PERFORM
       STOP RUN.
       END PROGRAM fizzbuzz.
