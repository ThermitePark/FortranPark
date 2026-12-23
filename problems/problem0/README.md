# Problem 0. 프로그램의 기본 구조 (Program Structure)

| 난이도 | 주제 |
|---|---|
| 입문 | `PROGRAM` … `END`, 문장 순서, 고정 형식(열 규칙), 주석, 이어쓰기, `FORMAT` 레이블 |

## 먼저 알아둘 것

### 1. 문장 순서

Fortran 77 프로그램은 다음 순서로 씁니다. `PROGRAM`이 C의 `int main()`에 해당합니다.

| 순서 | 부분 | 예 | C로 치면 |
|---|---|---|---|
| 1 | 시작 | `PROGRAM P0` | `int main(void) {` |
| 2 | 암시적 타입 끄기 | `IMPLICIT NONE` | (해당 없음) |
| 3 | 선언부 | `INTEGER A` | `int a;` |
| 4 | 실행부 | `READ`, 계산, `WRITE` | `scanf`, 계산, `printf` |
| 5 | 끝 | `END` | `return 0; }` |

실행문이 한 번 나온 뒤에는 변수를 선언할 수 없습니다. `FORMAT`은 레이블 번호로 찾아 쓰므로 실행문 사이에 두어도 되고, `END` 바로 앞에 모아 두어도 됩니다.

### 2. 열(칸) 규칙

고정 형식에서는 글자를 **몇 번째 칸에 쓰는지**가 문법입니다.

| 열 | 용도 |
|---|---|
| 1 | `C` 또는 `*`를 쓰면 그 줄 전체가 주석 |
| 1–5 | 레이블 번호 |
| 6 | 공백과 `0`이 아닌 문자를 쓰면 윗줄에서 이어지는 줄 |
| 7–72 | 코드 |
| 73 이후 | 무시됨 |

```
         1         2         3
123456789012345678901234567890
C     COMMENT LINE
      TOTAL = A + B
     &      + C
  100 FORMAT ('A = ', I6)
```

- 1번째 줄은 1열이 `C`라서 주석입니다.
- 2번째 줄은 공백 6칸 뒤인 7열에서 시작하는 코드입니다.
- 3번째 줄은 6열에 `&`가 있어 윗줄과 합쳐져 `TOTAL = A + B + C`가 됩니다.
- 4번째 줄은 레이블 `100`이 1–5열 안에 있고, `FORMAT`이 7열에서 시작합니다.

## 문제

정수 세 개를 읽어 합을 출력하는 프로그램을 작성하세요. 계산보다 **구조를 맞게 쓰는 것**이 목표이므로 다음 조건을 모두 지킵니다.

1. `PROGRAM P0`로 시작하고 `END`로 끝냅니다.
2. `IMPLICIT NONE`을 쓰고 정수 변수 `A`, `B`, `C`, `TOTAL`을 선언합니다.
3. 입력부, 계산부, 출력부 앞에 **주석**을 한 줄씩 답니다.
4. 합을 구하는 문장을 **이어쓰기**로 두 줄에 나누어 씁니다.
5. 숫자 출력은 모두 **레이블이 있는 `FORMAT`** 으로 합니다.

조건을 지켰는지는 아래의 채점으로 확인되지 않으므로 코드를 보면서 직접 점검하세요.

### 시작 코드

아래 뼈대를 `solution.f`에 옮기고 `TODO` 부분을 채우세요.

```fortran
      PROGRAM P0
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare A, B, C, TOTAL

C     --- INPUT ---
C     TODO: read A, B, C

C     --- CALCULATION ---
C     TODO: TOTAL = A + B + C  (use a continuation line)

C     --- OUTPUT ---
      WRITE (*, 100)
C     TODO: write A, B, C, TOTAL

  100 FORMAT ('PROBLEM 0')
C     TODO: add FORMAT statements 110, 120, 130, 140
      END
```

## 입력

한 줄에 정수 `A`, `B`, `C`가 공백으로 구분되어 주어집니다. (`-9999 ≤ A, B, C ≤ 9999`)

## 출력

다섯 줄을 출력합니다.

```
PROBLEM 0
A = <A>
B = <B>
C = <C>
TOTAL = <A + B + C>
```

채점할 때 **공백의 개수는 무시**합니다.

## 예제

**예제 입력 1** (`tests/input1.txt`)

```
1 2 3
```

**예제 출력 1** (`tests/output1.txt`)

```
PROBLEM 0
A = 1
B = 2
C = 3
TOTAL = 6
```

**예제 입력 2** (`tests/input2.txt`)

```
-10 250 7
```

**예제 출력 2** (`tests/output2.txt`)

```
PROBLEM 0
A = -10
B = 250
C = 7
TOTAL = 247
```

## 힌트

- 같은 자료형은 쉼표로 묶어 선언합니다: `INTEGER A, B`
- `READ (*, *) A, B, C`처럼 한 번에 여러 값을 읽을 수 있습니다.
- `WRITE (*, 110) A`는 레이블 `110`의 `FORMAT`으로 `A`를 출력합니다. 정수 6칸은 `I6`입니다.
- `WRITE` 한 번이 한 줄입니다. C의 `\n`은 필요 없습니다.

## 실행하고 결과 확인하기

Git Bash에서 이 폴더(`problems/problem0`)로 이동한 뒤 실행합니다.

1. 컴파일합니다. 성공하면 `solution.exe`가 생깁니다.

```bash
gfortran -std=legacy -o solution solution.f
```

2. 예제 입력을 넣어 실행하고 출력을 화면에서 확인합니다.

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

## 더 해보기: 일부러 틀려 보기

정답을 맞힌 뒤 한 번에 하나씩 바꿔 다시 컴파일해 보세요. 결과를 예상해 보고, 확인한 뒤에는 원래대로 되돌립니다.

| 바꿀 것 | 생각해 볼 점 |
|---|---|
| `READ` 줄의 앞 공백을 한 칸 지워 6열에서 시작하기 | 6열의 `R`은 무엇으로 해석될까? |
| 이어쓰기 줄의 `&`를 지우기 | `+ C`만 남은 줄은 올바른 문장일까? |
| `INTEGER` 선언을 `READ` 아래로 옮기기 | 문장 순서를 어기면 어떻게 될까? |
| `TOTAL` 계산식의 왼쪽을 `TOTL`로 잘못 쓰기 | `IMPLICIT NONE`이 있을 때와 없을 때 무엇이 다를까? |
