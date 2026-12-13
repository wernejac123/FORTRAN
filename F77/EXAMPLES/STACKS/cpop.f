C **********************************************************************
C F77 SUBROUTINE POP STACK(CHARACTER*30)
C WARNING USES IMPLICIT TYPING
C **********************************************************************
C LABELS USED:NONE
C **********************************************************************
C CONSTANTS:NONE
C **********************************************************************
C VARIABLES:
C STACK:CHARACTER*30 STACK
C ITOP:TOP OF STACK 
C **********************************************************************
      SUBROUTINE CPOP(STACK,ITOP)
      CHARACTER*30 STACK(*)
      
      IF(ITOP.EQ.0)THEN
       WRITE(*,*)'STACK IS EMPTY.'
       WRITE(*,*)
       RETURN
      ENDIF

      STACK(ITOP)=' '
      ITOP=ITOP-1

      RETURN
      END
C **********************************************************************
