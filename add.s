.intel_syntax noprefix
.global _start

_start:
    mov rax, 10         # rax = 10
    mov rbx, 25         # rbx = 25
    add rax, rbx        # rax = rax + rbx = 35

    nop

    mov edi, eax
    mov eax, 60
    syscall

# add 목적지, 소스 : 목적지 = 목적지 + 소스
#  - 두 값을 더하고 결과를 목적지에 저장
#  - 플래그 레지스터(RFLAGS)에 영향을 줌

/** ★ add 명령어의 하드웨어 원리 ★

 * ALU (Arithmetic Logic Unit)
  - CPU 내부의 산술/논리 연산 전담 회로
  - add 명령은 ALU의 가산기(Adder) 회로를 사용
  - 가산기는 전가산기(Full Adder)를 직렬로 연결한 구조

 * 전가산기 (Full Adder)
  - 3개의 입력: A, B, Carry_in
  - 2개의 출력: Sum, Carry_out
  - Sum = A XOR B XOR Carry_in
  - Carry_out = (A AND B) OR (Carry_in AND (A XOR B))
  - 64비트 덧셈 = 64개의 전가산기 연결

 * Carry Chain (캐리 전파)
  - 하위 비트의 Carry_out이 상위 비트의 Carry_in으로 전달
  - 문제: 캐리 전파가 순차적 → 지연 발생
  - 해결책: Carry Lookahead Adder (CLA)
    → 캐리를 미리 예측하여 병렬 계산

 * 플래그 레지스터 (RFLAGS)
  - CF (Carry Flag): 부호없는 덧셈 오버플로우 감지
  - OF (Overflow Flag): 부호있는 덧셈 오버플로우 감지
  - ZF (Zero Flag): 결과가 0이면 1
  - SF (Sign Flag): 결과의 최상위 비트 (부호)
  - 각 플래그는 별도의 하드웨어 로직으로 동시에 계산됨

 * 왜 add가 빠른가?
  - 현대 CPU는 1 cycle에 add 완료 (CLA 덕분)
  - lea와 달리 플래그를 설정하므로 조건 분기에 활용 가능
  - 파이프라인에서 다른 명령과 병렬 실행 가능
  - CLA(Carry Lookahead Adder) : 자리올림을 미리 예측해서 덧셈을 빠르게 하는 회로
**/
