C **********************************************************************
C PROGRAM TO CALCULATE X VALUES OF QUADRATIC EQUATION
C **********************************************************************
C SUBROUTINES:
C SUBROUTINE CDQ(A,B,C):CALCULATE QUADRATIC FORMULA
C **********************************************************************
C VARIABLES:
C A,B,C:COEFFICIENTS IN Y=AX**2+BX+C
C XNEG,XPOS:QUADRATIC FORMULA GIVES 2 ANSWERS

      PROGRAM CQUAD
      COMPLEX XNEG,XPOS
      COMMON /X/ XNEG,XPOS

C GET A,B,C
      WRITE(*,*) 'A,B,C:'
      READ(*,*) A,B,C

      CALL CDQ(A,B,C)
      WRITE(*,*)'XNEG=',XNEG
      WRITE(*,*)'XPOS=',XPOS
      STOP
      END
C **********************************************************************
