C **********************************************************************
C F77 SUBROUTINE SWAP 2 INTEGERS
C **********************************************************************
C VARIABLES:
C IA,IB:VARIABLES TO SWAP SO THAT IA=IB AND IB=IA
C ITMP:TEMPORARY STORAGE
C **********************************************************************
      SUBROUTINE ISWAP(IA,IB)
      ITMP = IA
      IA = IB
      IB = ITMP
      RETURN
      END
C **********************************************************************
