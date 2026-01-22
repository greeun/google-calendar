# Google Calendar Skill

[English](README.md)

Claude Code에서 자연어로 구글 캘린더를 관리하는 스킬입니다.

## 기능

- **일정 조회**: 오늘, 이번 주, 특정 날짜 일정 확인
- **일정 생성**: 자연어로 일정 추가
- **일정 검색**: 키워드로 일정 찾기
- **일정 삭제**: 제목과 날짜로 일정 삭제
- **멀티 캘린더**: 25개 이상 캘린더 동시 지원

## 빠른 시작

### 1. gcalcli 설치

```bash
brew install gcalcli
```

### 2. Google Cloud 설정

1. [Google Cloud Console](https://console.cloud.google.com/) 접속
2. 새 프로젝트 생성 (또는 기존 선택)
3. **Google Calendar API 활성화**:
   - "API 및 서비스" → "라이브러리"
   - "Google Calendar API" 검색 → 사용 설정

### 3. OAuth 인증 정보 생성

1. "API 및 서비스" → "사용자 인증 정보"
2. "사용자 인증 정보 만들기" → "OAuth 클라이언트 ID"
3. 동의 화면 구성 (외부, 앱 이름, 이메일)
4. 애플리케이션 유형: **데스크톱 앱**
5. 이름: `gcalcli`
6. **Client ID**와 **Client Secret** 복사

### 4. 인증

```bash
gcalcli list
```

Client ID와 Client Secret 입력 후 브라우저에서 Google 계정 인증.

**완료!** 인증 정보는 `~/.gcalcli_oauth`에 저장됩니다.

## 사용법

Claude에게 자연스럽게 말하세요. 스킬이 모든 걸 자동으로 처리합니다.

### 일정 조회

```
"오늘 일정 알려줘"
"이번 주 일정 보여줘"
"1월 28일 일정"
"다음 주 일정"
```

### 일정 생성

```
"내일 오후 2시에 팀 미팅 잡아줘"
"1월 28일 저녁 8시에 2시간짜리 세미나 추가"
"다음 주 월요일 오전 9시 스탠드업 추가"
```

### 일정 검색

```
"세미나 일정 찾아줘"
"이번 달 미팅 검색"
```

### 일정 삭제

```
"1월 23일 테스트 미팅 삭제해줘"
"내일 오후 3시 약속 취소"
```

## 파일 구조

```
google-calendar/
├── SKILL.md            # 스킬 정의 및 명령어
├── README.md           # 영문 문서
└── scripts/
    └── gcal.sh        # Wrapper 스크립트 (인증 자동 확인)
```

**사용자 설정 (자동 생성):**
```
~/.gcalcli_oauth       # OAuth 토큰
```

## 작동 방식

```
사용자: "내일 저녁 8시에 세미나 추가"
  ↓
Claude → scripts/gcal.sh add --title "세미나" --when "tomorrow 20:00"
  ↓
gcal.sh → 인증 확인 → gcalcli 호출
  ↓
일정 생성 ✅
```

## 문제 해결

### "gcalcli not found"

```bash
brew install gcalcli
```

### "OAuth authentication required"

Wrapper 스크립트가 자동으로 설정 가이드를 표시합니다. 빠른 시작의 2-4단계를 따르세요.

### 재인증

```bash
rm ~/.gcalcli_oauth
gcalcli list
```

## 고급 사용법

### 멀티 캘린더

모든 캘린더 목록 확인:
```bash
./scripts/gcal.sh list
```

스킬은 모든 캘린더를 동시에 조회합니다. 일정에 소속 캘린더가 표시됩니다.

### 시간 형식

**자연어 (권장):**
- `내일 오후 2시`
- `다음 주 월요일 오전 10시`
- `금요일 오후`

**절대 시간:**
- `2026-01-28 20:00`

### 일정 기간

기본값: 60분

요청에 기간을 포함하세요:
```
"내일 오후 3시에 2시간짜리 회의 추가"
"다음 주 월요일에 30분짜리 스탠드업 추가"
```

## 기술 세부사항

**테스트된 gcalcli 버전:** 4.5.1
**지원 캘린더 수:** 25개 이상 동시
**인증 방식:** OAuth 2.0 (Desktop app)

## 링크

- [gcalcli](https://github.com/insanum/gcalcli)
- [Google Calendar API](https://developers.google.com/calendar)
- [Google Cloud Console](https://console.cloud.google.com/)

## 라이선스

MIT
