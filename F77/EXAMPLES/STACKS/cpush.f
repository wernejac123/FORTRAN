C **********************************************************************
C F77 SUBROUTINE PUSH X (CHARACTER*30) ONTO STACK  
C WARNING USES IMPLICIT TYPING
C **********************************************************************
C LABELS USED:NONE
C **********************************************************************
C CONSTANTS:NONE
C **********************************************************************
C VARIABLES:
C STACK:CHARACTER*30 STACK
C ITOP:TOP OF STACK
C X:VALUE TO PUSH(CHARACTER*30
C **********************************************************************
      SUBROUTINE CPUSH(STACK,N,ITOP,X)
      CHARACTER*30 STACK(*)
      CHARACTER*30 X

      IF(ITOP.GE.N)THEN
       WRITE(*,*)'STACK IS FULL.'
       WRITE(*,*)
       RETURN
      ENDIF
     
      ITOP=ITOP+1
      STACK(ITOP)=X
      
      RETURN
      END
C **********************************************************************
