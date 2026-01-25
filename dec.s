.intel_syntax noprefix
.global _start

_start:
    mov rax, 100        # rax = 100
    dec rax             # rax = rax - 1 = 99

    nop

    mov edi, eax
    mov eax, 60
    syscall

# dec 목적지 : 목적지 = 목적지 - 1
#  - 값을 1 감소시키는 단항 연산
#  - inc와 마찬가지로 CF(Carry Flag)를 변경하지 않음

/** ★ dec 명령어의 하드웨어 원리 ★

 * dec의 동작 원리
  - dec rax = rax + (-1) = rax + 0xFFFFFFFFFFFFFFFF
  - 2의 보수에서 -1은 모든 비트가 1
  - 가산기에 0xFFFF...를 더하는 것과 같음

 * 빌림(Borrow) 전파
  - 뺄셈에서 빌림은 덧셈의 캐리와 반대 방향
  - 예: 100 - 1 = 99
    - 이진수: 0b1100100 - 0b1 = 0b1100011
    - 최하위 비트: 0 - 1 → 빌림 발생, 결과 1
    - 다음 비트: 0 - 0 - 빌림 → 빌림 발생, 결과 1
    - 계속 전파...

 * 왜 CF를 건드리지 않나? (inc와 동일한 이유)
  - 다중 정밀도 연산에서 borrow 플래그 보존 필요
  - 루프 카운터로 자주 사용되기 때문

 * dec과 Zero Flag
  - dec 후 ZF를 체크하면 카운트다운 루프 구현 가능
  - 예시:
    mov rcx, 10
  loop_start:
    # ... 작업 ...
    dec rcx
    jnz loop_start    # ZF=0이면 점프 (rcx가 0이 아니면)

 * x86 역사적 배경
  - 8086부터 있던 명령어
  - 당시에는 메모리와 코드 크기가 귀했음
  - inc/dec는 1바이트로 인코딩 가능 (32비트 모드)
  - 64비트 모드에서는 REX 프리픽스로 2바이트
**/
