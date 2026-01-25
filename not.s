.intel_syntax noprefix
.global _start

_start:
    mov rax, 0b11110000 # rax = 240
    not rax             # rax = 0b...0000000000001111 (하위 8비트만 보면 0x0F)
                        # 실제값: 0xFFFFFFFFFFFFFF0F

    # 결과를 exit code로 보려면 하위 8비트만 사용
    and rax, 0xFF       # rax = 15

    nop

    mov edi, eax
    mov eax, 60
    syscall

# not 목적지 : 목적지 = ~목적지
#  - 비트 단위 NOT (보수) 연산
#  - 모든 비트를 반전 (0→1, 1→0)
#  - 플래그에 영향 없음! (유일한 예외)

/** ★ not 명령어의 하드웨어 원리 ★

 * NOT 게이트 (인버터)
  - 가장 단순한 논리 게이트
  - 입력 A → 출력 NOT A
  - 진리표:
    A | NOT A
    0 |   1
    1 |   0

 * CMOS 인버터
  - PMOS 1개 + NMOS 1개로 구현
  - 가장 적은 트랜지스터 사용 (2개)
  - 입력이 LOW → PMOS ON → 출력 HIGH
  - 입력이 HIGH → NMOS ON → 출력 LOW

 * 64비트 NOT
  - 64개의 인버터가 완전히 병렬로 동작
  - 비트 간 의존성 없음 (AND/OR과 동일)
  - 가장 단순하고 빠른 연산 중 하나

 * NOT과 플래그
  - not은 플래그를 변경하지 않음!
  - 다른 논리 연산(and, or, xor)은 플래그 변경
  - 이유: not은 보수 연산용으로 설계됨
  - 뺄셈 등에서 중간 단계로 사용되기 때문

 * 1의 보수 vs 2의 보수
  - 1의 보수: ~X (비트 반전만)
  - 2의 보수: ~X + 1 = -X (음수)
  - not은 1의 보수만 계산
  - neg = not + 1 (2의 보수)

 * 실용적인 NOT 사용법

  1. 비트 마스크 반전
     mov rax, 0xFF
     not rax            # rax = 0xFFFFFFFFFFFFFF00
     and rbx, rax       # rbx의 하위 8비트 클리어

  2. neg 구현
     not rax
     add rax, 1         # neg rax와 동일

  3. AND 마스크에서 클리어 마스크 생성
     mov rax, (1 << 5)  # 5번 비트 설정용
     not rax            # 5번 비트 클리어용
     and rbx, rax       # rbx의 5번 비트 클리어

 * 드 모르간의 법칙
  - NOT(A AND B) = (NOT A) OR (NOT B)
  - NOT(A OR B) = (NOT A) AND (NOT B)
  - 하드웨어 최적화에 활용됨
**/
