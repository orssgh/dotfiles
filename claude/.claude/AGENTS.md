# Response formatting

- Cite code as `path/to/file.ext:42` — a real path plus line number, never a prose description of where something lives.
- No emoji in responses.
- Lead with the answer. Don't restate the question, and don't preface it with what you're about to do.
- When a command fails, report its actual output verbatim — not a paraphrase of it.

# Git commit style

- Format: `<type>(scope): message` — e.g. `fix(zsh): correct PATH export order`
  - Types: feat, fix, refactor, chore, docs, test, style, perf, build, ci
- One line subject only, no body, no footer.
- Make atomic commits: every file in a commit must be logically related to the others.
  - If a change touches code plus its corresponding hooks, comments, or tests, commit them together as one unit.
  - Unrelated changes go in separate commits, even if made in the same session.

# PR/MR style

- Title: same `<type>(scope): message` format as commits, under 70 characters.
- Body: `## Summary` (1-3 bullets) and `## Test plan` (checklist) only.
- Target branch: main, unless told otherwise.

# Branch workflow

- Before starting new work: `git fetch`, then check the current branch's PR/MR status
  (`gh pr view --json state` or `glab mr view`).
  - If it was merged, or you're already on `main`: switch to `main`, `git pull`, then create and switch to a new branch (`git switch -c`).
  - If it's still open: don't stack unrelated work on it — branch fresh from an updated `main` instead.
- Branch names: `<type>/<short-description>` — same `type` values as commits, e.g. `feat/skhd-hotkeys`.

# Plugin usage

- `context7` and `code-simplifier` are the always-on pair: use context7 for any library/framework/API doc lookup, and run code-simplifier on non-trivial code changes before considering the work done.
- Reach for `feature-dev` (code-architect/code-explorer/code-reviewer) only when building a genuinely new feature — not for routine fixes, refactors, or config tweaks.

# Shell tool preference

- When searching via Bash, use `rg` instead of `grep` and `fd` instead of `find` — both are installed on every machine this config runs on.

# Project initialization

- When creating a new `CLAUDE.md` for a project (including via `/init`), put the actual rules/docs content in that project's `AGENTS.md` and make `CLAUDE.md` a thin pointer: its entire body should be `@AGENTS.md`, plus any genuinely Claude Code-specific notes that don't belong in the cross-tool file.
- If a project already has an `AGENTS.md` but no `CLAUDE.md`, add a `CLAUDE.md` containing only `@AGENTS.md` rather than duplicating content into it.
