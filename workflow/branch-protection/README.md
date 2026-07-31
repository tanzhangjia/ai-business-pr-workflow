# 一键启用保护分支 / Enable Protected Branches

用 GitHub REST API 批量设置，保护 `main` 分支：禁止直接推送、要求 Pull Request、要求至少 N 个评审通过、要求状态检查通过。

Enable branch protection on `main` via the GitHub REST API: no direct pushes, require PRs, require N approvals, require status checks.

## 用法 / Usage

```bash
# 设置环境变量 / Set env:
export GITHUB_TOKEN="ghp_xxx"          # 需要 repo 权限 / needs repo scope
export GITHUB_REPO="owner/repo"

# 运行 / Run:
bash enable_protection.sh
```

默认配置 / Defaults (editable at top of script):

- `REQUIRED_REVIEWS=1` — 至少 1 个评审通过 / at least 1 approval
- `REQUIRE_STATUS_CHECKS=true` — 要求状态检查 / require status checks
- `CHECK_CONTEXTS=("ci")` — 必过的 CI job 名称 / required CI context name

## GitHub 原生配置对照 / Native GitHub equivalent

如果你不想用脚本，直接在仓库 **Settings → Branches → Add rule** 里手动配置，效果一样：
If you prefer manual config, the native UI (Settings → Branches) achieves the same.

- `Require a pull request before merging` — 禁止直接推 main
- `Require approvals` — 强制评审
- `Require status checks to pass` — 强制 CI 通过
- `Dismiss stale pull request approvals when new commits are pushed` — 推新 commit 后旧评审失效（防止开发补 commit 后业务方老批准仍有效）
- `Require review from Code Owners` — 强制走 CODEOWNERS 责任声明
- `Restrict who can push to matching branches` — 限制推送权限
