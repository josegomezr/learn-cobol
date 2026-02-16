       IDENTIFICATION DIVISION.
       PROGRAM-ID. numbers-and-vars.
        DATA DIVISION.
       WORKING-STORAGE SECTION.
      *> PICTURES have default usage => DISPLAY
      *>    Meaning that they're stored as ASCII/EBCDIC
      *>    And converted back to packed binary for computation.
        01 zero-to-nine PICTURE 9.
        01 zero-to-hundred PICTURE 99.
      *> USAGE COMPUTATIONAL tells the compiler to keep the value in
      *> binary and not ASCII/EBCDIC
        01 comp-zero-to-nine PICTURE 9 USAGE IS COMPUTATIONAL.
        01 comp-zero-to-binary PICTURE 9(4) USAGE IS BINARY.

        01 packed-flags.
          11 sign PICTURE BIT, 77 SYNC RIGHT
       PROCEDURE DIVISION.
            MOVE 3 to zero-to-nine
            display "zero-to-nine = " zero-to-nine
      *>    Overflowing the var keeps only the last digit
            MOVE 15 to zero-to-nine
            display "zero-to-nine = " zero-to-nine

            MOVE 3 to zero-to-hundred
            display "zero-to-hundred = " zero-to-hundred

      *>    Overflowing the var keeps only the last digit
            MOVE 15 to comp-zero-to-nine
            display "comp-zero-to-nine = " comp-zero-to-nine

       STOP RUN.
       END PROGRAM numbers-and-vars.
