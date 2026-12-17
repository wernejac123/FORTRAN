C **********************************************************************
C F77 SUBROUTINE POP STACK(DOUBLEPRECISION)
C WARNING USES IMPLICIT TYPING
C USE ANOTHER DOUBLEPRECISION VALUE IN MAIN PROGRAM (DTEMP) FOR STORING
C VALUE POPPED OFF STACK
C **********************************************************************
C LABELS USED:NONE
C **********************************************************************
C CONSTANTS:NONE
C **********************************************************************
C VARIABLES:
C STACK:DOUBLEPRECISION STACK
C ITOP:TOP OF STACK 
C DX:STORE VALUE POPPED OFF STACK
C **********************************************************************
      SUBROUTINE DPOP(STACK,ITOP,DX)
      DOUBLEPRECISION STACK(*)
      DOUBLEPRECISION DX
      
      IF(ITOP.EQ.0)THEN
       WRITE(*,*)'STACK IS EMPTY.'
       WRITE(*,*)
       RETURN
      ENDIF

      DX=STACK(ITOP)
      STACK(ITOP)=0.0D0
      ITOP=ITOP-1
      WRITE(*,'(A6,X,D17.9,X,A9)')'POPPED',DX,'OFF STACK'

      RETURN
      END
C **********************************************************************
