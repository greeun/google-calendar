---
name: google-calendar
description: Google Calendar 일정 CRUD. "오늘 일정", "내일 2시 미팅 추가", "세미나 검색" 등 일정 관련 요청에 사용.
---

# Google Calendar Skill

gcalcli를 사용한 Google Calendar 관리 스킬입니다.

## 실행 방법

**항상 wrapper 스크립트 사용:**

```bash
/Users/uni4love/project/workspace/211-withwiz/claude-utils/claude-skills/google-calendar/scripts/gcal.sh <command>
```

Wrapper가 자동으로:
- gcalcli 설치 확인
- OAuth 인증 확인
- 에러 시 가이드 제공

**필수 옵션:**
- 일정 생성 시: `--calendar "Personal" --noprompt`
- 조회 시: `--nocolor` (Claude가 읽기 쉽게)

## 명령어 매핑

### 일정 조회 (agenda)

| 사용자 요청 | 명령어 |
|------------|--------|
| "오늘 일정" | `gcal.sh agenda --nocolor` |
| "이번 주 일정" | `gcal.sh agenda --nocolor "today" "1 week"` |
| "내일 일정" | `gcal.sh agenda --nocolor "tomorrow"` |
| "1월 28일 일정" | `gcal.sh agenda --nocolor "2026-01-28"` |

**형식:**
- 항상 `--nocolor` 사용
- 날짜 범위: `"시작" "종료"`

### 일정 생성 (add)

| 사용자 요청 | 명령어 |
|------------|--------|
| "내일 오후 2시 미팅" | `gcal.sh --calendar "Personal" add --title "미팅" --when "tomorrow 14:00" --duration 60 --noprompt` |
| "1월 28일 20시 세미나 2시간" | `gcal.sh --calendar "Personal" add --title "세미나" --when "2026-01-28 20:00" --duration 120 --noprompt` |

**필수:**
- `--calendar "Personal"` - 대상 캘린더
- `--noprompt` - 대화형 비활성화

**선택:**
- `--description "내용"` - 설명
- `--where "장소"` - 위치
- `--duration MINUTES` - 기간 (기본: 60)

### 일정 검색 (search)

```bash
gcal.sh search "키워드"
```

**예시:**
- `gcal.sh search "세미나"` → 모든 세미나 일정 검색

### 일정 삭제 (delete)

```bash
gcal.sh --calendar "Personal" delete --iamaexpert "제목" "날짜"
```

**예시:**
- `gcal.sh --calendar "Personal" delete --iamaexpert "테스트" "2026-01-23"`

**옵션:**
- `--iamaexpert` - 확인 프롬프트 건너뜀

## 시간 형식

**자연어 (권장):**
- `tomorrow 14:00` - 내일 오후 2시
- `next monday 10am` - 다음 주 월요일 10시
- `tomorrow afternoon` - 내일 오후

**절대 시간:**
- `2026-01-28 20:00` - ISO 형식
- `YYYY-MM-DD HH:MM` 권장

## 일정 기간

기본: **60분**

지정: `--duration MINUTES`
- `--duration 30` → 30분
- `--duration 120` → 2시간

## 캘린더

**목록 조회:**
```bash
gcal.sh list
```

**특정 캘린더 사용:**
```bash
gcal.sh --calendar "캘린더명" <command>
```

## 에러 처리

Wrapper 스크립트가 자동으로 처리:

**gcalcli 미설치** → 설치 방법 안내
**OAuth 미인증** → 설정 가이드 출력
**네트워크 에러** → gcalcli 에러 메시지 표시

## 예시

```bash
# 오늘 일정
gcal.sh agenda --nocolor

# 이번 주
gcal.sh agenda --nocolor "today" "1 week"

# 일정 추가
gcal.sh --calendar "Personal" add \
  --title "팀 미팅" \
  --when "tomorrow 14:00" \
  --duration 60 \
  --noprompt

# 검색
gcal.sh search "미팅"

# 삭제
gcal.sh --calendar "Personal" delete --iamaexpert "테스트" "2026-01-23"
```

## 중요 사항

1. **항상 `gcal.sh` 사용** - gcalcli 직접 호출 금지
2. **일정 생성**: `--calendar "Personal" --noprompt` 필수
3. **일정 조회**: `--nocolor` 필수
4. **시간 형식**: `YYYY-MM-DD HH:MM` 권장

## 문제 해결

`gcal.sh`가 자동으로 처리.
재인증 필요 시: `rm ~/.gcalcli_oauth && gcalcli list`
