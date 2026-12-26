# Problem 3. 조건문: 층류와 난류 (IF and Reynolds Number)

| 난이도 | 주제 |
|---|---|
| 기초 | `IF` / `ELSE IF` / `ELSE` / `END IF`, 비교 연산자, `.OR.` |

## 문제

원형 관 속의 흐름은 **레이놀즈 수** `RE`가 작으면 매끄러운 층류, 크면 어지러운 난류가 됩니다. 레이놀즈 수는 다음과 같이 구합니다.

```
RE = V * D / NU
```

| 이름 | 자료형 | 뜻 |
|---|---|---|
| `V` | `REAL` | 유속 (m/s) |
| `D` | `REAL` | 관의 지름 (m) |
| `NU` | `REAL` | 동점성 계수 (m²/s), 물은 약 `1.0E-6` |
| `RE` | `REAL` | 레이놀즈 수 |
| `FLOW` | `CHARACTER*12` | 흐름의 종류 |

`V`, `D`, `NU`를 읽어 아래 기준으로 흐름을 분류하세요.

| 조건 | `FLOW` |
|---|---|
| `RE < 2300` | `LAMINAR` (층류) |
| `2300 ≤ RE ≤ 4000` | `TRANSITIONAL` (천이) |
| `RE > 4000` | `TURBULENT` (난류) |

`V < 0`이거나 `D ≤ 0`이거나 `NU ≤ 0`이면 잘못된 입력이므로, 계산하지 않고 `INVALID INPUT`만 출력합니다.

### 시작 코드

아래 뼈대를 `solution.f`에 옮기고 `TODO` 부분을 채우세요.

```fortran
      PROGRAM P3
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare V, D, NU, RE  (REAL)
C     TODO: declare FLOW  (CHARACTER*12)

C     --- INPUT ---
C     TODO: read V, D, NU

C     --- CHECK, CALCULATION AND OUTPUT ---
      IF (V .LT. 0.0 .OR. D .LE. 0.0 .OR. NU .LE. 0.0) THEN
        WRITE (*, 100)
      ELSE
C       TODO: RE = V * D / NU
C       TODO: set FLOW  (use IF / ELSE IF / ELSE / END IF)
C       TODO: write RE, FLOW
      END IF

  100 FORMAT ('INVALID INPUT')
C     TODO: add FORMAT statements 110, 120
      END
```

복사하지 않고 Git Bash 명령으로 만들 수도 있습니다. `solution.f`가 이미 있으면 덮어쓰지 않습니다.

```bash
[ -e solution.f ] && echo "solution.f already exists" || sed -n '/^```fortran/,/^```/{//!p}' README.md > solution.f
```

## 입력

한 줄에 실수 `V`, `D`, `NU`가 공백으로 구분되어 주어집니다. (`V ≤ 10`, `D ≤ 1`, 올바른 입력이면 `NU ≥ 1.0E-6`)

`1.0E-6`은 C와 같은 지수 표기이며, `READ (*, *)`로 그대로 읽을 수 있습니다.

## 출력

올바른 입력이면 두 줄을 출력합니다.

```
RE = <레이놀즈 수, 소수점 아래 1자리>
FLOW = <흐름의 종류>
```

잘못된 입력이면 한 줄만 출력합니다.

```
INVALID INPUT
```

채점할 때 **공백의 개수는 무시**합니다.

## 예제

**예제 입력 1** (`tests/input1.txt`)

```
0.05 0.02 1.0E-6
```

**예제 출력 1** (`tests/output1.txt`)

```
RE = 1000.0
FLOW = LAMINAR
```

**예제 입력 2** (`tests/input2.txt`)

```
0.15 0.02 1.0E-6
```

**예제 출력 2** (`tests/output2.txt`)

```
RE = 3000.0
FLOW = TRANSITIONAL
```

**예제 입력 3** (`tests/input3.txt`)

```
2.0 0.05 1.0E-6
```

**예제 출력 3** (`tests/output3.txt`)

```
RE = 100000.0
FLOW = TURBULENT
```

**예제 입력 4** (`tests/input4.txt`)

```
1.0 0.1 0.0
```

**예제 출력 4** (`tests/output4.txt`)

```
INVALID INPUT
```

## 힌트

| C | Fortran 77 |
|---|---|
| `if (x < 1) {` | `IF (X .LT. 1.0) THEN` |
| `} else if (x < 2) {` | `ELSE IF (X .LT. 2.0) THEN` |
| `} else {` | `ELSE` |
| `}` | `END IF` |

| C | `<` | `<=` | `>` | `>=` | `==` | `!=` | `&&` | `\|\|` | `!` |
|---|---|---|---|---|---|---|---|---|---|
| Fortran 77 | `.LT.` | `.LE.` | `.GT.` | `.GE.` | `.EQ.` | `.NE.` | `.AND.` | `.OR.` | `.NOT.` |

- `THEN`은 `IF`와 **같은 줄**에 씁니다. `ELSE`에는 `THEN`을 붙이지 않습니다.
- 위에서부터 차례로 검사하므로 `ELSE IF`에 왔다면 `RE`는 이미 2300 이상입니다.
- 문자열은 `FLOW = 'LAMINAR'`처럼 작은따옴표로 넣습니다. 남는 칸은 공백으로 채워집니다.
- `RE`는 최대 `10000000.0`이므로 `F12.1`이면 넉넉합니다.
- `NU`는 꼭 `REAL`로 선언하세요. `IMPLICIT NONE` 없이 선언을 빠뜨리면 `N`으로 시작하는 이름이라 **정수**가 되어 버립니다.

## 실행하고 결과 확인하기

Git Bash에서 이 폴더(`problem3`)로 이동한 뒤 실행합니다.

1. 컴파일합니다. 성공하면 `solution.exe`가 생깁니다.

```bash
gfortran -o solution solution.f
```

2. 예제 입력을 넣어 실행하고 출력을 화면에서 확인합니다. cmd에서는 `solution < tests\input1.txt`로 씁니다.

```bash
./solution < tests/input1.txt
```

3. 테스트 4개를 한 번에 정답 파일과 비교합니다. `PASS 1`부터 `PASS 4`까지 모두 나오면 정답이고, 다른 줄이 있으면 그 줄이 표시됩니다.

```bash
for i in 1 2 3 4; do ./solution < tests/input$i.txt | diff -w - tests/output$i.txt && echo "PASS $i"; done
```

`diff -w`는 공백 차이를 무시하고 비교합니다. 실행 파일 `solution.exe`는 `.gitignore`에 들어 있어 커밋되지 않습니다.
