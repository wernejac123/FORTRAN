C **********************************************************************
C F77 PROGRAM DEMONSTRATING FUNCTIONS
C EXAMPLE ONLY. SHOULD USE +,-,/,* ... INSTEAD
C **********************************************************************
      PROGRAM FUNC2
C FUNCTIONS REQUIRE A VARIABLE TO BE DECLARED OF THE SAME NAME
      INTEGER MUL,SB

      WRITE(*,*) 'ENTER IX, IY:'
      READ(*,*)IX,IY
      WRITE(*,*)'MUL:',MUL(IX,IY)
      WRITE(*,*)'SUB:',SB(IX,IY)

      STOP
      END
C **********************************************************************
