C **********************************************************************
C F77 PROGRAM TEST SWAP OF 2 REAL VARIABLES 
      PROGRAM RTEST
      WRITE(*,*)'RM,RN:'
      READ(*,*)RM,RN

      WRITE(*,*)'RM:',RM,'RN',RN
      CALL RSWAP(RM, RN)
      WRITE(*,*) 'RM:',RM,'RN:',RN

      STOP
      END
C **********************************************************************
