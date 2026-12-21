C  F77 PROGRAM DEMONSTARTING STRUCTURES
C **********************************************************************
C STRUCTURES AREN'T A STANDARD FEATURE IN FORTRAN 77
C THIS WAS COMPILED WITH GFORTRAN IN LINUX
C COMPILES IN FREEDOS TOO
C **********************************************************************
      PROGRAM STRUCT

      STRUCTURE /OBJ/
         CHARACTER A
         INTEGER I
         DOUBLEPRECISION D
      END STRUCTURE

      RECORD /OBJ/ OBJ1,OBJ2,OBJ3

C INIT OBJECTS
       CALL OINIT(OBJ1.A,OBJ1.I,OBJ1.D,'A',6,69.0D0)
       CALL OINIT(OBJ2.A,OBJ2.I,OBJ2.D,'B',12,56.7D0)

C INIT OBJ3 (W/O SUBROUTINE)
      OBJ3.A='C'
      OBJ3.I=35
      OBJ3.D=99.3

C PRINT OBJ STRUCTURES
      WRITE(*,*) 'OBJ1' 
      CALL POBJ(OBJ1.A,OBJ1.I,OBJ1.D)
      WRITE(*,*)
      WRITE(*,*) 'OBJ2'
      CALL POBJ(OBJ2.A,OBJ2.I,OBJ2.D)
      WRITE(*,*)
      WRITE(*,*) 'OBJ3'
      CALL POBJ(OBJ3.A,OBJ3.I,OBJ3.D)

      STOP
      END
C **********************************************************************
