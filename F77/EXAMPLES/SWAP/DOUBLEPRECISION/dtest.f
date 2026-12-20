C **********************************************************************
C F77 PROGRAM TEST SWAP OF 2 DOUBLEPRECISION VARIABLES 
      PROGRAM DTEST
      DOUBLEPRECISION M,N 

      WRITE(*,*)'M,N(DOUBLEPRECISION):'
      READ(*,*)M,N

      WRITE(*,100)M,N
      CALL DSWAP(M,N)
      WRITE(*,100) M,N

100   FORMAT('M:',D17.9,'N:',D17.9)
      STOP
      END
C **********************************************************************
