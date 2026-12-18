C **********************************************************************
C F77 SUBROUTINE PRINT ITOP ELEMENTS OF STACK(COMPLEX)
C FOR DEBUGGING
C WARNING USES IMPLICIT TYPING
C PAUSES FOR IX INPUT EVERY 20 LINES
C **********************************************************************
C LABELS USED:94999
C **********************************************************************
C CONSTANTS:NONE
C **********************************************************************
C VARIABLES:
C STACK:COMPLEX
C ITOP:TOP OF STACK
C IX:READ FROM USER TO CONTINUE
C **********************************************************************
      SUBROUTINE  PZSTACK(STACK,ITOP)
      COMPLEX STACK(*)

      IF(ITOP.EQ.0)THEN
       WRITE(*,*)'STACK IS EMPTY.'
       WRITE(*,*)
       RETURN
      ENDIF

      WRITE(*,*)'ITOP:',ITOP
      DO 94999 I=1,ITOP
       WRITE(*,*)'STACK(',I,'):',STACK(I)
       IF(MOD(I,20).EQ.0) READ(*,*)IX
94999 CONTINUE

      RETURN
      END
C **********************************************************************
