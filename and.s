.intel_syntax noprefix
.global _start

_start:
    mov rax, 0b11110000 # rax = 240
    mov rbx, 0b10101010 # rbx = 170
    and rax, rbx        # rax = 0b10100000 = 160

    nop

    mov edi, eax
    mov eax, 60
    syscall

# and 목적지, 소스 : 목적지 = 목적지 & 소스
#  - 비트 단위 AND 연산
#  - 각 비트 위치에서 둘 다 1일 때만 결과가 1

/** ★ and 명령어의 하드웨어 원리 ★

 * AND 게이트
  - 가장 기본적인 논리 게이트 중 하나
  - 입력 A, B → 출력 A AND B
  - 진리표:
    A | B | A AND B
    0 | 0 |    0
    0 | 1 |    0
    1 | 0 |    0
    1 | 1 |    1
  - 두 입력이 모두 1일 때만 1 출력

 * 트랜지스터 구현 (CMOS)
  - NMOS 트랜지스터 2개 직렬 연결
  - 둘 다 ON일 때만 전류가 흐름
  - 실제로는 NAND + NOT으로 구현 (더 효율적)

 * 64비트 AND 연산
  - 64개의 AND 게이트가 병렬로 동작
  - 각 비트 위치가 독립적 → 캐리 전파 없음!
  - 덧셈보다 단순: 1 cycle에 완료

 * 실용적인 AND 사용법

  1. 비트 마스킹 (특정 비트만 추출)
     and rax, 0xFF      # 하위 8비트만 남김
     and rax, 0b111     # 하위 3비트만 남김

  2. 짝수/홀수 판별
     and rax, 1         # 결과가 0이면 짝수, 1이면 홀수

  3. 2의 거듭제곱으로 나눈 나머지
     and rax, 7         # rax % 8 (8 = 2^3)
     and rax, 0xFFF     # rax % 4096

  4. 비트 클리어
     and rax, ~(1 << 3) # 3번 비트를 0으로

 * and vs test
  - and: 결과를 목적지에 저장
  - test: 결과를 버리고 플래그만 설정
  - test rax, rax → ZF로 0인지 확인 (rax 보존)
**/
