C **********************************************************************
C F77 SUBROUTINE PRINT ITOP ELEMENTS OF STACK(CHARACTER*30)
C FOR DEBUGGING 
C IF NOT EMPTY
C WARNING USES IMPLICIT TYPING
C PAUSES FOR IX INPUT EVERY 20 LINES
C **********************************************************************
C LABELS USED:95999
C **********************************************************************
C CONSTANTS:NONE
C **********************************************************************
C VARIABLES:
C STACK:STACK (TYPE DOUBLEPRECISION)
C ITOP:TOP OF STACK
C IX:READ FROM USER TO CONTINUE
C **********************************************************************
      SUBROUTINE  PCSTACK(STACK,ITOP)
      CHARACTER*30 STACK(*)

      IF(ITOP.EQ.0)THEN
       WRITE(*,*)'STACK IS EMPTY.'
       WRITE(*,*)
       RETURN
      ENDIF

      WRITE(*,*)'ITOP:',ITOP
      DO 95999 I=1,ITOP
       WRITE(*,'(A6,I4,A2,A30)')'STACK(',I,'):',STACK(I)
       IF(MOD(I,20).EQ.0) READ(*,*)IX
95999 CONTINUE

      RETURN
      END
C **********************************************************************
