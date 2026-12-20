C *********************************************************************
C F77 SUBROUTINE TO PRINT AN ARRAY (DOUBLEPRECISION) 
C *********************************************************************
      SUBROUTINE PRINT(X,N)
      DOUBLEPRECISION X(*)

      DO 10 I=1,N,1
      WRITE(*,*)X(I)
10    CONTINUE

      RETURN
      END
C **********************************************************************
