#!/usr/bin/env bash
# ============================================================
# Enable protected branch on GitHub — 一键启用保护分支
# Requires: GITHUB_TOKEN, GITHUB_REPO
# ============================================================
set -euo pipefail

: "${GITHUB_TOKEN:?Set GITHUB_TOKEN}"
: "${GITHUB_REPO:?Set GITHUB_REPO}"

# ---- Config / 配置 ----
BRANCH="${BRANCH:-main}"
REQUIRED_REVIEWS="${REQUIRED_REVIEWS:-1}"
REQUIRE_STATUS_CHECKS="${REQUIRE_STATUS_CHECKS:-true}"
CHECK_CONTEXTS="${CHECK_CONTEXTS:-ci}"          # comma-separated; e.g. "ci,lint"
REQUIRE_CODE_OWNER_REVIEW="${REQUIRE_CODE_OWNER_REVIEW:-true}"

# Build status check contexts array (comma -> array)
CONTEXTS_JSON="[]"
if [ "$REQUIRE_STATUS_CHECKS" = "true" ]; then
  CONTEXTS_JSON="["
  IFS=',' read -ra arr <<< "$CHECK_CONTEXTS"
  for c in "${arr[@]}"; do
    CONTEXTS_JSON="$CONTEXTS_JSON\"$c\","
  done
  CONTEXTS_JSON="${CONTEXTS_JSON%,}]"
fi

PAYLOAD=$(cat <<JSON
{
  "required_status_checks": {
    "strict": true,
    "contexts": $CONTEXTS_JSON
  },
  "enforce_admins": true,
  "required_pull_request_reviews": {
    "required_approving_review_count": $REQUIRED_REVIEWS,
    "dismiss_stale_reviews": true,
    "require_code_owner_reviews": $REQUIRE_CODE_OWNER_REVIEW
  },
  "restrictions": null
}
JSON
)

echo "==> Applying protection to $GITHUB_REPO @ $BRANCH"
curl -sS -X PUT \
  -H "Authorization: token $GITHUB_TOKEN" \
  -H "Accept: application/vnd.github+json" \
  "https://api.github.com/repos/$GITHUB_REPO/branches/$BRANCH/protection" \
  -d "$PAYLOAD"

echo ""
echo "==> Done. main is now protected: PR + $REQUIRED_REVIEWS approval(s) required."
