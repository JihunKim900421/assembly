.intel_syntax noprefix
.global _start

_start:
    mov rax, 7          # rax = 7 (피승수)
    mov rbx, 6          # rbx = 6 (승수)
    mul rbx             # rdx:rax = rax * rbx = 42
                        # 결과: rax = 42, rdx = 0

    nop

    mov edi, eax
    mov eax, 60
    syscall

# mul 소스 : rdx:rax = rax * 소스
#  - 부호없는(unsigned) 곱셈
#  - 64비트 × 64비트 = 128비트 결과
#  - 상위 64비트는 rdx, 하위 64비트는 rax에 저장

/** ★ mul 명령어의 하드웨어 원리 ★

 * 곱셈이 덧셈보다 복잡한 이유
  - 7 × 6 = 7 + 7 + 7 + 7 + 7 + 7? → 너무 느림
  - 곱셈은 병렬화 가능한 알고리즘 사용
  - 대표적: 부분곱(Partial Product) 방식

 * 이진수 곱셈 원리 (손계산처럼)
     0111  (7)
   × 0110  (6)
   ------
     0000  (7 × 0)
    0111   (7 × 1, 한 칸 왼쪽)
   0111    (7 × 1, 두 칸 왼쪽)
  0000     (7 × 0, 세 칸 왼쪽)
  --------
  0101010  (42)

 * 하드웨어 곱셈기 종류
  1. 배열 곱셈기 (Array Multiplier)
     - 부분곱을 2D 배열로 배치
     - 모든 부분곱을 동시에 계산 (병렬)
     - 캐리 전파가 대각선으로 발생

  2. Wallace Tree
     - 부분곱을 3:2 압축기로 빠르게 합산
     - O(log n) 단계로 압축
     - 현대 CPU에서 주로 사용

  3. Booth's Algorithm
     - 연속된 1을 효율적으로 처리
     - 부호있는 곱셈에도 사용

 * 왜 결과가 128비트인가?
  - 64비트 × 64비트 최대값:
    (2^64 - 1) × (2^64 - 1) ≈ 2^128
  - 오버플로우 없이 정확한 결과 보장
  - rdx가 0이 아니면 64비트에 안 들어간다는 의미

 * mul vs imul
  - mul: 부호없는 곱셈 (unsigned)
  - imul: 부호있는 곱셈 (signed)
  - imul은 2/3 피연산자 형태도 지원
    예: imul rax, rbx, 5  (rax = rbx × 5)

 * 곱셈의 비용
  - 덧셈: 1 cycle
  - 곱셈: 3-5 cycles (CPU마다 다름)
  - 나눗셈: 20-80 cycles (훨씬 느림)
  - 이래서 컴파일러가 곱셈을 lea/shift로 대체함
**/
