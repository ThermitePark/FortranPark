# Problem 6. GOTO 반복: 최대공약수 (WHILE Loop with GOTO)

| 난이도 | 주제 |
|---|---|
| 기초 | `IF`와 `GOTO`로 `while` 만들기, 유클리드 호제법 |

## 문제

표준 Fortran 77에는 C의 `while`이 없습니다. 몇 번 반복할지 미리 알 수 없을 때는 `IF`와 `GOTO`로 직접 만듭니다. 옛 코드에서 아주 자주 보이는 모양입니다.

두 양의 정수 `A`, `B`의 최대공약수를 **유클리드 호제법**으로 구하세요.

1. `X`에 `A`를, `Y`에 `B`를 넣습니다.
2. `Y`가 0이면 끝냅니다. 이때 `X`가 최대공약수입니다.
3. `X`를 `Y`로 나눈 나머지를 `R`에 넣습니다.
4. `X`에 `Y`를, `Y`에 `R`을 넣고 2번으로 돌아갑니다.

48과 36이라면 다음과 같이 진행됩니다.

| 반복 | `X` | `Y` | `R` |
|---|---|---|---|
| 1 | 48 | 36 | 12 |
| 2 | 36 | 12 | 0 |
| 끝 | 12 | 0 | |

| 이름 | 자료형 | 용도 |
|---|---|---|
| `A`, `B` | `INTEGER` | 입력받는 두 정수 |
| `X`, `Y`, `R` | `INTEGER` | 계산에 쓰는 값과 나머지 |
| `LCM` | `INTEGER` | 최소공배수 `A * B / 최대공약수` |
| `STEPS` | `INTEGER` | 나머지를 구한 횟수 |

### 시작 코드

아래 뼈대를 `solution.f`에 옮기고 `TODO` 부분을 채우세요.

```fortran
      PROGRAM P6
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare A, B, X, Y, R, LCM, STEPS

C     --- INPUT ---
C     TODO: read A, B
C     TODO: copy A to X and B to Y, set STEPS to 0

C     --- LOOP: REPEAT WHILE Y IS NOT 0 ---
C     TODO: 10 IF (Y .EQ. 0) GOTO 20  (label 10 in columns 1-5)
C     TODO:   R = remainder of X / Y
C     TODO:   move Y to X, then R to Y
C     TODO:   add 1 to STEPS
C     TODO:   GOTO 10
C     TODO: 20 CONTINUE

C     --- CALCULATION ---
C     TODO: LCM  (divide first, then multiply)

C     --- OUTPUT ---
      WRITE (*, 100) X
C     TODO: write LCM, STEPS

  100 FORMAT ('GCD = ', I10)
C     TODO: add FORMAT statements 110, 120
      END
```

복사하지 않고 Git Bash 명령으로 만들 수도 있습니다. `solution.f`가 이미 있으면 덮어쓰지 않습니다.

```bash
[ -e solution.f ] && echo "solution.f already exists" || sed -n '/^```fortran/,/^```/{//!p}' README.md > solution.f
```

## 입력

한 줄에 정수 `A`, `B`가 공백으로 구분되어 주어집니다. (`1 ≤ A, B ≤ 10000`)

## 출력

세 줄을 출력합니다.

```
GCD = <최대공약수>
LCM = <최소공배수>
STEPS = <나머지를 구한 횟수>
```

채점할 때 **공백의 개수는 무시**합니다.

## 예제

**예제 입력 1** (`tests/input1.txt`)

```
48 36
```

**예제 출력 1** (`tests/output1.txt`)

```
GCD = 12
LCM = 144
STEPS = 2
```

**예제 입력 2** (`tests/input2.txt`)

```
36 48
```

**예제 출력 2** (`tests/output2.txt`)

```
GCD = 12
LCM = 144
STEPS = 3
```

**예제 입력 3** (`tests/input3.txt`)

```
17 5
```

**예제 출력 3** (`tests/output3.txt`)

```
GCD = 1
LCM = 85
STEPS = 3
```

## 힌트

### 새로 배우는 문법

이 문제에서 처음 쓰는 문법만 작은 예제로 정리했습니다. 문제의 답은 아니므로, 예제를 보고 필요한 부분을 골라 쓰세요. 예제에는 선언을 생략했습니다.

#### 1. `GOTO`

적힌 레이블이 있는 줄로 바로 건너뜁니다.

