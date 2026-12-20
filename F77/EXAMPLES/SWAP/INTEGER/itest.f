C **********************************************************************
C F77 PROGRAM TEST SWAP OF INTEGERS 
      PROGRAM ITEST
      WRITE(*,*)'M,N:'
      READ(*,*)M,N

      WRITE(*,*)'M:',M,'N',N
      CALL ISWAP(M, N)
      WRITE(*,*) 'M:',M,'N:',N

      STOP
      END
C **********************************************************************
