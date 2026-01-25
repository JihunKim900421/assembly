.intel_syntax noprefix
.global _start

_start:
    mov rax, 41         # rax = 41
    inc rax             # rax = rax + 1 = 42

    nop

    mov edi, eax
    mov eax, 60
    syscall

# inc 목적지 : 목적지 = 목적지 + 1
#  - 값을 1 증가시키는 단항 연산
#  - CF(Carry Flag)를 제외한 플래그에 영향

/** ★ inc 명령어의 하드웨어 원리 ★

 * inc vs add의 차이
  - add rax, 1과 결과는 같지만 동작이 다름
  - inc는 CF(Carry Flag)를 변경하지 않음!
  - 이유: 반복문 카운터와 다중 정밀도 연산 분리

 * 왜 CF를 건드리지 않나?
  - 다중 정밀도 덧셈에서 CF는 상위 워드로 전달되어야 함
  - 루프 카운터 증가가 CF를 덮어쓰면 문제 발생
  - 예시:
    adc rax, rbx    # rax += rbx + CF (이전 연산의 캐리)
    inc rcx         # 카운터 증가, CF는 유지됨!

 * 하드웨어 구현
  - 가산기에 상수 1을 고정 입력
  - 또는 Half Adder 체인으로 구현 가능
  - Half Adder: 입력 2개, 캐리 입력 없음
    → Sum = A XOR 1, Carry = A AND 1

 * inc의 최적화 이슈 (현대 CPU)
  - 과거: inc가 add보다 1바이트 짧아서 선호됨
  - 현대: 부분 플래그 업데이트로 파이프라인 스톨 가능
  - 일부 컴파일러는 add reg, 1을 선호
  - 그래도 대부분의 경우 성능 차이 없음

 * 단항 연산의 특징
  - 피연산자가 하나만 필요
  - 인코딩이 짧음 (opcode + ModR/M만으로 충분)
  - inc, dec, neg, not 등이 단항 연산
**/
