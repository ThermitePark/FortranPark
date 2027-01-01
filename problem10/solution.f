      PROGRAM P10
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare A, B, I, CNT
      INTEGER A, B, I, CNT
C     TODO: declare ISPRIM  (LOGICAL)
      LOGICAL ISPRIM
C     --- INPUT ---
C     TODO: read A, B
      READ(*, *) A, B
C     --- LOOP AND OUTPUT ---
C     TODO: start CNT from 0
      CNT = 0
C     TODO: loop I = A, B
      DO 10 I = A, B
C     TODO:   if ISPRIM(I) is true, write I and add 1 to CNT
        IF(ISPRIM(I)) then
		  WRITE(*, 110) I
		  CNT =CNT + 1
		END IF
   10 CONTINUE
      WRITE (*, 100) CNT

  100 FORMAT ('COUNT = ', I4)
C     TODO: add FORMAT statement 110
  110 FORMAT ('PRIME ', I4)
      END

C     --- FUNCTION: IS N A PRIME NUMBER? ---
      LOGICAL FUNCTION ISPRIM(N)
      IMPLICIT NONE
C     TODO: declare N, D
      INTEGER N,D
C     TODO: start ISPRIM from .FALSE.
      ISPRIM = .FALSE.
C     TODO: return at once if N is less than 2
      IF (N .LT. 2) return
C     TODO: loop D = 2, N - 1: return if D divides N  (use MOD)
	  DO 10 D = 2, N - 1
	    IF (MOD(N,D) .EQ. 0) return
   10 CONTINUE
C     TODO: set ISPRIM to .TRUE.
      ISPRIM = .TRUE.
      RETURN
      END