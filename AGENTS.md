# AGENTS.md — mytool

Instructions for coding agents (Claude Code, Codex, Cursor, …) and humans. Keep this file to
what an agent can't work out from the code: procedures go in `.agents/skills/`, facts in
`docs/`, and enforcement in `.agent/` (hooks + policy).

## Core principle: keep the CLI thin
`cli.py` parses arguments and prints; `core.py` does the work and is pure and testable.
New behavior goes in `core.py` with a unit test, then a thin Click command in `cli.py`.

## Working rules
1. Read `docs/codemap.md` (and `docs/specs/` for the area) before changing anything.
2. Work on a branch (`<user>/<desc>`, `fix/<desc>`; no agent names); never commit to or push `main`.
3. For multi-step work, state a numbered plan with verify steps; for non-trivial features write
   `docs/specs/YYYY-MM-DD-<topic>.md` first (the `ship-change` skill walks through this).
4. Surgical edits only; no speculative abstractions; match existing style.
5. Secrets live in `.env` (never read or printed by agents). Document new vars in `.env.example`.
6. Bump `__version__` and `pyproject.toml` `version` together (see the `release` skill).

## Definition of done
`bash .agent/done.sh` passes (ruff + pytest + agent-kit self-test), there is a test that would
fail if the change regressed, and README/codemap are updated when a command or module changes.
The Stop hook runs this automatically; paste its output in the PR.

## Guard rails (enforced, not optional)
- `.agent/hooks/pre_tool_guard.py` blocks force-push, push to `main`, `--no-verify`, piping curl
  to a shell, and reading/writing `.env`. It asks a human before merging, pushing tags, publishing,
  discarding uncommitted work (`git reset --hard`, `git clean`, `git checkout .`), recursive
  deletes, and edits to the agent config (`.agent/`, `.agents/`, `.claude/`, `.codex/`, `.github/`).
- Commits, feature-branch pushes, PRs and comments need no approval.
- These apply in Claude Code's auto mode too. Codex prompts for the same commands via
  `.codex/rules/policy.rules`.
- MCP servers: only those the user approves; project `.mcp.json` servers are not auto-enabled.

## Commits and PRs
Subject `<area>: <imperative summary>`. One logical change per PR. Use the PR template,
including which agent/model wrote the change and the pasted `done.sh` output.
