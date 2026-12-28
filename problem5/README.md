# Problem 5. 중첩 반복문: 구구단 (Nested DO Loops)

| 난이도 | 주제 |
|---|---|
| 기초 | 이중 `DO`, 레이블 두 개 쓰기, 값 여러 개를 한 줄에 맞춰 출력하기 |

## 문제

정수 `A`, `B`를 읽어 `A`단부터 `B`단까지 구구단을 출력하세요.

| 이름 | 자료형 | 용도 |
|---|---|---|
| `A` | `INTEGER` | 시작하는 단 |
| `B` | `INTEGER` | 끝나는 단 |
| `I` | `INTEGER` | 바깥 반복 변수 (단) |
| `J` | `INTEGER` | 안쪽 반복 변수 (1–9) |

다음 조건을 지킵니다.

1. `DO`를 **두 겹**으로 쓰고, 각각 다른 레이블로 끝냅니다.
2. 곱한 결과는 두 칸에 맞춰 출력해 `=` 뒤의 숫자가 세로로 정렬되게 합니다.

### 시작 코드

아래 뼈대를 `solution.f`에 옮기고 `TODO` 부분을 채우세요.

```fortran
      PROGRAM P5
      IMPLICIT NONE
C     --- DECLARATIONS ---
C     TODO: declare A, B, I, J

C     --- INPUT ---
C     TODO: read A, B

C     --- LOOPS AND OUTPUT ---
C     TODO: outer loop  DO 20 I = A, B
        WRITE (*, 100) I
C     TODO:   inner loop  DO 10 J = 1, 9
C     TODO:     write I, J, I * J
C     TODO:   10 CONTINUE  (end of the inner loop)
C     TODO: 20 CONTINUE  (end of the outer loop)

  100 FORMAT ('TABLE ', I1)
C     TODO: add FORMAT statement 110
      END
```

복사하지 않고 Git Bash 명령으로 만들 수도 있습니다. `solution.f`가 이미 있으면 덮어쓰지 않습니다.

```bash
[ -e solution.f ] && echo "solution.f already exists" || sed -n '/^```fortran/,/^```/{//!p}' README.md > solution.f
```

## 입력

한 줄에 정수 `A`, `B`가 공백으로 구분되어 주어집니다. (`1 ≤ A ≤ B ≤ 9`)

## 출력

단마다 열 줄을 출력합니다. 첫 줄은 제목이고, 이어서 `J`가 1부터 9까지인 아홉 줄이 나옵니다.

```
TABLE <I>
<I> X <J> = <I * J>
```

채점할 때 **공백의 개수는 무시**하므로, 숫자가 세로로 맞는지는 화면에서 직접 확인하세요.

## 예제

**예제 입력 1** (`tests/input1.txt`)

```
2 3
```

**예제 출력 1** (`tests/output1.txt`)

```
TABLE 2
2 X 1 =  2
2 X 2 =  4
2 X 3 =  6
2 X 4 =  8
2 X 5 = 10
2 X 6 = 12
2 X 7 = 14
2 X 8 = 16
2 X 9 = 18
TABLE 3
3 X 1 =  3
3 X 2 =  6
3 X 3 =  9
3 X 4 = 12
3 X 5 = 15
3 X 6 = 18
3 X 7 = 21
3 X 8 = 24
3 X 9 = 27
```

**예제 입력 2** (`tests/input2.txt`)

```
9 9
```

**예제 출력 2** (`tests/output2.txt`)

```
TABLE 9
9 X 1 =  9
9 X 2 = 18
9 X 3 = 27
9 X 4 = 36
9 X 5 = 45
9 X 6 = 54
9 X 7 = 63
9 X 8 = 72
9 X 9 = 81
```

## 힌트

### 새로 배우는 문법

이 문제에서 처음 쓰는 문법만 작은 예제로 정리했습니다. 문제의 답은 아니므로, 예제를 보고 필요한 부분을 골라 쓰세요. 예제에는 선언을 생략했습니다.

#### 1. 이중 `DO`

반복문 안에 반복문을 넣고, 레이블을 **서로 다르게** 붙입니다.

```c
for (i = 1; i <= 2; i++) {
    for (j = 1; j <= 3; j++) {
        printf("I = %d, J = %d\n", i, j);
    }
}
```

```Fortran
      DO 20 I = 1, 2
        DO 10 J = 1, 3
          WRITE (*, 100) I, J
   10   CONTINUE
   20 CONTINUE
  100 FORMAT ('I = ', I1, ', J = ', I1)
```

```
I = 1, J = 1
I = 1, J = 2
I = 1, J = 3
I = 2, J = 1
I = 2, J = 2
I = 2, J = 3
```

바깥이 한 번 돌 때 안쪽은 처음부터 끝까지 돕니다. 안쪽이 먼저 끝나야 하므로 `10 CONTINUE`가 `20 CONTINUE`보다 **위에** 옵니다.

#### 2. 바깥 반복에서만 할 일

안쪽 반복의 앞이나 뒤에 쓴 문장은 바깥이 한 번 돌 때 **한 번만** 실행됩니다. 묶음마다 구분선을 넣는 예입니다.

```Fortran
      DO 20 I = 1, 2
        DO 10 J = 1, 2
          WRITE (*, 100) I, J
   10   CONTINUE
        WRITE (*, 110)
   20 CONTINUE
  100 FORMAT (I1, ', ', I1)
  110 FORMAT ('----')
```

```
1, 1
1, 2
----
2, 1
2, 2
----
```

#### 3. `FORMAT`에 글자와 숫자 섞기

`WRITE`에 적은 값이 `FORMAT`의 숫자 자리에 **왼쪽부터 차례로** 들어갑니다. C의 `%d`, `%f`와 같습니다.

```c
printf("N = %d, X = %4.2f\n", 3, 1.5);
```

```Fortran
      WRITE (*, 100) 3, 1.5
  100 FORMAT ('N = ', I1, ', X = ', F4.2)
```

```
N = 3, X = 1.50
```

#### 4. `WRITE`에 계산식 바로 쓰기

따로 변수를 만들지 않아도 됩니다. `N`이 5일 때의 예입니다.

```Fortran
      WRITE (*, 100) N, N + 1
  100 FORMAT (I1, ' -> ', I1)
```

```
5 -> 6
```

#### 5. 칸 수로 세로줄 맞추기

`I` 뒤의 숫자는 출력할 칸 수입니다. 값은 오른쪽에 붙고, 모자란 칸은 공백으로 채워집니다.

| 값 | `I1` | `I2` | `I3` |
|---|---|---|---|
| `7` | `[7]` | `[ 7]` | `[  7]` |
| `42` | `[*]` | `[42]` | `[ 42]` |

칸이 모자라면 숫자 대신 `*`가 나오므로 가장 큰 값에 맞춰 정하세요.

### 풀 때 주의할 점

- 레이블은 들여쓰기와 상관없이 항상 1–5열에 씁니다. 들여쓰기는 7열부터만 합니다.
- 제목 `TABLE`은 단마다 한 번만 나와야 합니다. 바깥 반복 안, 안쪽 반복 **앞**에 두세요.

## 실행하고 결과 확인하기

Git Bash에서 이 폴더(`problem5`)로 이동한 뒤 실행합니다.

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