```Fortran
      WRITE (*, 100)
      GOTO 30
      WRITE (*, 110)
   30 WRITE (*, 120)
  100 FORMAT ('FIRST')
  110 FORMAT ('SKIPPED')
  120 FORMAT ('LAST')
```

```
FIRST
LAST
```

위로도 갈 수 있습니다. 이미 지나온 레이블로 돌아가면 반복이 됩니다.

#### 2. `IF`와 `GOTO`로 `while` 만들기

2로 계속 나누면서 0이 될 때까지 출력하는 예입니다. `N`은 20에서 시작합니다.

```c
while (n != 0) {
    printf("%3d\n", n);
    n = n / 2;
}
```

```Fortran
   10 IF (N .EQ. 0) GOTO 20
        WRITE (*, 100) N
        N = N / 2
        GOTO 10
   20 CONTINUE
  100 FORMAT (I3)
```

```
 20
 10
  5
  2
  1
```

| 줄 | 역할 |
|---|---|
| `10 IF (…) GOTO 20` | 조건을 검사하고, 끝났으면 밖으로 나감 |
| `GOTO 10` | 다시 검사하러 위로 올라감 |
| `20 CONTINUE` | 반복이 끝나고 도착하는 곳 |

#### 3. 조건 뒤집기

C의 `while`에는 **계속할 조건**을 쓰지만, 여기의 `IF`에는 **빠져나갈 조건**을 씁니다.

| C에서 계속할 조건 | Fortran 77에서 빠져나갈 조건 |
|---|---|
| `while (n != 0)` | `IF (N .EQ. 0) GOTO 20` |
| `while (n < 10)` | `IF (N .GE. 10) GOTO 20` |
| `while (n > 0)` | `IF (N .LE. 0) GOTO 20` |

#### 4. 임시 변수로 값 옮기기

한 변수를 덮어쓰면 원래 값이 사라지므로, 먼저 다른 변수에 저장합니다. `P`와 `Q`를 서로 바꾸는 예입니다.

```Fortran
      T = P
      P = Q
      Q = T
```

| 실행한 줄 | `P` | `Q` | `T` |
|---|---|---|---|
| 시작 | 1 | 2 | |
| `T = P` | 1 | 2 | 1 |
| `P = Q` | 2 | 2 | 1 |
| `Q = T` | 2 | 1 | 1 |

#### 5. 횟수 세기

`++`가 없으므로 1을 더해 다시 넣습니다. 반복 전에 0으로 시작하고, 반복 안에서 더합니다.

```Fortran
      K = 0
   10 IF (N .EQ. 0) GOTO 20
        N = N / 2
        K = K + 1
        GOTO 10
   20 CONTINUE
```

`N`이 20이면 `20 → 10 → 5 → 2 → 1 → 0`으로 바뀌므로 `K`는 5가 됩니다.

### 풀 때 주의할 점

- `GOTO 10`을 빠뜨리면 한 번만 실행하고 끝납니다.
- 프로그램이 멈추지 않으면 무한 반복입니다. `Ctrl+C`로 끄고 `Y`가 바뀌는지 확인하세요.
- `A`와 `B`는 최소공배수를 구할 때 다시 필요합니다. 그래서 `X`, `Y`에 복사해서 씁니다.
- 최소공배수는 `A / X * B`처럼 먼저 나누면 중간 값이 작아져 정수 범위를 넘을 위험이 줄어듭니다.
- 예제 1과 2는 순서만 다릅니다. `A`가 더 작으면 첫 반복에서 두 수의 자리가 바뀌어 `STEPS`가 하나 늘어납니다.

## 실행하고 결과 확인하기

Git Bash에서 이 폴더(`problem6`)로 이동한 뒤 실행합니다.

1. 컴파일합니다. 성공하면 `solution.exe`가 생깁니다.

```bash
gfortran -o solution solution.f
```

2. 예제 입력을 넣어 실행하고 출력을 화면에서 확인합니다. cmd에서는 `solution < tests\input1.txt`로 씁니다.

```bash
./solution < tests/input1.txt
```

3. 테스트 3개를 한 번에 정답 파일과 비교합니다. `PASS 1`부터 `PASS 3`까지 모두 나오면 정답이고, 다른 줄이 있으면 그 줄이 표시됩니다.

```bash
for i in 1 2 3; do ./solution < tests/input$i.txt | diff -w - tests/output$i.txt && echo "PASS $i"; done
```

`diff -w`는 공백 차이를 무시하고 비교합니다. 실행 파일 `solution.exe`는 `.gitignore`에 들어 있어 커밋되지 않습니다.
