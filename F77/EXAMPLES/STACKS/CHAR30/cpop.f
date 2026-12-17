C **********************************************************************
C F77 SUBROUTINE POP STACK(CHARACTER*30)
C WARNING USES IMPLICIT TYPING
C USE ANOTHER CHARACTER*30 VARIABLE(CTEMP) IN MAIN PROGRAM FOR STORING 
C VALUES POPPED OF STACK
C **********************************************************************
C LABELS USED:NONE
C **********************************************************************
C CONSTANTS:NONE
C **********************************************************************
C VARIABLES:
C STACK:CHARACTER*30 STACK
C ITOP:TOP OF STACK 
C CX:STORE VALUE POPPED OFF STACK
C **********************************************************************
      SUBROUTINE CPOP(STACK,ITOP,CX)
      CHARACTER*30 STACK(*)
      CHARACTER*30 CX
      
      IF(ITOP.EQ.0)THEN
       WRITE(*,*)'STACK IS EMPTY.'
       WRITE(*,*)
       RETURN
      ENDIF

      CX=STACK(ITOP)
      STACK(ITOP)=' '
      ITOP=ITOP-1
      WRITE(*,*)'POPPED ',CX,' OFF STACK'

      RETURN
      END
C **********************************************************************
