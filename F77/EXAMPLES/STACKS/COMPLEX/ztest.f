C ********************************************************************** 
C F77 PROGRAM TEST COMPLEX STACK
C WARNING USES IMPLICIT TYPING
C **********************************************************************
C SUBROUTINES: 
C SUBROUTINE ZPOP(STACK,ITOP,Z):POP STACK LABELS:NONE
C SUBROUTINE ZPUSH(STACK,ITOP,Z):PUSH Z ONTO STACK LABELS:NONE
C SUBROUTINE PZSTACK(STACK,TOP):PRINT STACK(COMPLEX) LABELS:94999
C **********************************************************************
C FUNCTIONS:NONE
C * ********************************************************************
C LABELS:10000,19999
C *********************************************************************
C CONSTANTS:
C N1:ELEMENTS IN STACK ZSTACK1
C **********************************************************************
C VARIABLES:
C ZSTACK1(IN1):COMPLEX STACK(100 ELEMENTS)
C ITOP1:TOP OF ZSTACK1
C Z:VALUE TO PUSH ONTO STACK
C ZTEMP:TEMPORARILY STORE VALUES POPPED OFF STACK
C **********************************************************************
      PROGRAM DTEST
      PARAMETER(N1=100)
      COMPLEX ZSTACK1(N1),Z,ZTEMP
      ITOP1=0
C **********************************************************************
C MENU1
10000 WRITE(*,*)'1. PUSH X ONTO STACK'
      WRITE(*,*)'2. POP STACK'
      WRITE(*,*)'3. PRINT STACK'
      WRITE(*,*)'4. QUIT'

      READ(*,*)IN
      IF(IN.EQ.1)THEN
       WRITE(*,*)'Z COMPLEX:(REAL,IMAG):'
       READ(*,*)Z
       WRITE(*,*)'PUSHING ',Z,' ONTO THE STACK.'
       CALL ZPUSH(ZSTACK1,N1,ITOP1,Z)
      ELSEIF(IN.EQ.2)THEN
       WRITE(*,*)'POPPING STACK'
       CALL ZPOP(ZSTACK1,ITOP1,ZTEMP)
      ELSEIF(IN.EQ.3)THEN
       CALL PZSTACK(ZSTACK1,ITOP1)  
      ELSEIF(IN.EQ.4)THEN
       GOTO 19999
      ELSE 
       WRITE(*,*)'INVALID'
       GOTO 10000
      ENDIF
      GOTO 10000
C **********************************************************************
19999 STOP
      END
C **********************************************************************
