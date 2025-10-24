       IDENTIFICATION DIVISION.
       PROGRAM-ID. MAINPROG.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       
      * 1. Define the pointer variable
       01  DYN-PTR      USAGE POINTER.
       
      * 2. Define a placeholder structure to pass the pointer value itself
      * (We pass the address of the pointer, not the data it points to)
       01  PTR-TO-PASS  PIC X(8). *>  <-- Size depends on architecture (often 8 bytes for pointers)

       PROCEDURE DIVISION.
      *MAIN-LOGIC.
      * --- Dynamic Allocation ---
      * Allocate 50 bytes (enough for DDS-FIELD-A (10) + DDS-FIELD-B (5 packed/5 display) + padding)
      * For simplicity, we'll allocate enough for the structure, or use a specific byte count.
      
      * A safer bet is to allocate enough space for the structure's *maximum possible* size, 
      * or use system-specific byte allocation if precise sizing is complex.
      * Assuming the structure is about 15 bytes for simplicity here:
           ALLOCATE DYNAMIC-DATA-STRUCTURE INITIALIZED RETURNING DYN-PTR           
           IF DYN-PTR = NULL
               DISPLAY "ERROR: Memory allocation failed!"
               STOP RUN
           END-IF.
           
      * --- Data Setup & Pointer Preparation ---
      * We need to set the actual data using the pointer in WS, then pass the pointer's value
           SET ADDRESS OF DYNAMIC-DATA-STRUCTURE TO DYN-PTR
           
           MOVE 'MAIN START' TO DDS-FIELD-A
           MOVE 10000 TO DDS-FIELD-B
           
           DISPLAY 'MAINPROG: Initial Data Set: ' DDS-FIELD-A ' / ' DDS-FIELD-B
           
      * --- Prepare to Pass the Pointer ---
      * We move the actual pointer *value* into a simple field that the subprogram can accept
           MOVE DYN-PTR TO PTR-TO-PASS
           
      * --- Call Subprogram ---
           CALL 'SUBPROG' USING PTR-TO-PASS
           
      * --- Check Results ---
           SET ADDRESS OF DYNAMIC-DATA-STRUCTURE TO DYN-PTR  *> <-- Re-establish address link after return
           DISPLAY 'MAINPROG: Data After Subprogram: ' DDS-FIELD-A ' / '
            DDS-FIELD-B.
           
           FREE DYNAMIC-DATA-STRUCTURE *>  <-- Release memory
           MOVE NULL TO DYN-PTR        *>  <-- Clear pointer
           STOP RUN.