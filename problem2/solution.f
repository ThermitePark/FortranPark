      PROGRAM P2
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare A, B, SUM, DIFF, PROD, QUOT, REM, SQUARE
      INTEGER A, B, SUM, DIFF, PROD, QUOT, REM, SQUARE
C     TODO: declare RATIO  (REAL)
      REAL RATIO
C     --- INPUT ---
C     TODO: read A, B
      READ(*, *) A, B
C     --- CALCULATION ---
C     TODO: SUM, DIFF, PROD
      SUM = A + B
	  DIFF = A - B
	  PROD = A * B
C     TODO: QUOT, REM  (use MOD)
      QUOT = A / B
      REM = MOD(A,B)
C     TODO: RATIO  (convert to REAL before dividing)
      RATIO = REAL(A)/REAL(B)
C     TODO: SQUARE  (use **)
      SQUARE = A ** 2
C     --- OUTPUT ---
      WRITE (*, 100) SUM
C     TODO: write DIFF, PROD, QUOT, REM, RATIO, SQUARE
      WRITE (*, 110) DIFF
	  WRITE (*, 120) PROD
	  WRITE (*, 130) QUOT
	  WRITE (*, 140) REM
	  WRITE (*, 150) RATIO
	  WRITE (*, 160) SQUARE
	  
  100 FORMAT ('SUM = ', I8)
C     TODO: add FORMAT statements 110, 120, 130, 140, 150, 160
  110 FORMAT ('DIFF = ', I8)
  120 FORMAT ('PROD = ', I8)
  130 FORMAT ('QUOT = ', I8)
  140 FORMAT ('REM = ', I8)
  150 FORMAT ('RATIO = ', F10.4)
  160 FORMAT ('SQUARE = ', I8)
	 
	  END