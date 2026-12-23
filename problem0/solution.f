      PROGRAM P0
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare A, B, C, TOTAL
      INTEGER A, B, C, TOTAL

C     --- INPUT ---
C     TODO: read A, B, C
      READ (*, *) A, B, C
    
C     --- CALCULATION ---
C     TODO: TOTAL = A + B + C  (use a continuation line)
      TOTAL = A + B
     &    + C
C     --- OUTPUT ---
      WRITE (*, 100)
C     TODO: write A, B, C, TOTAL
      WRITE (*, 110) A
      WRITE (*, 120) B
      WRITE (*, 130) C
      WRITE (*, 140) TOTAL
    
    
  100 FORMAT ('PROBLEM 0')
C     TODO: add FORMAT statements 110, 120, 130, 140
  110 FORMAT ('A = ', I6)
  120 FORMAT ('B = ', I6)
  130 FORMAT ('C = ', I6)
  140 FORMAT ('TOTAL = ', I6)
      END