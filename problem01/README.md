# Problem 1. 변수 선언 (Variable Declarations)

| 난이도 | 주제 |
|---|---|
| 기초 | `IMPLICIT NONE`, 기본 자료형 선언, `PARAMETER` 상수 |

## 문제

Fortran 77에서 변수를 쓰기 전에는 선언부에서 자료형을 정해야 합니다.
`IMPLICIT NONE`을 쓰면 선언하지 않은 변수를 쓸 때 컴파일 오류가 나므로, 이름 첫 글자로 타입이 정해지는 **암시적 타입 규칙**을 끌 수 있습니다.

다음 조건을 지키는 프로그램을 작성하세요.

1. 프로그램 맨 앞에 `IMPLICIT NONE`을 씁니다.
2. 아래 변수와 상수를 모두 **직접 선언**합니다.

| 이름 | 자료형 | 용도 |
|---|---|---|
| `N` | `INTEGER` | 입력받는 정수 |
| `R` | `REAL` | 입력받는 원의 반지름 |
| `AREA` | `REAL` | 원의 넓이 |
| `WORD` | `CHARACTER*10` | 입력받는 단어 |
| `BIG` | `LOGICAL` | `N`이 2보다 큰지 여부 |
| `PI` | `REAL`, `PARAMETER` | 원주율 상수 `3.1415927` |

3. 입력을 읽고, 원의 넓이 `AREA = PI * R * R`와 `BIG = N > 2`를 계산해 출력합니다.

### 시작 코드

아래 뼈대를 `solution.f`에 옮기고 `TODO` 부분을 채우세요.

```fortran
      PROGRAM P1
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare N, R, AREA, WORD, BIG
C     TODO: declare PI and set it with PARAMETER

C     --- INPUT ---
C     TODO: read N
C     TODO: read R
C     TODO: read WORD  (use '(A)')

C     --- CALCULATION ---
C     TODO: AREA = PI * R * R
C     TODO: BIG = N > 2  (use .GT.)

C     --- OUTPUT ---
      WRITE (*, 100) N
C     TODO: write AREA, WORD, BIG

  100 FORMAT ('COUNT = ', I5)
C     TODO: add FORMAT statements 110, 120, 130
      END
```

복사하지 않고 Git Bash 명령으로 만들 수도 있습니다. `solution.f`가 이미 있으면 덮어쓰지 않습니다.

```bash
[ -e solution.f ] && echo "solution.f already exists" || sed -n '/^```fortran/,/^```/{//!p}' README.md > solution.f
```

## 입력

세 줄이 주어집니다.

1. 정수 `N` (`0 ≤ N ≤ 99999`)
2. 실수 `R` (`0 ≤ R ≤ 1000`)
3. 공백 없는 단어 `WORD` (1–10글자)

## 출력

네 줄을 출력합니다.

```
COUNT = <N>
AREA = <AREA, 소수점 아래 4자리>
WORD = <WORD>
BIG = <T 또는 F>
```

채점할 때 **공백의 개수는 무시**합니다. 예를 들어 `COUNT =     3`과 `COUNT = 3`은 같은 답으로 봅니다.

## 예제

**예제 입력 1** (`tests/input1.txt`)

```
3
2.5
Fortran
```

**예제 출력 1** (`tests/output1.txt`)

```
COUNT = 3
AREA = 19.6350
WORD = Fortran
BIG = T
```

**예제 입력 2** (`tests/input2.txt`)

```
1
10.0
CFD
```

**예제 출력 2** (`tests/output2.txt`)

```
COUNT = 1
AREA = 314.1593
WORD = CFD
BIG = F
```

## 힌트

- 상수는 타입을 선언한 뒤 `PARAMETER (PI = 3.1415927)`로 값을 정합니다. 실행문보다 앞에 와야 합니다.
- 문자열 한 줄은 `READ (*, '(A)') WORD`로 읽습니다.
- 출력 서식은 `FORMAT` 문으로 정합니다. 정수는 `I5`, 소수점 4자리 실수는 `F10.4`, 문자열은 `A`, 논리값은 `L1`을 쓸 수 있습니다.
- 고정 형식이라 코드는 7–72열에 쓰고, 1열에 `C`를 쓰면 주석입니다.

## 실행하고 결과 확인하기

Git Bash에서 이 폴더(`problem1`)로 이동한 뒤 실행합니다.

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
