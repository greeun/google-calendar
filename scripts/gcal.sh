#!/bin/bash
#
# Google Calendar CLI Wrapper
# gcalcli를 사용하여 Google Calendar 작업 수행
#

set -e

# 색상 정의
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

# gcalcli 경로 찾기
GCALCLI_PATH=""
if command -v gcalcli &> /dev/null; then
    GCALCLI_PATH="gcalcli"
elif [ -f "/opt/homebrew/bin/gcalcli" ]; then
    GCALCLI_PATH="/opt/homebrew/bin/gcalcli"
elif [ -f "/usr/local/bin/gcalcli" ]; then
    GCALCLI_PATH="/usr/local/bin/gcalcli"
fi

# 1. gcalcli 설치 확인
if [ -z "$GCALCLI_PATH" ]; then
    echo -e "${RED}에러: gcalcli가 설치되지 않았습니다.${NC}" >&2
    echo "" >&2
    echo "설치 방법:" >&2
    echo "  brew install gcalcli" >&2
    echo "" >&2
    echo "설치 후 다시 시도해주세요." >&2
    exit 1
fi

# 2. 인증 상태 확인 (list 명령으로 테스트)
if ! $GCALCLI_PATH list --nocolor &> /dev/null; then
    echo -e "${YELLOW}⚠️  gcalcli OAuth 인증이 필요합니다.${NC}" >&2
    echo "" >&2
    echo "설정 방법:" >&2
    echo "" >&2
    echo "1. Google Cloud Console 접속" >&2
    echo "   https://console.cloud.google.com/" >&2
    echo "" >&2
    echo "2. 새 프로젝트 생성 (또는 기존 프로젝트 선택)" >&2
    echo "" >&2
    echo "3. Google Calendar API 활성화" >&2
    echo "   - APIs & Services > Enable APIs and Services" >&2
    echo "   - 'Google Calendar API' 검색 > Enable 클릭" >&2
    echo "" >&2
    echo "4. OAuth 2.0 Client ID 생성" >&2
    echo "   - APIs & Services > Credentials" >&2
    echo "   - Create Credentials > OAuth client ID" >&2
    echo "   - Application type: Desktop app" >&2
    echo "   - Name: gcalcli (또는 원하는 이름)" >&2
    echo "   - Create 클릭" >&2
    echo "   - Client ID와 Client Secret 복사" >&2
    echo "" >&2
    echo "5. gcalcli 인증:" >&2
    echo "   $GCALCLI_PATH list" >&2
    echo "" >&2
    echo "6. 프롬프트에 Client ID와 Client Secret 입력" >&2
    echo "" >&2
    echo "7. 브라우저에서 Google 계정 인증 완료" >&2
    echo "" >&2
    echo -e "${GREEN}설정 완료 후 다시 시도해주세요.${NC}" >&2
    exit 1
fi

# 3. 명령 실행
$GCALCLI_PATH "$@"
