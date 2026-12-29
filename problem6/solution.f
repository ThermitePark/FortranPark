      PROGRAM P6
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare A, B, X, Y, R, LCM, STEPS
      INTEGER A, B, X, Y, R, LCM, STEPS
C     --- INPUT ---
C     TODO: read A, B
      READ (*, *) A, B
C     TODO: copy A to X and B to Y, set STEPS to 0
      X = A
	  Y = B
	  STEPS = 0
C     --- LOOP: REPEAT WHILE Y IS NOT 0 ---
C     TODO: 10 IF (Y .EQ. 0) GOTO 20  (label 10 in columns 1-5)
   10 IF ( Y .EQ. 0) GOTO 20
		
C     TODO:   R = remainder of X / Y
        R = MOD(X,Y)
C     TODO:   move Y to X, then R to Y
        X = Y
		Y = R
C     TODO:   add 1 to STEPS
        STEPS = STEPS + 1
C     TODO:   GOTO 10
        GOTO 10
C     TODO: 20 CONTINUE
   20 CONTINUE
C     --- CALCULATION ---
C     TODO: LCM  (divide first, then multiply)
      LCM = A / X * B
C     --- OUTPUT ---
      WRITE (*, 100) X
C     TODO: write LCM, STEPS
      WRITE (*, 110) LCM
	  WRITE (*, 120) STEPS

  100 FORMAT ('GCD = ', I10)
C     TODO: add FORMAT statements 110, 120
  110 FORMAT ('LCM = ', I10)
  120 FORMAT ('STEPS = ', I10)
      END