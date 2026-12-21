C **********************************************************************
C SUBROUTINE TO PRINT OBJ STRUCTURE ELEMENTS
      SUBROUTINE POBJ(A,I,D)
      CHARACTER A
      DOUBLEPRECISION D

      WRITE(*,'(A2,A)') 'A=',A
      WRITE(*,'(A2,I4)') 'I=',I
      WRITE(*,'(A2,F8.2)') 'D=',D

      RETURN
      END
C **********************************************************************
