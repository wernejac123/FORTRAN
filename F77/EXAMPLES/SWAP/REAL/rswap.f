C **********************************************************************
C F77 SUBROUTINE SWAP 2 REAL VARIABLES
C **********************************************************************
C VARIABLES:
C (ALL REAL)
C RA,RB:VARIABLES TO SWAP SO THAT RA=RB AND RB=RA
C RTMP:TEMPORARY STORAGE
C **********************************************************************
      SUBROUTINE RSWAP(RA,RB)
      RTMP = RA
      RA = RB
      RB = RTMP
      RETURN
      END
C **********************************************************************
