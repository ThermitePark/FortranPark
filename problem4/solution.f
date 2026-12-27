      PROGRAM P4
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare N, I, X, TOTAL, MAXV, MINV
      INTEGER N, I, X, TOTAL, MAXV, MINV
C     TODO: declare AVG  (REAL)
      REAL AVG
C     --- INPUT: N AND THE FIRST VALUE ---
C     TODO: read N
      READ (*, *) N
C     TODO: read X
      READ (*, *) X
C     TODO: start TOTAL, MAXV, MINV from the first X
      TOTAL = X
	  MAXV = X
	  MINV = X
C     --- LOOP: THE REMAINING VALUES ---
C     TODO: DO 10 I = 2, N
      DO 10 I = 2 , N
C     TODO:   read X, add it to TOTAL
	    READ (*, *) X
		TOTAL = TOTAL + X
C     TODO:   update MAXV, MINV  (use IF)
        IF (X .GT. MAXV) MAXV = X
		IF (X .LT. MINV) MINV = X
C     TODO: 10 CONTINUE  (label 10 goes in columns 1-5)
  10  CONTINUE
C     --- CALCULATION ---
C     TODO: AVG  (convert to REAL before dividing)
      AVG = REAL(TOTAL) / REAL(N)
C     --- OUTPUT ---
      WRITE (*, 100) TOTAL
C     TODO: write AVG, MAXV, MINV
      WRITE (*, 110) AVG
      WRITE (*, 120) MAXV
      WRITE (*, 130) MINV	  
  100 FORMAT ('TOTAL = ', I8)
C     TODO: add FORMAT statements 110, 120, 130
  110 FORMAT ('AVG = ', F12.4)
  120 FORMAT ('MAX = ', I8)
  130 FORMAT ('MIN = ', I8)
      END