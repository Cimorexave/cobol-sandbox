       IDENTIFICATION DIVISION.
       PROGRAM-ID. SUBPROG.

       DATA DIVISION.
       LINKAGE SECTION.
      
      * 1. Define a place to receive the pointer VALUE passed from MAINPROG
       01  RECEIVED-PTR-VALUE PIC X(8). *> <-- Must match size of DYN-PTR

      * 2. Define the structure as BASED, ready to be pointed to
       01  DYN-DATA-REF BASED.         *>  <-- Must be BASED
           05  DDS-FIELD-A   PIC X(10).
           05  DDS-FIELD-B   PIC 9(5).
           
       PROCEDURE DIVISION USING RECEIVED-PTR-VALUE.
      *SUB-LOGIC.
      * --- Dereference/Access ---
      * Map the received address (pointer value) to the BASED structure
           SET ADDRESS OF DYN-DATA-REF TO RECEIVED-PTR-VALUE
           
           DISPLAY 'SUBPROG: Received Data: ' DDS-FIELD-A ' / ' DDS-FIELD-B
           
      * --- Modify Data ---
      * Now we are directly modifying the memory allocated in MAINPROG
           MOVE 'SUB MODIFIED' TO DDS-FIELD-A
           ADD 500 TO DDS-FIELD-B
           
           DISPLAY 'SUBPROG: Data Modified To: ' DDS-FIELD-A ' / ' DDS-FIELD-B
           
           EXIT PROGRAM.