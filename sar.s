.intel_syntax noprefix
.global _start

_start:
    # 양수 테스트
    mov rax, 40         # rax = 40 = 0b101000
    sar rax, 3          # rax = 40 >> 3 = 5
                        # 오른쪽 3비트 이동 = 8로 나누기

    # 결과를 rbx에 저장
    mov rbx, rax        # rbx = 5

    # 음수 테스트 (gdb에서 확인)
    mov rax, -40        # rax = -40 = 0xFFFFFFFFFFFFFFD8
    sar rax, 3          # rax = -40 >> 3 = -5 (부호 유지!)
                        # shr였다면 엄청 큰 양수가 됨

    nop

    mov edi, ebx        # exit code = 5
    mov eax, 60
    syscall

# sar 목적지, 횟수 : 목적지 = 목적지 >> 횟수 (산술 시프트)
#  - 오른쪽으로 비트 이동
#  - 왼쪽에 부호 비트(MSB)가 복사되어 채워짐
#  - 부호있는 나눗셈(÷2^n)과 유사

/** ★ sar 명령어의 하드웨어 원리 ★

 * sar vs shr의 결정적 차이
  - shr (Shift Right): 왼쪽에 0을 채움 (논리 시프트)
  - sar (Shift Arithmetic Right): 왼쪽에 부호 비트를 채움 (산술 시프트)

  - 예: -40 (0xFFFFFFFFFFFFFFD8) >> 3
    - shr: 0x1FFFFFFFFFFFFFF8 (양수, 엄청 큰 값)
    - sar: 0xFFFFFFFFFFFFFFFB = -5 (부호 유지)

 * 왜 부호 비트를 복사하나?
  - 2의 보수에서 음수는 상위 비트가 1
  - 오른쪽 시프트 = 나누기 2
  - 음수를 나눠도 음수여야 함
  - 상위에 1을 채워야 음수 유지

 * 하드웨어 구현
  - Barrel Shifter에 부호 확장 로직 추가
  - MUX에서 0 대신 MSB를 선택하는 옵션
  - shr/sar은 같은 회로, 제어 신호만 다름

 * 산술 시프트의 함정
  - sar은 "0으로 향하는 버림"이 아님!
  - -7 sar 2 = -2 (실제 -7/4 = -1.75 → -2로 버림)
  - -7 / 4 = -1 (C언어, 0으로 향하는 버림)
  - 정확한 부호있는 나눗셈이 필요하면 idiv 사용

 * 부호 확장 (Sign Extension)
  - sar의 원리와 동일한 개념
  - 작은 타입을 큰 타입으로 변환할 때 사용
  - 예: 8비트 -5 → 64비트 -5
    - 0xFB → 0xFFFFFFFFFFFFFFFB
  - movsx 명령어가 이 작업 수행

 * 실용적인 sar 사용법

  1. 부호있는 2의 거듭제곱 나눗셈
     sar rax, 2         # rax /= 4 (대략적)

  2. 부호 비트 추출
     sar rax, 63        # rax = 0 (양수) 또는 -1 (음수)
                        # 모든 비트가 부호 비트로 채워짐

  3. 조건 없는 절대값 (트릭)
     mov rbx, rax
     sar rbx, 63        # rbx = 0 or -1
     xor rax, rbx       # 음수면 비트 반전
     sub rax, rbx       # 음수면 +1

 * shr을 써야 할 때
  - 부호없는 값 다룰 때
  - 비트 필드 추출할 때
  - 주소/인덱스 계산할 때
**/
