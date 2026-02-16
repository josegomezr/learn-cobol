        IDENTIFICATION DIVISION.
        PROGRAM-ID. fibonacci .

        DATA DIVISION.
        WORKING-STORAGE SECTION.

        01 a   PIC 9(3) USAGE IS COMPUTATIONAL VALUE 0 .
        01 b   PIC 9(3) USAGE IS COMPUTATIONAL VALUE 1 .
        01 tmp PIC 9(3) USAGE IS COMPUTATIONAL VALUE 0 .

        01 i   PIC 9(3) USAGE IS COMPUTATIONAL VALUE 1 .
        01 num PIC 9(3) USAGE IS COMPUTATIONAL VALUE 10 .

        PROCEDURE DIVISION.
        PERFORM VARYING i FROM 0 BY 1 UNTIL i >= num
          COMPUTE tmp = a + b
          MOVE b   TO a
          MOVE tmp TO b
          DISPLAY "FIBONACCI(" i ") = " a
        END-PERFORM

        *> DISPLAY "FIBONACCI(" num ") = " a

        STOP RUN.
        END PROGRAM fibonacci.
