C **********************************************************************
C F77 PROGRAM DEMONSTARTING MULTI-FILE PROJECTS
C **********************************************************************
      PROGRAM MAIN
      PARAMETER(N=5)
      DOUBLEPRECISION X(N)

C INIT ARRAY
      DO 20 I=1,N,1
       X(I)=I
20    CONTINUE

      CALL PRINT(X,N)

      STOP
      END
C **********************************************************************
