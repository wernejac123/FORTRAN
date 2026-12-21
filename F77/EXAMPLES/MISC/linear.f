C **********************************************************************
C PROGRAM TO SHOW TABLE OF LINEAR EQUATIONS
C Y=MX+B
C **********************************************************************
C NOTE TO SELF:THIS COULD BE A BASE OF A MORE INTERESTING LINEAR
C PROGRAM SUCH AS ADDING LINEAR REGRESSION, OR MAKING IT 
C SOLVE/GRAPH LINEAR EQUATIONS
C BUG FIX TO OLD LINEAR.F PROGRAM from Fortran-77 REPO
C ALSO CHANGED FORMAT TO D17.9
C **********************************************************************
      PROGRAM LINEAR
      DOUBLE PRECISION B,M,X,Y,LOW,UPP,SCALE

      WRITE(*,*) 'ENTER M,B,LOW,UPP,SCALE:'
      READ (*,*) M,B,LOW,UPP,SCALE
  
      X=LOW  
      WRITE(*,*)'X  Y'
10    IF(X.LE.UPP)THEN
       Y=M*X+B
       WRITE(*,20)X,Y
       X=X+SCALE      
       GOTO 10
      ENDIF

20    FORMAT('X=',D17.9,X,'Y=',D17.9)
      STOP
      END
