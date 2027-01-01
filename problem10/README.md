# Problem 10. FUNCTION: 소수 판별 (Functions)

| 난이도 | 주제 |
|---|---|
| 기초 | `FUNCTION` 만들기와 부르기, 값 돌려주기, `RETURN`, `LOGICAL` 함수 |

## 문제

정수 `A`부터 `B`까지의 소수를 모두 출력하고, 마지막에 개수를 출력하세요. 소수인지 판별하는 부분은 반드시 **함수 `ISPRIM`** 으로 따로 만듭니다.

소수는 1과 자기 자신으로만 나누어떨어지는 2 이상의 정수입니다. 1은 소수가 아닙니다.

**메인 프로그램**

| 이름 | 자료형 | 용도 |
|---|---|---|
| `A`, `B` | `INTEGER` | 범위의 시작과 끝 |
| `I`, `CNT` | `INTEGER` | 반복 변수, 소수의 개수 |
| `ISPRIM` | `LOGICAL` | 사용할 함수 |

**함수 `ISPRIM(N)`**

| 이름 | 자료형 | 용도 |
|---|---|---|
| `N` | `INTEGER` | 판별할 수 (인자) |
| `D` | `INTEGER` | 나누어 볼 수 |
| `ISPRIM` | `LOGICAL` | 소수면 `.TRUE.`, 아니면 `.FALSE.` |

### 시작 코드

아래 뼈대를 `solution.f`에 옮기고 `TODO` 부분을 채우세요.

```fortran
      PROGRAM P10
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare A, B, I, CNT
C     TODO: declare ISPRIM  (LOGICAL)

C     --- INPUT ---
C     TODO: read A, B

C     --- LOOP AND OUTPUT ---
C     TODO: start CNT from 0
C     TODO: loop I = A, B
C     TODO:   if ISPRIM(I) is true, write I and add 1 to CNT
      WRITE (*, 100) CNT

  100 FORMAT ('COUNT = ', I4)
C     TODO: add FORMAT statement 110
      END

C     --- FUNCTION: IS N A PRIME NUMBER? ---
      LOGICAL FUNCTION ISPRIM(N)
      IMPLICIT NONE
C     TODO: declare N, D
C     TODO: start ISPRIM from .FALSE.
C     TODO: return at once if N is less than 2
C     TODO: loop D = 2, N - 1: return if D divides N  (use MOD)
C     TODO: set ISPRIM to .TRUE.
      RETURN
      END
```

복사하지 않고 Git Bash 명령으로 만들 수도 있습니다. `solution.f`가 이미 있으면 덮어쓰지 않습니다.

```bash
[ -e solution.f ] && echo "solution.f already exists" || sed -n '/^```fortran/,/^```/{//!p}' README.md > solution.f
```

## 입력

한 줄에 정수 `A`, `B`가 공백으로 구분되어 주어집니다. (`1 ≤ A ≤ B ≤ 1000`)

## 출력

소수를 작은 것부터 한 줄에 하나씩 출력하고, 마지막 줄에 개수를 출력합니다. 소수가 없으면 개수만 출력합니다.

```
PRIME <소수>
COUNT = <소수의 개수>
```

채점할 때 **공백의 개수는 무시**합니다.

## 예제

**예제 입력 1** (`tests/input1.txt`)

```
1 10
```

**예제 출력 1** (`tests/output1.txt`)

```
PRIME 2
PRIME 3
PRIME 5
PRIME 7
COUNT = 4
```

**예제 입력 2** (`tests/input2.txt`)

```
97 103
```

**예제 출력 2** (`tests/output2.txt`)

```
PRIME 97
PRIME 101
PRIME 103
COUNT = 3
```

**예제 입력 3** (`tests/input3.txt`)

```
90 96
```

**예제 출력 3** (`tests/output3.txt`)

```
COUNT = 0
```

## 힌트

### 새로 배우는 문법

이 문제에서 처음 쓰는 문법만 작은 예제로 정리했습니다. 문제의 답은 아니므로, 예제를 보고 필요한 부분을 골라 쓰세요. 따로 적지 않은 선언은 생략했습니다.

#### 1. 함수 만들고 부르기

함수는 메인 프로그램의 `END` **뒤에** 따로 씁니다. 세제곱을 구하는 전체 프로그램입니다.

