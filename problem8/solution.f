      PROGRAM P8
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare MAXN and set it to 10 with PARAMETER
      INTEGER MAXN
	  PARAMETER (MAXN = 10)
C     TODO: declare the arrays A, B, C  (MAXN, MAXN)
      INTEGER A(MAXN, MAXN), B(MAXN, MAXN), C(MAXN, MAXN)
C     TODO: declare N, M, K, I, J, L
      INTEGER N, M, K, I, J, L
C     --- INPUT ---
C     TODO: read N, M, K
      READ (*, *) N, M, K
C     TODO: loop over the rows of A: read one row  (implied DO)
      DO 10 I = 1, N
	    READ(*, *) (A(I,J), J = 1, M)
   10 CONTINUE
C     TODO: loop over the rows of B: read one row  (implied DO)
      DO 20 I = 1, M
	    READ(*, *) (B(I,J), J = 1, K)
   20 CONTINUE
C     --- CALCULATION ---
C     TODO: loop I = 1, N and loop J = 1, K
      DO 50 I = 1, N
	    DO 40 J = 1, K
C     TODO:   start C(I, J) from 0
		  C(I,J) = 0
C     TODO:   loop L = 1, M: add A(I, L) * B(L, J)
		  DO 30 L = 1, M
		    C(I,J) = C(I,J) + A(I,L) * B(L,J)
   30     CONTINUE
   40   CONTINUE
   50 CONTINUE
C     --- OUTPUT ---
      WRITE (*, 100)
C     TODO: loop over the rows of C: write one row  (implied DO)
      DO 60 I = 1, N
	    WRITE (*, 110) (C(I,J), J = 1,k)
   60 CONTINUE
  100 FORMAT ('MATRIX C')
C     TODO: add FORMAT statement 110  (use a repeat count)
  110 FORMAT (10I8)
      END