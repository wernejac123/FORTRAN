C **********************************************************************
C SUBROUTINE TO CALCULATE XNEG,XPOS of QUADRATIC EQUATION
C ALLOWS COMPLEX ANSWERS
C **********************************************************************
C VARIABLES:
C A,B,C:COEFFICIENTS IN Y=Ax**2+BX+C
C XPOS,XNEG:QUADRATIC EQUATION GIVES 2 ANSWERS
C *********************************************************************
      SUBROUTINE CDQ(A,B,C)
      COMPLEX XNEG,XPOS
      COMMON /X/ XNEG,XPOS

      XNEG=(CMPLX(-B)-CSQRT(CMPLX((B*B)-(4.0*A*C))))/CMPLX(2.0*A)
      XPOS=(CMPLX(-B)+CSQRT(CMPLX((B*B)-(4.0*A*C))))/CMPLX(2.0*A)

      RETURN
      END
C END OF CDQ
