.intel_syntax noprefix
.global _start

_start:
    mov rax, 5          # rax = 5 = 0b101
    shl rax, 3          # rax = 5 << 3 = 40 = 0b101000
                        # 왼쪽으로 3비트 이동 = 2^3 = 8 곱하기

    nop

    mov edi, eax
    mov eax, 60
    syscall

# shl 목적지, 횟수 : 목적지 = 목적지 << 횟수
# sal과 동일 (Shift Arithmetic Left = Shift Logical Left)
#  - 왼쪽으로 비트 이동
#  - 오른쪽에 0이 채워짐
#  - 2^n 곱셈과 동일한 효과

/** ★ shl 명령어의 하드웨어 원리 ★

 * 시프트 연산의 의미
  - 왼쪽 시프트 1회 = ×2
  - 왼쪽 시프트 n회 = ×2^n
  - 예: 5 << 3 = 5 × 8 = 40

 * 왜 시프트가 곱셈보다 빠른가?
  - 곱셈: 부분곱 생성 + Wallace Tree 압축 (3-5 cycles)
  - 시프트: 단순히 비트 위치 이동 (1 cycle)
  - 하드웨어가 훨씬 단순함

 * Barrel Shifter
  - 임의의 비트 수만큼 한 번에 시프트하는 회로
  - 64비트 CPU에서 0~63비트 시프트 가능
  - 구조: log2(64) = 6단계의 MUX 레이어
    - 1단계: 32비트 시프트 여부
    - 2단계: 16비트 시프트 여부
    - 3단계: 8비트 시프트 여부
    - 4단계: 4비트 시프트 여부
    - 5단계: 2비트 시프트 여부
    - 6단계: 1비트 시프트 여부
  - 모든 시프트량이 1 cycle에 완료!

 * 시프트와 플래그
  - CF: 마지막으로 밀려나간 비트
  - OF: 1비트 시프트에서만 의미 있음 (부호 변경 감지)
  - ZF, SF: 결과에 따라 설정

 * shl vs sal
  - 왼쪽 시프트에서는 완전히 동일
  - 둘 다 오른쪽에 0을 채움
  - 어셈블러에서 같은 opcode로 인코딩됨

 * 실용적인 시프트 사용법

  1. 2의 거듭제곱 곱셈
     shl rax, 4         # rax *= 16

  2. lea와 조합하여 복잡한 곱셈
     lea rax, [rax + rax*4]  # rax *= 5
     shl rax, 2              # rax *= 4, 총 rax *= 20

  3. 비트 마스크 생성
     mov rax, 1
     shl rax, 5         # rax = 0b100000 (5번 비트만 1)

  4. 상위 비트로 값 이동
     shl rax, 32        # 하위 32비트를 상위로

 * 컴파일러의 곱셈 최적화
  - x * 10 → lea rax, [rax + rax*4]; shl rax, 1
  - x * 100 → lea rax, [rax + rax*4]; lea rax, [rax + rax*4]; shl rax, 2
  - 곱셈기보다 빠르거나 같음
**/
