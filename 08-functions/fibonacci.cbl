        IDENTIFICATION DIVISION.
        FUNCTION-ID FIB.
        DATA DIVISION.
          LOCAL-STORAGE SECTION.
            *> When USAGE is not specified, defaults to "IS DISPLAY"
            *> Which stores them in ram as ASCII/EBCDIC
            01 a   PIC 9(3) USAGE IS COMPUTATIONAL VALUE IS 0 .
            01 b   PIC 9(3) USAGE IS COMPUTATIONAL VALUE IS 1 .
            01 tmp PIC 9(3) USAGE IS COMPUTATIONAL VALUE IS 0 .

            01 i   PIC 9(3) USAGE IS COMPUTATIONAL.
          LINKAGE SECTION.
            01 num PIC 9(3) USAGE IS COMPUTATIONAL.
            01 res PIC 9(3) USAGE IS COMPUTATIONAL.
        PROCEDURE DIVISION
          USING BY REFERENCE num
          RETURNING res.
            IF num = 0 THEN
              GOBACK
            END-IF
            IF num = 1 THEN
              MOVE 1 TO res
              GOBACK
            END-IF

            PERFORM VARYING i FROM 1 BY 1 UNTIL i > num
              COMPUTE tmp = a + b
              MOVE b   TO a
              MOVE tmp TO b
            END-PERFORM

            MOVE a TO res.
          GOBACK.
        END FUNCTION FIB.

        IDENTIFICATION DIVISION.
        PROGRAM-ID. fibonacci .

        DATA DIVISION.
        WORKING-STORAGE SECTION.

        01 num PIC 9(3) VALUE  10 USAGE IS COMPUTATIONAL.
        01 i   PIC 9(3) VALUE   1 USAGE IS COMPUTATIONAL.

        PROCEDURE DIVISION.
        PERFORM VARYING i FROM 0 BY 1 UNTIL i > num
          DISPLAY "FIBONACCI(" i ") = " FUNCTION FIB(i)
        END-PERFORM

        STOP RUN.
        END PROGRAM fibonacci.
