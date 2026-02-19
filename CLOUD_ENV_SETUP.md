# Cloud Environment Setup for Existing Codex Chat

Use this repo as a lightweight workspace to run task updates tied to your existing cloud chat for the hemp lead generation bot.

## 1) Bootstrap the workspace

```bash
./scripts/bootstrap_codex_cloud.sh
```

This script:
- verifies basic tooling (`git`, `node`, `npm`),
- creates a local `.env` template for cloud-chat metadata,
- installs dependencies if a `package.json` exists.

## 2) Fill in cloud identifiers

Open `.env` and set:
- `CODEX_CLOUD_CHAT_ID`: the existing chat you want to continue,
- `CODEX_CLOUD_WORKSPACE_ID`: workspace/project identifier from cloud,
- `CODEX_PROJECT_NAME`: defaults to `hemp-lead-gen-bot`,
- `CODEX_AGENT_BRANCH`: defaults to `work`.

## 3) Load variables before running tasks

```bash
set -a
source .env
set +a
```

## 4) Recommended execution flow

1. Pull latest updates for this branch.
2. Run your Codex task command in cloud mode using the loaded env variables.
3. Validate changed files locally before committing.
4. Keep each task in a focused commit and PR.

## Notes

- `.env` should stay local and should not be committed.
- If this workspace later includes the full hemp lead gen bot code, rerun the bootstrap script to install any new dependencies.
