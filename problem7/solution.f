      PROGRAM P7
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare MAXN and set it to 100 with PARAMETER
      INTEGER MAXN
	  PARAMETER (MAXN = 100)
C     TODO: declare the array X(MAXN), and TOTAL, SQ, MEAN, STD  (REAL)
      REAL X(MAXN), TOTAL, SQ, MEAN, STD
C     TODO: declare N, I, ABOVE  (INTEGER)
      INTEGER N, I, ABOVE
C     --- INPUT ---
C     TODO: read N
      READ (*, *) N
C     TODO: loop: read X(I), one value per line
      DO 10 I = 1, N
	    READ (*, *) X(I)
   10 CONTINUE
C     --- CALCULATION ---
C     TODO: loop: add X(I) to TOTAL, then get MEAN
      TOTAL = 0.0
	  DO 20 I = 1, N
	    TOTAL = TOTAL + X(I)
   20 CONTINUE
      MEAN = TOTAL / REAL(N)
C     TODO: loop: add the squared difference to SQ, count ABOVE
      SQ = 0.0
	  ABOVE = 0
	  DO 30 I = 1, N
	    SQ = SQ + (X(I) - MEAN) ** 2
		IF (X(I) .GT. MEAN) ABOVE = ABOVE + 1
   30 CONTINUE
C     TODO: STD  (use SQRT)
      STD = SQRT(SQ/REAL(N))
C     --- OUTPUT ---
      WRITE (*, 100) MEAN
C     TODO: write STD, ABOVE
      WRITE (*, 110) STD
	  WRITE (*, 120) ABOVE
  100 FORMAT ('MEAN = ', F10.4)
C     TODO: add FORMAT statements 110, 120
  110 FORMAT ('STD = ', F10.4)
  120 FORMAT ('ABOVE = ', I4)
      END