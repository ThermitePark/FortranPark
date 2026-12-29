# Problem 8. 2차원 배열: 행렬 곱셈 (2D Arrays)

| 난이도 | 주제 |
|---|---|
| 기초 | 2차원 배열, 암시적 `DO`로 한 줄 읽고 쓰기, 열 우선 저장 |

## 문제

`N`행 `M`열 행렬 `A`와 `M`행 `K`열 행렬 `B`를 읽어, 곱 `C = A × B`를 출력하세요.

`C`의 `I`행 `J`열 값은 `A`의 `I`행과 `B`의 `J`열을 차례로 곱해 더한 값입니다.

```
C(I,J) = A(I,1)*B(1,J) + A(I,2)*B(2,J) + ... + A(I,M)*B(M,J)
```

예를 들어 예제 1의 첫 번째 값은 `1*5 + 2*7 = 19`입니다.

| 이름 | 자료형 | 용도 |
|---|---|---|
| `MAXN` | `INTEGER`, `PARAMETER` | 행과 열의 최대 크기 `10` |
| `A`, `B`, `C` | `INTEGER` 배열 `(MAXN, MAXN)` | 세 행렬 |
| `N`, `M`, `K` | `INTEGER` | 행렬의 크기 |
| `I`, `J`, `L` | `INTEGER` | 반복 변수 |

### 시작 코드

아래 뼈대를 `solution.f`에 옮기고 `TODO` 부분을 채우세요.

```fortran
      PROGRAM P8
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare MAXN and set it to 10 with PARAMETER
C     TODO: declare the arrays A, B, C  (MAXN, MAXN)
C     TODO: declare N, M, K, I, J, L

C     --- INPUT ---
C     TODO: read N, M, K
C     TODO: loop over the rows of A: read one row  (implied DO)
C     TODO: loop over the rows of B: read one row  (implied DO)

C     --- CALCULATION ---
C     TODO: loop I = 1, N and loop J = 1, K
C     TODO:   start C(I, J) from 0
C     TODO:   loop L = 1, M: add A(I, L) * B(L, J)

C     --- OUTPUT ---
      WRITE (*, 100)
C     TODO: loop over the rows of C: write one row  (implied DO)

  100 FORMAT ('MATRIX C')
C     TODO: add FORMAT statement 110  (use a repeat count)
      END
```

복사하지 않고 Git Bash 명령으로 만들 수도 있습니다. `solution.f`가 이미 있으면 덮어쓰지 않습니다.

```bash
[ -e solution.f ] && echo "solution.f already exists" || sed -n '/^```fortran/,/^```/{//!p}' README.md > solution.f
```

## 입력

첫 줄에 정수 `N`, `M`, `K`가 주어집니다. (`1 ≤ N, M, K ≤ 10`)

다음 `N`줄에 `A`의 각 행이, 그다음 `M`줄에 `B`의 각 행이 공백으로 구분되어 주어집니다. 모든 값은 `-100` 이상 `100` 이하의 정수입니다.

## 출력

첫 줄에 `MATRIX C`를 출력하고, 다음 `N`줄에 `C`를 한 행씩 출력합니다.

채점할 때 **공백의 개수는 무시**하므로, 숫자 사이가 떨어져 있고 열이 맞는지는 화면에서 직접 확인하세요.

## 예제

**예제 입력 1** (`tests/input1.txt`)

```
2 2 2
1 2
3 4
5 6
7 8
```

**예제 출력 1** (`tests/output1.txt`)

```
MATRIX C
      19      22
      43      50
```

**예제 입력 2** (`tests/input2.txt`)

```
2 3 2
1 0 2
-1 3 1
3 1
2 1
1 0
```

**예제 출력 2** (`tests/output2.txt`)

```
MATRIX C
       5       1
       4       2
```

## 힌트

### 새로 배우는 문법

이 문제에서 처음 쓰는 문법만 작은 예제로 정리했습니다. 문제의 답은 아니므로, 예제를 보고 필요한 부분을 골라 쓰세요. 따로 적지 않은 선언은 생략했습니다.

#### 1. 2차원 배열

괄호 하나에 **행, 열** 순서로 씁니다.

| | C | Fortran 77 |
|---|---|---|
| 2행 3열 선언 | `int g[2][3];` | `INTEGER G(2, 3)` |
| 첫 번째 값 | `g[0][0]` | `G(1, 1)` |
| 2행 3열의 값 | `g[1][2]` | `G(2, 3)` |

