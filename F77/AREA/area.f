C **********************************************************************
C F77 PROGRAM TO CALCULATE AREA AND PERIMETER OF SQUARE,RECTANGLE,
C TRIANGLE,OR CIRCLE
C WARNING USES IMPLICIT TYPINTG
C **********************************************************************
C VARIABLES
C FOR SHAPES:
C A,B,C:SIDES
C H:HEIGHT (FOR TRIANGLE)
C AR:AREA
C PR:PERIMETER(CIRCUMFERENCE FOR CIRCLE)
C R:RADIUS (FOR CIRCLE)
C **********************************************************************
C FOR STACK (REAL) 
C N1:ELEMENTS IN STACK1
C ITOP1:TOP OF STACK1
C STACK1(A1):REAL STACK
C TEMP:TEMPORARILY HOLD VALUES POPPED OF STACK
C **********************************************************************
C CONSTANTS PI (FOR CIRCLE)
C **********************************************************************
      PROGRAM AREA
      PARAMETER(PI=3.141592654,N1=100)
      REAL STACK1(N1)
      ITOP1=0
C **********************************************************************
C MENU
100   WRITE(*,*)'1. SQUARE'
      WRITE(*,*)'2. RECTANGLE'
      WRITE(*,*)'3. TRIANGLE'
      WRITE(*,*)'4. CIRCLE'
      WRITE(*,*)'5. PUSH AR AND PR ONTO STACK'
      WRITE(*,*)'6. EMPTY STACK AND CALC TOTAL PERIMETER AND AREA'
      WRITE(*,*)'7. QUIT'
C ********************************************************************** 
200   READ(*,*)IN
      IF(IN.EQ.1)THEN
       WRITE(*,*)'A:'
       READ(*,*)A
       PR=4.0*A
       AR=A*A
      ELSEIF(IN.EQ.2)THEN
       WRITE(*,*)'A,B:'
       READ(*,*)A,B
       PR=2.0*(A+B)
       AR=A*B
      ELSEIF(IN.EQ.3)THEN
       WRITE(*,*)'A,B,C,H:'
       READ(*,*)A,B,C,H
       PR=A+B+C
       AR=.5*B*H
      ELSEIF(IN.EQ.4)THEN
       WRITE(*,*)'R'
       READ(*,*)R
       PR=2.0*PI*R
       AR=PI*(R*R)
      ELSEIF(IN.EQ.5)THEN
C PUSH PERIMETER 1ST THEN AREA (2 PUSHES, 2 POPS)
       CALL RPUSH(STACK1,N1,ITOP1,PR)
       WRITE(*,*)'PUSHED PR ONTO STACK'
       CALL RPUSH(STACK1,N1,ITOP1,AR)
       WRITE(*,*)'PUSHED AR ONTO STACK'
C DEBUGGING ONLY
       WRITE(*,*)'DEBUGGING:TEST PRINT STACK1'
       CALL PRSTACK(STACK1,ITOP1)
      ELSEIF(IN.EQ.6)THEN
       I=1
       PR=0.0
       AR=0.0
300    IF(ITOP1.NE.0)THEN
C POP IN REVERSE ORDER
        CALL RPOP(STACK1,ITOP1,TEMP)
        AR=AR+TEMP
        CALL RPOP(STACK1,ITOP1,TEMP)
        PR=PR+TEMP
        GOTO 300
       ENDIF     
      ELSEIF(IN.EQ.7)THEN
       GOTO 999
      ELSE
       WRITE(*,*)'INVALID'
       GOTO 200
      ENDIF

      WRITE(*,950)PR
      WRITE(*,975)AR
      GOTO 100

950   FORMAT('PERIMETER:',X,F9.2)
975   FORMAT('AREA:',X,F9.2)
999   STOP
      END
