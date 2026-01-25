.intel_syntax noprefix
.global _start

_start:
    mov rax, 0b11110000 # rax = 240
    mov rbx, 0b10101010 # rbx = 170
    xor rax, rbx        # rax = 0b01011010 = 90

    # 유명한 패턴: 레지스터 0으로 초기화
    xor rcx, rcx        # rcx = 0 (mov rcx, 0보다 효율적)

    nop

    mov edi, eax
    mov eax, 60
    syscall

# xor 목적지, 소스 : 목적지 = 목적지 ^ 소스
#  - 비트 단위 XOR (배타적 OR) 연산
#  - 각 비트 위치에서 둘이 다르면 1, 같으면 0

/** ★ xor 명령어의 하드웨어 원리 ★

 * XOR 게이트
  - eXclusive OR (배타적 논리합)
  - 진리표:
    A | B | A XOR B
    0 | 0 |    0
    0 | 1 |    1
    1 | 0 |    1
    1 | 1 |    0
  - 입력이 다르면 1, 같으면 0

 * XOR의 특별한 성질
  - A XOR A = 0 (같은 값끼리 XOR하면 0)
  - A XOR 0 = A (0과 XOR하면 원래 값)
  - A XOR B XOR B = A (두 번 XOR하면 원래 값 복구)
  - 교환법칙: A XOR B = B XOR A
  - 결합법칙: (A XOR B) XOR C = A XOR (B XOR C)

 * 하드웨어 구현
  - XOR = (A AND NOT B) OR (NOT A AND B)
  - 또는: XOR = (A OR B) AND (NOT (A AND B))
  - 트랜지스터 약 8~12개로 구현

 * xor reg, reg가 특별한 이유
  - mov reg, 0보다 선호되는 이유:
    1. 인코딩이 짧음 (3바이트 vs 5-7바이트)
    2. 의존성 해제: CPU가 이전 값과 무관함을 인지
    3. 실행 유닛 없이 레지스터 파일에서 직접 처리 (최신 CPU)

 * 실용적인 XOR 사용법

  1. 레지스터 초기화
     xor rax, rax       # rax = 0 (가장 효율적)

  2. 비트 토글 (0↔1 반전)
     xor rax, (1 << 3)  # 3번 비트 반전

  3. 값 교환 (임시 변수 없이)
     xor rax, rbx
     xor rbx, rax
     xor rax, rbx       # rax, rbx 값 교환 완료

  4. 암호화의 기본
     xor rax, key       # 간단한 암호화
     xor rax, key       # 같은 키로 복호화

  5. 패리티 계산
     - XOR 체인으로 1의 개수가 홀수인지 확인

 * 전가산기에서의 XOR
  - Sum = A XOR B XOR Carry_in
  - XOR은 덧셈의 핵심 연산!
**/
