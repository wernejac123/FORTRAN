C **********************************************************************
C F77 SUBROUTINE PUSH Z(COMPLEX) ONTO STACK  
C WARNING USES IMPLICIT TYPING
C **********************************************************************
C LABELS USED:NONE
C **********************************************************************
C CONSTANTS:NONE
C **********************************************************************
C VARIABLES:
C STACK:COMPLEX STACK
C ITOP:TOP OF STACK
C Z:COMPLEX VALUE TO PUSH
C **********************************************************************
      SUBROUTINE ZPUSH(STACK,N,ITOP,Z)
      COMPLEX STACK(*)
      COMPLEX Z

      IF(ITOP.GE.N)THEN
       WRITE(*,*)'STACK IS FULL.'
       WRITE(*,*)
       RETURN
      ENDIF
     
      ITOP=ITOP+1
      STACK(ITOP)=Z
      
      RETURN
      END
C **********************************************************************
