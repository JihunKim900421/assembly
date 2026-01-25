.intel_syntax noprefix
.global _start

_start:
    mov rax, 0b11110000 # rax = 240
    mov rbx, 0b00001111 # rbx = 15
    or rax, rbx         # rax = 0b11111111 = 255

    nop

    mov edi, eax
    mov eax, 60
    syscall

# or 목적지, 소스 : 목적지 = 목적지 | 소스
#  - 비트 단위 OR 연산
#  - 각 비트 위치에서 하나라도 1이면 결과가 1

/** ★ or 명령어의 하드웨어 원리 ★

 * OR 게이트
  - 기본 논리 게이트
  - 입력 A, B → 출력 A OR B
  - 진리표:
    A | B | A OR B
    0 | 0 |   0
    0 | 1 |   1
    1 | 0 |   1
    1 | 1 |   1
  - 하나라도 1이면 1 출력

 * 트랜지스터 구현 (CMOS)
  - NMOS 트랜지스터 2개 병렬 연결
  - 하나라도 ON이면 전류가 흐름
  - 실제로는 NOR + NOT으로 구현

 * NAND/NOR: 만능 게이트
  - 모든 논리 게이트는 NAND만으로 구현 가능
  - 모든 논리 게이트는 NOR만으로 구현 가능
  - AND = NAND + NOT = NAND(NAND(A,B), NAND(A,B))
  - 실제 CPU는 NAND/NOR 기반으로 설계

 * 실용적인 OR 사용법

  1. 비트 설정 (Set)
     or rax, (1 << 3)   # 3번 비트를 1로 설정
     or rax, 0x80       # 최상위 비트 설정

  2. 플래그 조합
     or rax, rbx        # 두 플래그 집합 병합

  3. 0인지 빠르게 확인 (두 값 중 하나라도 0이 아닌지)
     or rax, rbx
     jnz not_both_zero

  4. ASCII 대문자→소문자
     or al, 0x20        # 'A'(0x41) → 'a'(0x61)

 * or vs add
  - 겹치는 비트가 없으면 or과 add 결과 같음
  - or은 캐리 전파가 없어서 더 빠를 수 있음
  - 비트 조작 의도를 명확히 할 때 or 사용
**/