```c
int cube(int k) {
    return k * k * k;
}
int main(void) {
    printf("%4d\n", cube(5));
    return 0;
}
```

```Fortran
      PROGRAM EX
      IMPLICIT NONE
      INTEGER CUBE
      WRITE (*, 100) CUBE(5)
  100 FORMAT (I4)
      END

      INTEGER FUNCTION CUBE(K)
      IMPLICIT NONE
      INTEGER K
      CUBE = K * K * K
      RETURN
      END
```

```
 125
```

C와 다른 점은 세 가지입니다.

| | C | Fortran 77 |
|---|---|---|
| 값 돌려주기 | `return 값;` | **함수 이름에 값을 넣음**: `CUBE = 값` |
| 인자의 타입 | 괄호 안에 씀 | 함수 안에서 따로 선언 |
| 부르는 쪽 | 함수를 미리 선언 | 함수 이름의 타입을 **변수처럼 선언** |

부르는 쪽에서 `INTEGER CUBE`를 빠뜨리면 `IMPLICIT NONE` 때문에 컴파일 오류가 납니다.

#### 2. 참과 거짓을 돌려주는 함수

타입을 `LOGICAL`로 하고 `.TRUE.`나 `.FALSE.`를 넣습니다. 짝수인지 알려 주는 함수입니다.

```Fortran
      LOGICAL FUNCTION EVEN(K)
      IMPLICIT NONE
      INTEGER K
      EVEN = MOD(K, 2) .EQ. 0
      RETURN
      END
```

부르는 쪽에서는 `IF`의 조건에 그대로 씁니다. `.EQ. .TRUE.`는 붙이지 않습니다.

```Fortran
      IF (EVEN(I)) THEN
        WRITE (*, 100) I
      END IF
  100 FORMAT (I3, ' IS EVEN')
```

#### 3. 중간에 끝내는 `RETURN`

`RETURN`을 만나면 함수가 바로 끝나고, 그때 **함수 이름에 들어 있던 값**이 돌아갑니다. 제곱이 `N` 이상이 되는 가장 작은 수를 찾는 함수입니다.

```Fortran
      INTEGER FUNCTION ROOT(N)
      IMPLICIT NONE
      INTEGER N, K
      ROOT = N
      DO 10 K = 1, N
        IF (K * K .GE. N) THEN
          ROOT = K
          RETURN
        END IF
   10 CONTINUE
      RETURN
      END
```

| 부르기 | 결과 | 이유 |
|---|---|---|
| `ROOT(9)` | 3 | `3 * 3 = 9` |
| `ROOT(10)` | 4 | `3 * 3`은 모자라고 `4 * 4 = 16` |

찾자마자 나가므로 나머지는 반복하지 않습니다.

#### 4. 변수는 서로 따로입니다

메인과 함수는 변수와 레이블을 **공유하지 않습니다**. 양쪽에 `I`나 레이블 `10`이 있어도 서로 다른 것입니다. 그래서 `IMPLICIT NONE`과 선언도 함수마다 따로 써야 합니다.

단, **인자는 예외**입니다. C와 달리 원본이 그대로 전달되므로, 함수 안에서 `N`을 바꾸면 부른 쪽의 변수도 바뀝니다. 자세한 내용은 11번 문제에서 다룹니다.

### 풀 때 주의할 점

- `ISPRIM` 안에서 `N`의 값을 바꾸지 마세요. 메인의 반복 변수 `I`가 함께 바뀝니다.
- `ISPRIM = .FALSE.`로 시작하면, 중간에 `RETURN`해도 거짓이 돌아갑니다. 끝까지 나누어떨어지지 않았을 때만 `.TRUE.`로 바꾸세요.
- `N`이 2이면 `DO 10 D = 2, 1`이 되어 반복을 한 번도 하지 않고 소수로 판별됩니다. 따로 처리할 필요가 없습니다.
- 이름이 `ISPRIME`이 아닌 이유는, 표준 Fortran 77에서 이름이 **최대 6글자**이기 때문입니다. gfortran은 더 긴 이름도 받아 주지만 옛 코드의 이름이 짧은 까닭입니다.

## 실행하고 결과 확인하기

Git Bash에서 이 폴더(`problem10`)로 이동한 뒤 실행합니다.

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
