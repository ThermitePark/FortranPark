# Problem 9. 문자열: 회문 판별 (Strings)

| 난이도 | 주제 |
|---|---|
| 기초 | 고정 길이 문자열, 부분 문자열 `S(I:I)`, `LEN`, 문자열 비교 |

## 문제

단어 하나를 읽어 길이와 거꾸로 쓴 단어를 출력하고, **회문**인지 판별하세요. 회문은 `LEVEL`처럼 거꾸로 써도 같은 단어입니다.

| 이름 | 자료형 | 용도 |
|---|---|---|
| `S` | `CHARACTER*20` | 입력받은 단어 |
| `R` | `CHARACTER*20` | 거꾸로 쓴 단어 |
| `L` | `INTEGER` | 단어의 실제 길이 |
| `I` | `INTEGER` | 반복 변수 |

Fortran 77의 문자열은 길이가 고정이라, `LEVEL`을 읽어도 뒤에 공백 15칸이 붙어 있습니다. 그래서 **실제 길이를 직접 구하는 것**이 첫 단계입니다.

### 시작 코드

아래 뼈대를 `solution.f`에 옮기고 `TODO` 부분을 채우세요.

```fortran
      PROGRAM P9
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare S, R  (CHARACTER*20)
C     TODO: declare L, I

C     --- INPUT ---
C     TODO: read S  (use '(A)')

C     --- LENGTH WITHOUT TRAILING BLANKS ---
C     TODO: start L from LEN(S)
C     TODO: while S(L:L) is a blank, subtract 1 from L  (use GOTO)

C     --- REVERSE ---
C     TODO: fill R with blanks
C     TODO: loop: copy the characters of S into R in reverse order

C     --- OUTPUT ---
      WRITE (*, 100) L
C     TODO: write R
C     TODO: compare S and R, then write YES or NO

  100 FORMAT ('LENGTH = ', I2)
C     TODO: add FORMAT statements 110, 120
      END
```

복사하지 않고 Git Bash 명령으로 만들 수도 있습니다. `solution.f`가 이미 있으면 덮어쓰지 않습니다.

```bash
[ -e solution.f ] && echo "solution.f already exists" || sed -n '/^```fortran/,/^```/{//!p}' README.md > solution.f
```

## 입력

한 줄에 대문자로만 된 단어가 주어집니다. (1–20글자, 공백 없음)

## 출력

세 줄을 출력합니다.

```
LENGTH = <단어의 길이>
REVERSE = <거꾸로 쓴 단어>
PALINDROME = <YES 또는 NO>
```

채점할 때 **공백의 개수는 무시**합니다.

## 예제

**예제 입력 1** (`tests/input1.txt`)

```
LEVEL
```

**예제 출력 1** (`tests/output1.txt`)

```
LENGTH = 5
REVERSE = LEVEL
PALINDROME = YES
```

**예제 입력 2** (`tests/input2.txt`)

```
FORTRAN
```

**예제 출력 2** (`tests/output2.txt`)

```
LENGTH = 7
REVERSE = NARTROF
PALINDROME = NO
```

**예제 입력 3** (`tests/input3.txt`)

```
A
```

**예제 출력 3** (`tests/output3.txt`)

```
LENGTH = 1
REVERSE = A
PALINDROME = YES
```

## 힌트

### 새로 배우는 문법

이 문제에서 처음 쓰는 문법만 작은 예제로 정리했습니다. 문제의 답은 아니므로, 예제를 보고 필요한 부분을 골라 쓰세요. 따로 적지 않은 선언은 생략했습니다.

#### 1. 고정 길이 문자열

짧은 값을 넣으면 남는 칸이 **공백으로 채워집니다**. C처럼 끝을 알리는 `\0`은 없습니다.

```Fortran
      CHARACTER*8 W
      W = 'CFD'
      WRITE (*, 100) W
  100 FORMAT ('[', A, ']')
```

```
[CFD     ]
```

`W = ' '`라고 쓰면 여덟 칸이 모두 공백이 됩니다.

#### 2. 부분 문자열

`W(시작:끝)`으로 일부만 꺼냅니다. 번호는 1부터이고 **끝 글자도 포함**됩니다. `W`가 `'FORTRAN'`일 때의 예입니다.

| 식 | 결과 |
|---|---|
| `W(1:3)` | `FOR` |
| `W(5:7)` | `RAN` |
| `W(4:4)` | `T` |

한 글자만 꺼낼 때도 `W(4)`가 아니라 `W(4:4)`로 씁니다. C의 `w[3]`에 해당합니다.

#### 3. 한 글자씩 다루기

번호 자리에 반복 변수를 넣습니다. 단어를 한 줄에 한 글자씩 출력하는 예입니다.

```Fortran
      W = 'CFD'
      DO 10 I = 1, 3
        WRITE (*, 100) I, W(I:I)
   10 CONTINUE
  100 FORMAT (I1, ' ', A)
```

```
1 C
2 F
3 D
```

`I + 1`이나 `4 - I` 같은 계산식도 번호로 쓸 수 있습니다.

#### 4. 한 글자씩 바꾸기

부분 문자열은 `=`의 왼쪽에도 올 수 있습니다. 그 자리의 글자만 바뀝니다.

```Fortran
      W = 'CFD'
      W(2:2) = '-'
      WRITE (*, 100) W
  100 FORMAT (A)
```

```
C-D
```

#### 5. 선언한 길이 `LEN`

`LEN(W)`는 들어 있는 글자 수가 아니라 **선언한 길이**입니다. C의 `strlen`과 다릅니다.

| 선언과 값 | `LEN(W)` | 실제 글자 수 |
|---|---|---|
| `CHARACTER*8 W`, `W = 'CFD'` | 8 | 3 |

실제 글자 수는 맨 뒤에서부터 앞으로 오면서 공백이 아닌 글자를 찾으면 알 수 있습니다.

#### 6. 문자열 비교

C의 `strcmp` 없이 숫자처럼 `.EQ.`와 `.NE.`로 비교합니다.

```c
if (strcmp(w, "CFD") == 0) printf("SAME\n");
```

```Fortran
      IF (W .EQ. 'CFD') WRITE (*, 100)
  100 FORMAT ('SAME')
```

뒤에 붙은 공백은 비교할 때 무시되므로, `W`가 `CHARACTER*8`이어도 같다고 나옵니다.

### 풀 때 주의할 점

- `R`은 글자를 넣기 전에 `R = ' '`로 비워 두세요. 그러지 않으면 뒤쪽 칸에 엉뚱한 글자가 남아 비교가 틀릴 수 있습니다.
- 거꾸로 넣을 때는 자리를 직접 써 보면 쉽습니다. 길이가 5라면 `R`의 1번 자리에 `S`의 5번 글자가, 2번 자리에 4번 글자가 들어갑니다.
- 길이를 구하는 반복은 6번 문제의 `IF`와 `GOTO`를 그대로 씁니다. 빠져나갈 조건은 "공백이 아님"입니다.
- `YES`와 `NO`는 `IF` / `ELSE`로 나누어 `WRITE (*, 120) 'YES'`처럼 출력할 수 있습니다. 서식은 `A`입니다.

## 실행하고 결과 확인하기

Git Bash에서 이 폴더(`problem9`)로 이동한 뒤 실행합니다.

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
