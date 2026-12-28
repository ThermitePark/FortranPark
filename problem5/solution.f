      PROGRAM P5
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare A, B, I, J
      INTEGER A, B, I, J
C     --- INPUT ---
C     TODO: read A, B
      READ(*, *) A, B
C     --- LOOPS AND OUTPUT ---
C     TODO: outer loop  DO 20 I = A, B
      DO 20 I = A, B
        WRITE (*, 100)  I
C     TODO:   inner loop  DO 10 J = 1, 9
        DO 10 J = 1, 9
C     TODO:     write I, J, I * J
          WRITE(*, 110) I, J, I * J
C     TODO:   10 CONTINUE  (end of the inner loop)
  10  CONTINUE
C     TODO: 20 CONTINUE  (end of the outer loop)
  20  CONTINUE
  100 FORMAT ('TABLE ', I1)
C     TODO: add FORMAT statement 110
  110 FORMAT (I1, ' X ', I1, ' = ', I2)
      END