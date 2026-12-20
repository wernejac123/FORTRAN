C **********************************************************************
C F77 SUBROUTINE SWAP 2 DOUBLEPRECISION VARIABLES
C **********************************************************************
C VARIABLES:
C A,B:VARIABLES TO SWAP SO THAT A=B AND B=A
C TMP:TEMPORARY STORAGE
C **********************************************************************
      SUBROUTINE DSWAP(A,B)
      DOUBLE PRECISION A,B,TMP

      TMP = A
      A = B
      B = TMP
      RETURN
      END
C **********************************************************************
