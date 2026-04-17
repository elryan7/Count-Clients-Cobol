       IDENTIFICATION DIVISION.
       PROGRAM-ID. COUNTCLIENTS.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT CLIENT-FILE ASSIGN TO "clients.txt"
           ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD  CLIENT-FILE.
       01  CLIENT-RECORD      PIC X(100).

       WORKING-STORAGE SECTION.
       01  EOF-FLAG           PIC X VALUE "N".
       01  COUNTER            PIC 9(5) VALUE 0.

       PROCEDURE DIVISION.
           OPEN INPUT CLIENT-FILE.

           PERFORM UNTIL EOF-FLAG = "Y"
               READ CLIENT-FILE
                   AT END
                       MOVE "Y" TO EOF-FLAG
                   NOT AT END
                       ADD 1 TO COUNTER
               END-READ
           END-PERFORM.

           CLOSE CLIENT-FILE.

           DISPLAY "Number of clients: " COUNTER.
           STOP RUN.
