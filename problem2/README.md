# Problem 2. 산술 연산과 형 변환 (Arithmetic and Type Conversion)

| 난이도 | 주제 |
|---|---|
| 기초 | `+ - * /`, 거듭제곱 `**`, 나머지 `MOD`, 정수 나눗셈, `REAL` 형 변환 |

## 문제

두 정수 `A`, `B`를 읽어 아래 일곱 가지 값을 계산해 출력하세요.

| 이름 | 자료형 | 계산할 값 |
|---|---|---|
| `SUM` | `INTEGER` | `A`와 `B`의 합 |
| `DIFF` | `INTEGER` | `A`에서 `B`를 뺀 값 |
| `PROD` | `INTEGER` | `A`와 `B`의 곱 |
| `QUOT` | `INTEGER` | `A`를 `B`로 나눈 몫 (소수점 아래는 버림) |
| `REM` | `INTEGER` | `A`를 `B`로 나눈 나머지 |
| `RATIO` | `REAL` | `A`를 `B`로 나눈 **실수** 값 |
| `SQUARE` | `INTEGER` | `A`의 제곱 |

`QUOT`와 `RATIO`는 같은 나눗셈이지만 결과가 다릅니다. 왜 다른지 생각하면서 풀어 보세요.

### 시작 코드

아래 뼈대를 `solution.f`에 옮기고 `TODO` 부분을 채우세요.

```fortran
      PROGRAM P2
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare A, B, SUM, DIFF, PROD, QUOT, REM, SQUARE
C     TODO: declare RATIO  (REAL)

C     --- INPUT ---
C     TODO: read A, B

C     --- CALCULATION ---
C     TODO: SUM, DIFF, PROD
C     TODO: QUOT, REM  (use MOD)
C     TODO: RATIO  (convert to REAL before dividing)
C     TODO: SQUARE  (use **)

C     --- OUTPUT ---
      WRITE (*, 100) SUM
C     TODO: write DIFF, PROD, QUOT, REM, RATIO, SQUARE

  100 FORMAT ('SUM = ', I8)
C     TODO: add FORMAT statements 110, 120, 130, 140, 150, 160
      END
```

복사하지 않고 Git Bash 명령으로 만들 수도 있습니다. `solution.f`가 이미 있으면 덮어쓰지 않습니다.

```bash
[ -e solution.f ] && echo "solution.f already exists" || sed -n '/^```fortran/,/^```/{//!p}' README.md > solution.f
```

## 입력

한 줄에 정수 `A`, `B`가 공백으로 구분되어 주어집니다. (`-1000 ≤ A, B ≤ 1000`, `B ≠ 0`)

## 출력

일곱 줄을 출력합니다.

```
SUM = <합>
DIFF = <차>
PROD = <곱>
QUOT = <몫>
REM = <나머지>
RATIO = <실수 나눗셈, 소수점 아래 4자리>
SQUARE = <A의 제곱>
```

채점할 때 **공백의 개수는 무시**합니다.

## 예제

**예제 입력 1** (`tests/input1.txt`)

```
7 2
```

**예제 출력 1** (`tests/output1.txt`)

```
SUM = 9
DIFF = 5
PROD = 14
QUOT = 3
REM = 1
RATIO = 3.5000
SQUARE = 49
```

**예제 입력 2** (`tests/input2.txt`)

```
-7 2
```

**예제 출력 2** (`tests/output2.txt`)

```
SUM = -5
DIFF = -9
PROD = -14
QUOT = -3
REM = -1
RATIO = -3.5000
SQUARE = 49
```

## 힌트

| 하고 싶은 것 | C | Fortran 77 |
|---|---|---|
| 나머지 | `a % b` | `MOD(A, B)` |
| 제곱 | `a * a` | `A ** 2` |
| 정수를 실수로 바꾸기 | `(float) a` | `REAL(A)` |

- 정수끼리 나누면 C와 똑같이 소수점 아래를 버립니다. `7 / 2`는 `3`, `-7 / 2`는 `-3`입니다.
- `REAL(A / B)`는 이미 버림이 끝난 몫을 실수로 바꾸므로 `3.0`이 됩니다. **나누기 전에** 바꿔야 합니다.
- `MOD`의 결과는 `A`의 부호를 따릅니다. `MOD(-7, 2)`는 `-1`입니다.
- 가장 큰 곱은 `1000000`이고 음수면 부호도 한 칸을 쓰므로 정수는 `I8`이면 넉넉합니다. 실수는 `F10.4`를 쓰세요. 칸이 모자라면 숫자 대신 `****`가 출력됩니다.

## 실행하고 결과 확인하기

Git Bash에서 이 폴더(`problem2`)로 이동한 뒤 실행합니다.

1. 컴파일합니다. 성공하면 `solution.exe`가 생깁니다.

```bash
gfortran -o solution solution.f
```

2. 예제 입력을 넣어 실행하고 출력을 화면에서 확인합니다. cmd에서는 `solution < tests\input1.txt`로 씁니다.

```bash
./solution < tests/input1.txt
```

3. 정답 파일과 비교합니다. `PASS`만 나오면 정답이고, 다른 줄이 있으면 그 줄이 표시됩니다.

```bash
./solution < tests/input1.txt | diff -w - tests/output1.txt && echo "PASS 1"
```

```bash
./solution < tests/input2.txt | diff -w - tests/output2.txt && echo "PASS 2"
```

`diff -w`는 공백 차이를 무시하고 비교합니다. 실행 파일 `solution.exe`는 `.gitignore`에 들어 있어 커밋되지 않습니다.