#### 2. 암시적 `DO`: 한 줄에 여러 값 출력하기

반복문 안에서 `WRITE`를 쓰면 한 번 돌 때마다 줄이 바뀝니다. 한 줄에 이어서 출력하려면 `WRITE` **안에** 반복을 넣습니다.

```Fortran
      DO 10 I = 1, 4
        K(I) = I * 10
   10 CONTINUE
      WRITE (*, 100) (K(I), I = 1, 4)
  100 FORMAT (4I5)
```

```
   10   20   30   40
```

`(K(I), I = 1, 4)`는 `K(1), K(2), K(3), K(4)`를 줄여 쓴 것입니다. 바깥 괄호를 빠뜨리지 마세요.

#### 3. 암시적 `DO`: 한 줄에서 여러 값 읽기

`READ`에도 똑같이 쓸 수 있습니다. 입력 한 줄이 `7 8 9`일 때의 예입니다.

```Fortran
      READ (*, *) (K(I), I = 1, 3)
```

| `K(1)` | `K(2)` | `K(3)` |
|---|---|---|
| 7 | 8 | 9 |

#### 4. 2차원 배열을 한 행씩 출력하기

바깥은 보통의 `DO`로 행을 바꾸고, 안쪽은 암시적 `DO`로 열을 이어 씁니다. `G(I, J)`에 `I * 10 + J`가 들어 있는 예입니다.

```Fortran
      DO 10 I = 1, 2
        WRITE (*, 100) (G(I, J), J = 1, 3)
   10 CONTINUE
  100 FORMAT (3I4)
```

```
  11  12  13
  21  22  23
```

#### 5. `FORMAT`의 반복 횟수

`I4` 앞에 숫자를 붙이면 그만큼 반복합니다. `3I4`는 `I4, I4, I4`와 같습니다.

출력할 값보다 넉넉해도 괜찮습니다. `10I4`에 값을 3개만 주면 3개만 출력합니다. 열의 개수가 입력에 따라 달라질 때 편합니다.

#### 6. 열 우선 저장

메모리에 놓이는 순서가 C와 **반대**입니다. 2행 2열 배열이라면 다음과 같습니다.

| 메모리 순서 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|
| C (행 우선) | `g[0][0]` | `g[0][1]` | `g[1][0]` | `g[1][1]` |
| Fortran 77 (열 우선) | `G(1,1)` | `G(2,1)` | `G(1,2)` | `G(2,2)` |

그래서 `READ (*, *) G`처럼 배열 이름만 쓰면 **열부터** 채워져 행과 열이 뒤바뀝니다. 한 행씩 읽으세요.

### 풀 때 주의할 점

- 곱셈에는 반복문이 세 겹 필요합니다. 레이블 세 개를 서로 다르게 붙이고, 안쪽부터 닫으세요.
- `C(I, J)`는 더하기 전에 0으로 시작해야 합니다. 위치는 가장 안쪽 반복의 **바로 앞**입니다.
- 가운데 크기 `M`은 `A`의 열이면서 `B`의 행입니다. `B`를 읽을 때는 `M`줄을 읽습니다.
- 배열 `C`와 크기 `K`처럼 이름이 비슷하니 헷갈리지 않게 주의하세요.
- 가장 큰 값은 `100 * 100 * 10 = 100000`이므로, 부호까지 생각해도 `I8`이면 넉넉합니다.

## 실행하고 결과 확인하기

Git Bash에서 이 폴더(`problem8`)로 이동한 뒤 실행합니다.

1. 컴파일합니다. 성공하면 `solution.exe`가 생깁니다.

```bash
gfortran -o solution solution.f
```

2. 예제 입력을 넣어 실행하고 출력을 화면에서 확인합니다. cmd에서는 `solution < tests\input1.txt`로 씁니다.

```bash
./solution < tests/input1.txt
```

3. 테스트 2개를 한 번에 정답 파일과 비교합니다. `PASS 1`부터 `PASS 2`까지 모두 나오면 정답이고, 다른 줄이 있으면 그 줄이 표시됩니다.

```bash
for i in 1 2; do ./solution < tests/input$i.txt | diff -w - tests/output$i.txt && echo "PASS $i"; done
```

`diff -w`는 공백 차이를 무시하고 비교합니다. 실행 파일 `solution.exe`는 `.gitignore`에 들어 있어 커밋되지 않습니다.
