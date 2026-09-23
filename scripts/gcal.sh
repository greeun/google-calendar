#!/bin/bash
#
# Google Calendar CLI Wrapper
# Runs Google Calendar operations through gcalcli.
#

set -e

# Colors
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

# Locate gcalcli
GCALCLI_PATH=""
if command -v gcalcli &> /dev/null; then
    GCALCLI_PATH="gcalcli"
elif [ -f "/opt/homebrew/bin/gcalcli" ]; then
    GCALCLI_PATH="/opt/homebrew/bin/gcalcli"
elif [ -f "/usr/local/bin/gcalcli" ]; then
    GCALCLI_PATH="/usr/local/bin/gcalcli"
fi

# 1. Check that gcalcli is installed
if [ -z "$GCALCLI_PATH" ]; then
    echo -e "${RED}Error: gcalcli is not installed.${NC}" >&2
    echo "" >&2
    echo "Install it with:" >&2
    echo "  brew install gcalcli" >&2
    echo "" >&2
    echo "Then try again." >&2
    exit 1
fi

print_oauth_guide() {
    echo -e "${YELLOW}⚠️  gcalcli OAuth authentication is required.${NC}" >&2
    echo "" >&2
    echo "Setup:" >&2
    echo "" >&2
    echo "1. Open the Google Cloud Console" >&2
    echo "   https://console.cloud.google.com/" >&2
    echo "" >&2
    echo "2. Create a new project (or select an existing one)" >&2
    echo "" >&2
    echo "3. Enable the Google Calendar API" >&2
    echo "   - APIs & Services > Enable APIs and Services" >&2
    echo "   - Search 'Google Calendar API' > click Enable" >&2
    echo "" >&2
    echo "4. Create an OAuth 2.0 Client ID" >&2
    echo "   - APIs & Services > Credentials" >&2
    echo "   - Create Credentials > OAuth client ID" >&2
    echo "   - Application type: Desktop app" >&2
    echo "   - Name: gcalcli (or any name)" >&2
    echo "   - Click Create" >&2
    echo "   - Copy the Client ID and Client Secret" >&2
    echo "" >&2
    echo "5. Authenticate gcalcli:" >&2
    echo "   $GCALCLI_PATH list" >&2
    echo "" >&2
    echo "6. Enter the Client ID and Client Secret when prompted" >&2
    echo "" >&2
    echo "7. Complete Google account authentication in the browser" >&2
    echo "" >&2
    echo -e "${GREEN}Once setup is complete, try again.${NC}" >&2
}

# 2. Check authentication (probe with the list command).
# Skip the probe for `list` itself - the real command below already runs
# list, so probing would call the API twice for nothing.
if [ "${1:-}" != "list" ]; then
    PROBE_ERR=$(mktemp)
    if ! $GCALCLI_PATH list --nocolor > /dev/null 2>"$PROBE_ERR"; then
        ERR_CONTENT=$(cat "$PROBE_ERR")
        rm -f "$PROBE_ERR"
        # Only treat auth-related failures as "needs OAuth". Network errors,
        # quota errors, etc. must surface their real message instead of being
        # misreported as an authentication problem.
        if echo "$ERR_CONTENT" | grep -qiE 'credential|oauth|token|authenticat'; then
            print_oauth_guide
        else
            echo -e "${RED}gcalcli error:${NC}" >&2
            echo "$ERR_CONTENT" >&2
        fi
        exit 1
    fi
    rm -f "$PROBE_ERR"
fi

# 3. Run the command
$GCALCLI_PATH "$@"
