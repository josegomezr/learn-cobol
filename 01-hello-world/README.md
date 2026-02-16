# Hello World in COBOL

From Wikiversity

> When COBOL was originally developed, computer programs were written on
  80-column punch cards. The language still contains artifacts of that
  column orientation. In the punch card era, programs were often
  written by hand on 80-column coding sheets that corresponded to the
  80-columns of each punch card. 

For COBOL < 2012
```
......<--------   1-6: Sequence number area 
||||||.<-------     7: Indicator area (source, comment, continuation, etc.)
|||||||.<------  8-11: Area A: Beginning of all divisions, sections & paragraphs 
||||||||   .-<- 12-72: Area B: Beginning of all other statements
||||||||   |
||||||||   |
||||||||   |
||||||||   |
||||||||   |
||||||v|   .-----------------------------------------------------------.
vvvvvv v   vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
010000 IDENTIFICATION DIVISION.
100000 PROGRAM-ID. hello-world.
100010 PROCEDURE DIVISION.
100011*> program start
100020      DISPLAY "Hello World!".
100011*> program end
100030 STOP RUN.
100040 END PROGRAM hello-world.
```

For COBOL >= 2012 (and what I'll dare to call modern COBOL compilers)
area A, B are joint and lines can be longer than 72 columns.

I'll try to stick to the old-style (max 72-cols) as much as possible but
drop the sequence numbers [leave it empty], some compilers do need it,
but we'll cross that bridge when we get there.
