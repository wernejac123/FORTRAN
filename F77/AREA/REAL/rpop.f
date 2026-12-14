C **********************************************************************
C F77 SUBROUTINE POP STACK (REAL)
C MODIFIED TO WORK WITH AREA PROGRAM
C ADDED X VARIABLE TO STORE ITEM POPPED
C WARNING USES IMPLICIT TYPING
C **********************************************************************
C LABELS USED:NONE
C **********************************************************************
C CONSTANTS:NONE
C **********************************************************************
C VARIABLES:
C STACK:REAL STACK
C X:STORE ITEM POPPED IN X
C ITOP:TOP OF STACK 
C **********************************************************************
      SUBROUTINE RPOP(STACK,ITOP,X)
      REAL STACK(*)
      
      IF(ITOP.EQ.0)THEN
       WRITE(*,*)'STACK IS EMPTY.'
       WRITE(*,*)
       RETURN
      ENDIF

      X=STACK(ITOP)
      STACK(ITOP)=0
      ITOP=ITOP-1

      RETURN
      END
C **********************************************************************
