      PROGRAM P9
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare S, R  (CHARACTER*20)
      CHARACTER*20 S, R
C     TODO: declare L, I
      INTEGER L, I
C     --- INPUT ---
C     TODO: read S  (use '(A)')
      READ(*, '(A)') S
C     --- LENGTH WITHOUT TRAILING BLANKS ---
C     TODO: start L from LEN(S)
      L = LEN(S)
C     TODO: while S(L:L) is a blank, subtract 1 from L  (use GOTO)
   10 IF (S(L:L) .NE. ' ') GOTO 20
        L = L - 1
		GOTO 10
   20 CONTINUE
C     --- REVERSE ---
C     TODO: fill R with blanks
      R = ' '
C     TODO: loop: copy the characters of S into R in reverse order
	  DO 30 I = 1, L
	    R(I:I) = S(L-I+1:L-I+1)
   30 CONTINUE
C     --- OUTPUT ---
      WRITE (*, 100) L
C     TODO: write R
      WRITE (*, 110) R
C     TODO: compare S and R, then write YES or NO
      IF (S .EQ. R) then
	    WRITE(*, 120) 'YES'
	  ELSE
	    WRITE(*, 120) 'NO'
	  END IF
  100 FORMAT ('LENGTH = ', I2)
C     TODO: add FORMAT statements 110, 120
  110 FORMAT ('REVERSE = ', A)
  120 FORMAT ('PALINDROME = ', A)
      END