      PROGRAM P1
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare N, R, AREA, WORD, BIG
      INTEGER N
	  REAL R, AREA
	  CHARACTER*10 WORD
	  LOGICAL BIG
	  
C     TODO: declare PI and set it with PARAMETER
	  REAL PI
	  PARAMETER (PI = 3.1415927)

C     --- INPUT ---
C     TODO: read N
      READ (*, *) N
C     TODO: read R
      READ (*, *) R
C     TODO: read WORD  (use '(A)')
      READ (*, '(A)') WORD

C     --- CALCULATION ---
C     TODO: AREA = PI * R * R
      AREA = PI * R * R
	  
C     TODO: BIG = N > 2  (use .GT.)
      BIG = N .GT. 2
C     --- OUTPUT ---
      WRITE (*, 100) N
C     TODO: write AREA, WORD, BIG
      WRITE (*, 110) AREA
	  WRITE (*, 120) WORD
	  WRITE (*, 130) BIG

  100 FORMAT ('COUNT = ', I5)
C     TODO: add FORMAT statements 110, 120, 130
  110 FORMAT ('AREA = ', F12.4)
  120 FORMAT ('WORD = ', A)
  130 FORMAT ('BIG = ', L1)
      END