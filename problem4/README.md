# Problem 4. 반복문: 합계와 최대·최소 (DO Loop)

| 난이도 | 주제 |
|---|---|
| 기초 | 레이블을 쓰는 `DO` … `CONTINUE`, 누적 합, 최댓값과 최솟값 |

## 문제

정수 `N`개를 읽어 합계, 평균, 최댓값, 최솟값을 출력하세요. 배열을 쓰지 않고, 값을 하나씩 읽으면서 바로 계산합니다.

| 이름 | 자료형 | 용도 |
|---|---|---|
| `N` | `INTEGER` | 값의 개수 |
| `I` | `INTEGER` | 반복 변수 |
| `X` | `INTEGER` | 지금 읽은 값 |
| `TOTAL` | `INTEGER` | 합계 |
| `MAXV` | `INTEGER` | 최댓값 |
| `MINV` | `INTEGER` | 최솟값 |
| `AVG` | `REAL` | 평균 |

반복문은 옛 코드에서 자주 보이는 **레이블 방식**(`DO 10 …` / `10 CONTINUE`)으로 씁니다.

### 시작 코드

아래 뼈대를 `solution.f`에 옮기고 `TODO` 부분을 채우세요.

```fortran
      PROGRAM P4
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare N, I, X, TOTAL, MAXV, MINV
C     TODO: declare AVG  (REAL)

C     --- INPUT: N AND THE FIRST VALUE ---
C     TODO: read N
C     TODO: read X
C     TODO: start TOTAL, MAXV, MINV from the first X

C     --- LOOP: THE REMAINING VALUES ---
C     TODO: DO 10 I = 2, N
C     TODO:   read X, add it to TOTAL
C     TODO:   update MAXV, MINV  (use IF)
C     TODO: 10 CONTINUE  (label 10 goes in columns 1-5)

C     --- CALCULATION ---
C     TODO: AVG  (convert to REAL before dividing)

C     --- OUTPUT ---
      WRITE (*, 100) TOTAL
C     TODO: write AVG, MAXV, MINV

  100 FORMAT ('TOTAL = ', I8)
C     TODO: add FORMAT statements 110, 120, 130
      END
```

복사하지 않고 Git Bash 명령으로 만들 수도 있습니다. `solution.f`가 이미 있으면 덮어쓰지 않습니다.

```bash
[ -e solution.f ] && echo "solution.f already exists" || sed -n '/^```fortran/,/^```/{//!p}' README.md > solution.f
```

## 입력

첫 줄에 정수 `N`이 주어지고, 다음 `N`줄에 정수 `X`가 **한 줄에 하나씩** 주어집니다. (`1 ≤ N ≤ 100`, `-1000 ≤ X ≤ 1000`)

## 출력

네 줄을 출력합니다.

```
TOTAL = <합계>
AVG = <평균, 소수점 아래 4자리>
MAX = <최댓값>
MIN = <최솟값>
```

채점할 때 **공백의 개수는 무시**합니다.

## 예제

**예제 입력 1** (`tests/input1.txt`)

```
4
3
8
-2
10
```

**예제 출력 1** (`tests/output1.txt`)

```
TOTAL = 19
AVG = 4.7500
MAX = 10
MIN = -2
```

**예제 입력 2** (`tests/input2.txt`)

```
3
-5
-1
-9
```

**예제 출력 2** (`tests/output2.txt`)

```
TOTAL = -15
AVG = -5.0000
MAX = -1
MIN = -9
```

**예제 입력 3** (`tests/input3.txt`)

```
1
7
```

**예제 출력 3** (`tests/output3.txt`)

```
TOTAL = 7
AVG = 7.0000
MAX = 7
MIN = 7
```

## 힌트

### 새로 배우는 문법

이 문제에서 처음 쓰는 문법만 작은 예제로 정리했습니다. 문제의 답은 아니므로, 예제를 보고 필요한 부분을 골라 쓰세요. 예제에는 선언을 생략했습니다.

#### 1. `DO` 반복문

C의 `for`에 해당합니다. `DO 10`의 `10`은 반복 횟수가 아니라 **반복이 끝나는 줄의 레이블**입니다.

```c
for (i = 1; i <= 3; i++) {
    printf("I = %2d\n", i);
}
```

```Fortran
      DO 10 I = 1, 3
        WRITE (*, 100) I
   10 CONTINUE
  100 FORMAT ('I = ', I2)
```

```
I =  1
I =  2
I =  3
```

끝값 `3`도 포함됩니다. `10 CONTINUE`는 C의 닫는 `}` 역할이고, 레이블 `10`은 1–5열에 씁니다.

#### 2. 시작값, 끝값, 증가값

`DO 레이블 변수 = 시작, 끝, 증가` 순서입니다. 증가값을 생략하면 1입니다.

| Fortran 77 | `I`의 값 |
|---|---|
| `DO 10 I = 3, 6` | 3, 4, 5, 6 |
| `DO 10 I = 1, 7, 2` | 1, 3, 5, 7 |
| `DO 10 I = 3, 1, -1` | 3, 2, 1 |
| `DO 10 I = 2, 1` | 한 번도 실행하지 않음 |

시작값과 끝값에는 `N` 같은 변수도 쓸 수 있습니다.

#### 3. 값 누적하기

`+=`나 `*=`가 없으므로 변수 이름을 두 번 씁니다. 반복 **전에** 처음 값을 꼭 넣어 두세요. 1부터 5까지 곱하는 예입니다.

```Fortran
      P = 1
      DO 10 I = 1, 5
        P = P * I
   10 CONTINUE
      WRITE (*, 100) P
  100 FORMAT ('P = ', I4)
```

```
P =  120
```

#### 4. 반복문 안에서 `READ` 하기

`READ`는 실행될 때마다 입력의 **다음 줄**을 읽습니다. 세 줄을 읽어 두 배로 출력하는 예입니다.

```Fortran
      DO 10 I = 1, 3
        READ (*, *) K
        WRITE (*, 100) K * 2
   10 CONTINUE
  100 FORMAT (I4)
```

| 반복 | 읽은 줄 | 출력 |
|---|---|---|
| `I = 1` | `5` | `10` |
| `I = 2` | `1` | `2` |
| `I = 3` | `4` | `8` |

`K`는 하나뿐이라 읽을 때마다 이전 값이 사라집니다. 필요한 계산은 다음 줄을 읽기 전에 끝내세요.

#### 5. 한 줄짜리 `IF`

할 일이 한 문장이면 `THEN`과 `END IF` 없이 한 줄로 씁니다. 음수를 양수로 바꾸는 예입니다.

```c
if (k < 0) k = -k;
```

```Fortran
      IF (K .LT. 0) K = -K
```

### 풀 때 주의할 점

- `MAXV`를 0으로 시작하면 모든 값이 음수인 예제 2에서 틀립니다. **첫 번째 값**으로 시작하세요.
- 첫 번째 값은 반복 전에 읽으므로 반복은 2부터 시작합니다. 1부터 시작하면 읽을 줄이 모자라 `End of file` 오류가 납니다.
- 정수는 `I8`, 평균은 `F10.4`면 넉넉합니다.

## 실행하고 결과 확인하기

Git Bash에서 이 폴더(`problem4`)로 이동한 뒤 실행합니다.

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
