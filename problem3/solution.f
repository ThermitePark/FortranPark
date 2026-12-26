      PROGRAM P3
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare V, D, NU, RE  (REAL)
      REAL V, D, NU, RE
C     TODO: declare FLOW  (CHARACTER*12)
      CHARACTER*12 FLOW
C     --- INPUT ---
C     TODO: read V, D, NU
      READ(*, *) V, D, NU
C     --- CHECK, CALCULATION AND OUTPUT ---
      IF (V .LT. 0.0 .OR. D .LE. 0.0 .OR. NU .LE. 0.0) THEN
        WRITE (*, 100)
      ELSE
C       TODO: RE = V * D / NU
        RE = V * D / NU
C       TODO: set FLOW  (use IF / ELSE IF / ELSE / END IF)
        IF (RE .LT. 2300.0) THEN
		  FLOW = 'LAMINAR'
		ELSE IF (RE .LE. 4000.0) THEN
		  FLOW = 'TRANSITIONAL'
		ELSE
		  FLOW = 'TURBULENT'
		 END IF
C       TODO: write RE, FLOW
        WRITE(*, 110) RE
		WRITE(*, 120) FLOW
      END IF

  100 FORMAT ('INVALID INPUT')
C     TODO: add FORMAT statements 110, 120
  110 FORMAT ('RE = ', F12.1)
  120 FORMAT ('FLOW = ', A)
  
      END