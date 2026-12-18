C **********************************************************************
C F77 SUBROUTINE POP STACK (REAL)
C WARNING USES IMPLICIT TYPING
C USE ANOTHER REAL VALUE IN MAIN PROGRAM (RTEMP) FOR STORING VALUE 
C POPPED OFF STACK
C **********************************************************************
C LABELS USED:NONE
C **********************************************************************
C CONSTANTS:NONE
C **********************************************************************
C VARIABLES:
C STACK:REAL STACK
C ITOP:TOP OF STACK
C RX:STORE VALUE POPPED OFF STACK 
C **********************************************************************
      SUBROUTINE RPOP(STACK,ITOP,RX)
      REAL STACK(*)
      
      IF(ITOP.EQ.0)THEN
       WRITE(*,*)'STACK IS EMPTY.'
       WRITE(*,*)
       RETURN
      ENDIF

      RX=STACK(ITOP)
      STACK(ITOP)=0.0
      ITOP=ITOP-1
      WRITE(*,*)'POPPED ',RX,' OFF STACK'

      RETURN
      END
C **********************************************************************
