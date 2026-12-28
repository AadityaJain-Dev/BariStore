@AGENTS.md

# This fork (AadityaJain-Dev/BariStore)

This repository is a fork of `barismd/BariStore`. `AGENTS.md` is upstream's file: keep it exactly as upstream has it.
Everything that belongs to this fork alone lives in the **fork-only paths** listed in `.fork/paths`, and never reaches
an upstream pull request. Where this file and `AGENTS.md` differ, this file wins for work in the fork.

## Fork rules (owner of the fork, 2026-12-28)

- **Commits are authored by the fork's owner** (the local git identity), never as `barismd`. No AI agent as
  co-author, and no "Generated with" line in commits or pull requests. `.fork/hooks/commit-msg` removes any AI
  `Co-Authored-By:` line as a backstop.
- **Branches**, with a meaningful slug:
  - `feature/<slug>`: new behaviour, meant for upstream
  - `bugfix/<slug>`: a fix, meant for upstream
  - `chore/<slug>`: fork-only tooling and agent docs, never meant for upstream
  - `pr/<work-branch>`: the clean branch an upstream pull request is opened from, made only by `.fork/export-pr.sh`
- Work branches are cut from the fork's `main`, so the fork-only files are there. Push them to the fork (`origin`).
- **Fork-only paths** (`.fork/paths`): everything the agent skills create or read (`.scratch/`, `docs/agents/`,
  `docs/adr/`, `GLOSSARY.md`, `GLOSSARY-MAP.md`), `CLAUDE.md`, `.claude/` and `.fork/`. Never put fork-only content
  inside a file upstream has: a path filter cannot strip it.
- **An upstream pull request**: run `sh .fork/export-pr.sh` on the work branch. It fetches `upstream`
  (`barismd/BariStore`), makes `pr/<work-branch>` on `upstream/main` as one commit without the fork-only paths, and
  pushes it to the fork. `.fork/hooks/pre-push` refuses a `pr/*` branch that still carries a fork-only path. The
  fork's owner opens the pull request and files the upstream issues; outside pull requests upstream target `main`.
- **PR.md**: for each pull request, write `PR.md` at the root of the branch's worktree. It is ignored
  (`.git/info/exclude`) and never committed or pushed. It holds only the title, what changed and why: short, but
  enough to understand later. Tests run and pages checked are reported to the owner in the chat, not in PR.md.
- **VERSION and What's New**: a pull request bumps `VERSION` and adds its `changes.json` entry as `AGENTS.md` says;
  PR.md asks upstream's owner to check both and change them where needed.
- **Tests** run in WSL Ubuntu: `wsl -d Ubuntu -- sh -c 'for t in tests/test_*.py; do python3 -I "$t"; done'`.

## Agent skills

### Issue tracker

Issues are tracked as local markdown files under `.scratch/<feature>/` in this repo. See `docs/agents/issue-tracker.md`.

### Triage labels

Use the canonical triage labels: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See
`docs/agents/triage-labels.md`.

### Domain docs

Single-context layout: root `GLOSSARY.md` plus `docs/adr/`. See `docs/agents/domain.md`.
