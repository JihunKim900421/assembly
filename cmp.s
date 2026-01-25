.intel_syntax noprefix
.global _start

_start:
    /**
     * if (a == 10) then b = 1 else b = 0
     * C 코드:
     * int a = 10;
     * int b;
     *   if (a == 10) {
     *       b = 1;
     *   } else {
     *       b = 0;
     *   }
    */

    mov rax, 10         # a = 10

    cmp rax, 10         # a == 10 ?
    jne else_branch     # 같지 않으면 else로 점프

then_branch:
    mov rbx, 1          # b = 1 (조건 참)
    jmp end_if          # if문 끝으로 점프 (else 건너뛰기)

else_branch:
    mov rbx, 0          # b = 0 (조건 거짓)

end_if:
    # 여기서 rbx = 1 (a가 10이었으므로)
    nop

    mov edi, ebx        # exit code = rbx (1)
    mov eax, 60
    syscall


/** ★ 어셈블리 제어문 기초 ★

 * 고급 언어 vs 어셈블리 비교

  [if-else]
  ┌─────────────────────────────────────────────────────┐
  │ C 코드                │ 어셈블리                    │
  ├─────────────────────────────────────────────────────┤
  │ if (a == 10) {        │     cmp rax, 10            │
  │                       │     jne else_branch        │
  │     b = 1;            │ then_branch:               │
  │                       │     mov rbx, 1             │
  │                       │     jmp end_if             │
  │ } else {              │ else_branch:               │
  │     b = 0;            │     mov rbx, 0             │
  │ }                     │ end_if:                    │
  └─────────────────────────────────────────────────────┘

 * 핵심 패턴

  1. cmp로 비교
  2. 조건에 맞지 않으면 점프 (주의: 반대 조건!)
  3. 조건 맞으면 그대로 실행
  4. jmp로 else 건너뛰기

 * 왜 "반대 조건"으로 점프하나?

  if (a == 10)을 구현할 때:
  - "같으면" 실행하고 싶음
  - 그래서 "같지 않으면(jne)" else로 점프
  - 점프 안 하면 then 실행

 * 자주 쓰는 조건 점프

  │ 원하는 조건     │ 점프 명령어 │ 의미              │
  ├─────────────────┼─────────────┼───────────────────┤
  │ a == b          │ je          │ Jump if Equal     │
  │ a != b          │ jne         │ Jump if Not Equal │
  │ a < b (signed)  │ jl          │ Jump if Less      │
  │ a > b (signed)  │ jg          │ Jump if Greater   │
  │ a <= b (signed) │ jle         │ Jump if Less/Eq   │
  │ a >= b (signed) │ jge         │ Jump if Greater/Eq│

 * 실행 흐름 시각화

  rax = 10 일 때:
  ┌─────────────────┐
  │ cmp rax, 10     │ ← 10 - 10 = 0, ZF = 1
  │ jne else_branch │ ← ZF=1이므로 점프 안 함!
  │ mov rbx, 1      │ ← 실행됨 ✓
  │ jmp end_if      │ ← else 건너뜀
  │ mov rbx, 0      │ ← 실행 안 됨
  │ end_if:         │
  └─────────────────┘
  결과: rbx = 1

  rax = 5 일 때:
  ┌─────────────────┐
  │ cmp rax, 10     │ ← 5 - 10 = -5, ZF = 0
  │ jne else_branch │ ← ZF=0이므로 점프! ──┐
  │ mov rbx, 1      │ ← 실행 안 됨        │
  │ jmp end_if      │                      │
  │ mov rbx, 0      │ ← 실행됨 ✓ ←────────┘
  │ end_if:         │
  └─────────────────┘
  결과: rbx = 0

 * ═══════════════════════════════════════════════════
 * ★ 플래그 (Flags) 란? ★
 * ═══════════════════════════════════════════════════

 * 플래그 = CPU의 "메모장"
  - 연산할 때마다 결과에 대한 정보를 기록
  - "결과가 0이었어", "음수였어" 같은 메모
  - 조건 점프가 이 메모를 보고 점프 여부 결정

 * 주요 플래그 4개

  │ 플래그 │ 이름       │ 1이 되는 경우       │ 예시            │
  ├────────┼────────────┼─────────────────────┼─────────────────┤
  │ ZF     │ Zero Flag  │ 결과가 0            │ 10 - 10 = 0     │
  │ SF     │ Sign Flag  │ 결과가 음수         │ 5 - 10 = -5     │
  │ CF     │ Carry Flag │ 자리올림/빌림 발생  │ (unsigned 용)   │
  │ OF     │ Overflow   │ 부호 오버플로우     │ (signed 용)     │

 * cmp가 하는 일

  cmp rax, 10
  ─────────────
  1. rax - 10 계산
  2. 결과는 버림 (rax 값 안 바뀜!)
  3. 플래그만 설정

  예: rax = 10
      10 - 10 = 0 → ZF = 1 (결과가 0이니까)

  예: rax = 5
      5 - 10 = -5 → ZF = 0, SF = 1 (0 아니고, 음수니까)

 * 조건 점프가 플래그를 읽는다

  je  (Jump if Equal)     → ZF = 1 이면 점프
  jne (Jump if Not Equal) → ZF = 0 이면 점프
  jl  (Jump if Less)      → SF ≠ OF 이면 점프
  jg  (Jump if Greater)   → SF = OF and ZF = 0 이면 점프

 * 전체 흐름 정리

  ┌──────────────┐     ┌──────────────┐     ┌──────────────┐
  │     cmp      │  →  │    플래그     │  →  │   조건 점프   │ 
  │  (비교/연산)  │     │  (결과 기록)  │      │ (플래그 확인)  │
  └──────────────┘     └──────────────┘     └──────────────┘

  예: if (a == 10)

  cmp rax, 10     →  ZF = 1 (같음)   →  jne: ZF=0? 아니니까 점프 안 함
                                          → then 실행

  cmp rax, 10     →  ZF = 0 (다름)   →  jne: ZF=0? 맞으니까 점프!
  (rax = 5)                              → else 실행

 * gdb에서 플래그 확인하기

  (gdb) info registers eflags

  출력 예:
  eflags  0x246 [ PF ZF IF ]
                    ↑
                   ZF가 있으면 Zero Flag = 1

**/
