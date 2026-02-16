        IDENTIFICATION DIVISION.
        PROGRAM-ID. fibonacci .

        DATA DIVISION.
        WORKING-STORAGE SECTION.

        01 a   PIC 9(3) USAGE IS COMPUTATIONAL.
        01 b   PIC 9(3) USAGE IS COMPUTATIONAL.
        01 tmp PIC 9(3) USAGE IS COMPUTATIONAL.

        01 i   PIC 9(3) USAGE IS COMPUTATIONAL.
        01 num PIC 9(3) USAGE IS COMPUTATIONAL.

        PROCEDURE DIVISION.

        main. 
          PERFORM initialize-vars.
          PERFORM compute-fibonacci.
          STOP RUN.

        initialize-vars.
          MOVE 0  TO a.
          MOVE 1  TO b.
          MOVE 0  TO tmp.
          MOVE 1  TO i.
          MOVE 10 TO num.

        compute-fibonacci.
          PERFORM VARYING i FROM 0 BY 1 UNTIL i >= num
            COMPUTE tmp = a + b
            MOVE b   TO a
            MOVE tmp TO b
            DISPLAY "FIBONACCI(" i ") = " a
          END-PERFORM.

        *> DISPLAY "FIBONACCI(" num ") = " a

        END PROGRAM fibonacci.
