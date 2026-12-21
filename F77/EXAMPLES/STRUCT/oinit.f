C **********************************************************************
C F77 SUBROUTINE INIT OBJECT
C **********************************************************************
C VARAIABLES:
C A:CHARACTER FIELD IN OBJECT (DEST)
C I:INTEGER FIELD IN OBJEECT (DEST)
C D:DOUBLE PRECISION FIELD IN OBJECT (DEST)
C X,IY,Z:VALUES TO SET FIELDS IN OBJECT WITH
C **********************************************************************
      SUBROUTINE OINIT(A,I,D,X,IY,Z)
      CHARACTER A
      DOUBLEPRECISION D
      CHARACTER X
      DOUBLEPRECISION Z

      A=X
      I=IY
      D=Z

      RETURN
      END
