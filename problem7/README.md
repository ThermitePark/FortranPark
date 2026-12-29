# Problem 7. 1차원 배열: 평균과 표준편차 (1D Arrays)

| 난이도 | 주제 |
|---|---|
| 기초 | 배열 선언, `PARAMETER`로 크기 정하기, 배열 반복, `SQRT` |

## 문제

실수 `N`개를 읽어 평균과 표준편차, 그리고 **평균보다 큰 값의 개수**를 출력하세요.

평균은 모든 값을 읽은 뒤에야 알 수 있습니다. 평균과 비교하려면 앞에서 읽은 값이 다시 필요하므로, 이번에는 값을 **배열**에 저장합니다.

```
평균     = (모든 값의 합) / N
표준편차 = sqrt( (각 값 - 평균)의 제곱을 모두 더한 값 / N )
```

| 이름 | 자료형 | 용도 |
|---|---|---|
| `MAXN` | `INTEGER`, `PARAMETER` | 배열의 크기 `100` |
| `X(MAXN)` | `REAL` 배열 | 읽은 값 |
| `N`, `I` | `INTEGER` | 값의 개수, 반복 변수 |
| `TOTAL`, `SQ` | `REAL` | 값의 합, 차이 제곱의 합 |
| `MEAN`, `STD` | `REAL` | 평균, 표준편차 |
| `ABOVE` | `INTEGER` | 평균보다 큰 값의 개수 |

### 시작 코드

아래 뼈대를 `solution.f`에 옮기고 `TODO` 부분을 채우세요.

```fortran
      PROGRAM P7
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare MAXN and set it to 100 with PARAMETER
C     TODO: declare the array X(MAXN), and TOTAL, SQ, MEAN, STD  (REAL)
C     TODO: declare N, I, ABOVE  (INTEGER)

C     --- INPUT ---
C     TODO: read N
C     TODO: loop: read X(I), one value per line

C     --- CALCULATION ---
C     TODO: loop: add X(I) to TOTAL, then get MEAN
C     TODO: loop: add the squared difference to SQ, count ABOVE
C     TODO: STD  (use SQRT)

C     --- OUTPUT ---
      WRITE (*, 100) MEAN
C     TODO: write STD, ABOVE

  100 FORMAT ('MEAN = ', F10.4)
C     TODO: add FORMAT statements 110, 120
      END
```

복사하지 않고 Git Bash 명령으로 만들 수도 있습니다. `solution.f`가 이미 있으면 덮어쓰지 않습니다.

```bash
[ -e solution.f ] && echo "solution.f already exists" || sed -n '/^```fortran/,/^```/{//!p}' README.md > solution.f
```

## 입력

첫 줄에 정수 `N`이 주어지고, 다음 `N`줄에 실수가 **한 줄에 하나씩** 주어집니다. (`1 ≤ N ≤ 100`, 값은 `-1000` 이상 `1000` 이하)

## 출력

세 줄을 출력합니다.

```
MEAN = <평균, 소수점 아래 4자리>
STD = <표준편차, 소수점 아래 4자리>
ABOVE = <평균보다 큰 값의 개수>
```

채점할 때 **공백의 개수는 무시**합니다.

## 예제

**예제 입력 1** (`tests/input1.txt`)

```
8
2.0
4.0
4.0
4.0
5.0
5.0
7.0
9.0
```

**예제 출력 1** (`tests/output1.txt`)

```
MEAN = 5.0000
STD = 2.0000
ABOVE = 2
```

**예제 입력 2** (`tests/input2.txt`)

```
3
1.5
2.5
3.5
```

**예제 출력 2** (`tests/output2.txt`)

```
MEAN = 2.5000
STD = 0.8165
ABOVE = 1
```

**예제 입력 3** (`tests/input3.txt`)

```
1
10.0
```

**예제 출력 3** (`tests/output3.txt`)

```
MEAN = 10.0000
STD = 0.0000
ABOVE = 0
```

## 힌트

### 새로 배우는 문법

이 문제에서 처음 쓰는 문법만 작은 예제로 정리했습니다. 문제의 답은 아니므로, 예제를 보고 필요한 부분을 골라 쓰세요. 따로 적지 않은 선언은 생략했습니다.

#### 1. 배열 선언

이름 뒤 괄호에 크기를 씁니다. C와 달리 `[ ]`가 아니라 `( )`이고, **번호가 1부터 시작**합니다.

| | C | Fortran 77 |
|---|---|---|
| 선언 | `int k[3];` | `INTEGER K(3)` |
| 첫 번째 값 | `k[0]` | `K(1)` |
| 마지막 값 | `k[2]` | `K(3)` |

#### 2. `PARAMETER`로 크기 정하기

Fortran 77의 배열은 크기가 **고정**입니다. 입력받은 `N`으로 크기를 정할 수 없으므로, 가장 큰 경우에 맞춰 넉넉하게 잡고 앞의 `N`개만 씁니다.

```c
#define MAXK 50
int k[MAXK];
```

```Fortran
      INTEGER MAXK
      PARAMETER (MAXK = 50)
      INTEGER K(MAXK)
```

상수를 먼저 정한 뒤에 배열을 선언해야 합니다.

#### 3. 반복문으로 배열 쓰기

반복 변수를 번호로 씁니다. 제곱을 저장했다가 거꾸로 출력하는 예입니다.

```Fortran
      DO 10 I = 1, 3
        K(I) = I * I
   10 CONTINUE
      DO 20 I = 3, 1, -1
        WRITE (*, 100) I, K(I)
   20 CONTINUE
  100 FORMAT ('K(', I1, ') = ', I2)
```

```
K(3) =  9
K(2) =  4
K(1) =  1
```

`READ (*, *) K(I)`처럼 배열의 한 칸에 바로 읽어 넣을 수도 있습니다.

#### 4. 제곱근 `SQRT`

C의 `sqrt`와 같지만 `#include`가 필요 없습니다. 괄호 안에는 **실수**를 넣어야 합니다.

```Fortran
      WRITE (*, 100) SQRT(2.0)
  100 FORMAT (F6.4)
```

```
1.4142
```

`SQRT(2)`처럼 정수를 넣으면 컴파일 오류가 납니다. 정수 변수라면 `SQRT(REAL(K))`로 바꿔 쓰세요.

### 풀 때 주의할 점

- `N`은 정수입니다. `TOTAL / N`은 `TOTAL`이 실수라 실수 나눗셈이 되지만, `REAL(N)`으로 바꿔 쓰면 뜻이 더 분명합니다.
- 제곱은 `(X(I) - MEAN) ** 2`로 씁니다.
- `TOTAL`, `SQ`, `ABOVE`는 더하기 전에 0으로 시작하세요.
- `MEAN`을 선언하지 않으면 `M`으로 시작하는 이름이라 정수로 처리됩니다. `IMPLICIT NONE`이 이런 실수를 막아 줍니다.
- 배열 범위를 벗어나도 보통은 오류가 나지 않고 엉뚱한 값이 나옵니다. 의심스러우면 `gfortran -fcheck=bounds -o solution solution.f`로 컴파일해 확인하세요.

## 실행하고 결과 확인하기

Git Bash에서 이 폴더(`problem7`)로 이동한 뒤 실행합니다.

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
