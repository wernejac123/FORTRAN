C **********************************************************************
C F77 SUBROUTINE POP STACK
C USE ANOTHER INTEGER IN MAIN PROGRAM (ITEMP) FOR STORING VALUE POPPED
C OFF STACK
C WARNING USES IMPLICIT TYPING
C **********************************************************************
C LABELS USED:NONE
C **********************************************************************
C CONSTANTS:NONE
C **********************************************************************
C VARIABLES:
C STACK:INTEGER STACK
C ITOP:MARKS THE TOP OF STACK
C IX:STORE VALUE POPPED OFF STACK
C **********************************************************************
      SUBROUTINE IPOP(STACK,ITOP,IX)
      INTEGER STACK(*)
      
      IF(ITOP.EQ.0)THEN
       WRITE(*,*)'STACK IS EMPTY.'
       WRITE(*,*)
       RETURN
      ENDIF

      IX=STACK(ITOP)
      STACK(ITOP)=0
      ITOP=ITOP-1
      WRITE(*,*)'POPPED ',IX,' OFF STACK'

      RETURN
      END
C **********************************************************************
