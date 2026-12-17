C ********************************************************************** 
C F77 PROGRAM TEST CHARACTER*30 STACK
C WARNING USES IMPLICIT TYPING
C **********************************************************************
C SUBROUTINES: 
C SUBROUTINE CPOP(STACK,ITOP,CX):POP STACK LABELS:NONE
C SUBROUTINE CPUSH(STACK,ITOP,IX):PUSH X ONTO STACK LABELS:NONE
C SUBROUTINE PCSTACK(STACK,TOP):PRINT STACK(CHARACTER*30) LABELS:95999
C **********************************************************************
C FUNCTIONS:NONE
C * ********************************************************************
C LABELS:10000,19999
C *********************************************************************
C CONSTANTS:
C N1:ELEMENTS IN STACK DSTACK1
C **********************************************************************
C VARIABLES:
C CSTACK1(IN1):CHARACTER*30 STACK (100 ELEMENTS)
C ITOP1:TOP OF CSTACK1
C X:VALUE TO PUSH ONTO STACK (CHARACTER*30)
C CTEMP:TEMPORARILY STORE VALUES POPPED OFF STACK
C **********************************************************************
      PROGRAM CTEST
      PARAMETER(N1=100)
      CHARACTER*30 CSTACK1(N1),X,CTEMP
      ITOP1=0
C **********************************************************************
C MENU1
10000 WRITE(*,*)'1. PUSH X ONTO STACK'
      WRITE(*,*)'2. POP STACK'
      WRITE(*,*)'3. PRINT STACK'
      WRITE(*,*)'4. QUIT'

      READ(*,*)IN
      IF(IN.EQ.1)THEN
       WRITE(*,*)'X(CHARACTER*30):'
       READ(*,*)X
       WRITE(*,*)'PUSHING ',X,' ONTO THE STACK.'
       CALL CPUSH(CSTACK1,N1,ITOP1,X)
      ELSEIF(IN.EQ.2)THEN
       WRITE(*,*)'POPPING STACK'
       CALL CPOP(CSTACK1,ITOP1,CTEMP)
      ELSEIF(IN.EQ.3)THEN
       CALL PCSTACK(CSTACK1,ITOP1)  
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
