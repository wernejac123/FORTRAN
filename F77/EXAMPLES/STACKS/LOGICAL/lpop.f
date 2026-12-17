C **********************************************************************
C F77 SUBROUTINE POP STACK (LOGICAL)
C WARNING USES IMPLICIT TYPING
C USE ANOTHER LOGICAL VALUE IN MAIN PROGRAM (LTEMP) FOR STORING VALUES
C POPPED OFF STACK 
C **********************************************************************
C LABELS USED:NONE
C **********************************************************************
C CONSTANTS:NONE
C **********************************************************************
C VARIABLES:
C STACK:LOGICAL STACK
C ITOP:TOP OF STACK
C LX:STORE VALUE POPPED OFF STACK 
C **********************************************************************
      SUBROUTINE LPOP(STACK,ITOP,LX)
      LOGICAL STACK(*)
      LOGICAL LX
      
      IF(ITOP.EQ.0)THEN
       WRITE(*,*)'STACK IS EMPTY.'
       WRITE(*,*)
       RETURN
      ENDIF

      LX=STACK(ITOP)
      STACK(ITOP)=.FALSE.
      ITOP=ITOP-1
      WRITE(*,*)'POPPED ',LX,' OFF STACK'

      RETURN
      END
C **********************************************************************
