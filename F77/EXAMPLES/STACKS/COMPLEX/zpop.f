C **********************************************************************
C F77 SUBROUTINE POP STACK(COMPLEX)
C WARNING USES IMPLICIT TYPING
C USE ANOTHER COMPLEX VARIABLE IN MAIN PROGRAM (ZTEMP) FOR STORING
C VALUE POPPED OFF STACK
C **********************************************************************
C LABELS USED:NONE
C **********************************************************************
C CONSTANTS:NONE
C **********************************************************************
C VARIABLES:
C STACK:COMPLEX STACK
C ITOP:TOP OF STACK 
C Z:STORE VALUE POPPED OFF STACK
C **********************************************************************
      SUBROUTINE ZPOP(STACK,ITOP,Z)
      COMPLEX STACK(*)
      COMPLEX Z
      
      IF(ITOP.EQ.0)THEN
       WRITE(*,*)'STACK IS EMPTY.'
       WRITE(*,*)
       RETURN
      ENDIF

      Z=STACK(ITOP)
      STACK(ITOP)=(0.0,0.0)
      ITOP=ITOP-1
      WRITE(*,*)'POPPED ',Z,' OFF STACK'

      RETURN
      END
C **********************************************************************
