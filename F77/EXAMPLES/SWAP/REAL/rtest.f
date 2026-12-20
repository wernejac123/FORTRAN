C **********************************************************************
C F77 PROGRAM TEST SWAP OF INTEGERS 
      PROGRAM RTEST
      WRITE(*,*)'RM,RN:'
      READ(*,*)RM,RN

      WRITE(*,*)'RM:',RM,'RN',RN
      CALL RSWAP(RM, RN)
      WRITE(*,*) 'RM:',RM,'RN:',RN

      STOP
      END
C **********************************************************************
