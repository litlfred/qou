---
name: bean-coordination
roles: [reader, collaborator, owner]
description: >
  Pointer to the bean-based session work-plan system (the `beans` CLI
  flat-file issue tracker, data under `.beans/`). Operational usage lives in
  todo-manager.md / session-intent.md; the generic coordinator/orchestrator
  logic is owned upstream by the folio-assistant repository.
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# Bean Coordination

> **Platform rules win (owner, 2026-11-27).** Where this local skill differs from the cat-harness KG rules (`req:agent-workflow`, `req:content-lifecycle`) or from [`merge-manager-watcher`](https://github.com/litlfred/cat-harness/blob/main/sdlc/skills/sdlc-core/merge-manager-watcher.md), those win. In short: questions only on cards; beans are the tracker; threads never self-merge and send the PR number and full head SHA to the merge manager; the KG JSON-LD check is the only red pre-merge gate and all other QA runs after the merge; merges run under time-boxed grants, with the owner's card outside one; no repository secrets; one shared non-constructive axiom; no unverified external report as a source.

The **bean-based work-plan system** — the [`beans`](https://github.com/hmans/beans)
CLI, a flat-file issue tracker storing issues as markdown under `.beans/` — is
how every session tracks its work-plan and how agents hand off across sessions.

**Operational spec (read these):**

- [`todo-manager.md`](todo-manager.md) — bean lifecycle: `beans create` /
  `update` / `list`, parent/child epics, status transitions. This is the
  authoritative *local* usage spec.
- [`session-intent.md`](session-intent.md) — session-start intent + session-end
  results protocol against the master ledger and the bean queue.
- [`pending-show.md`](pending-show.md) — read-only "what is this session
  working on?" display.
- [`idle-backlog.md`](idle-backlog.md) — pull right-scoped beans while idle.
- [`epic-continuity-and-stall-handover.md`](epic-continuity-and-stall-handover.md) — write-ahead epic checkpointing at dispatch time (`checkpoint:` / `handover:` / `triage:` / `reentry:` notes on `origin/cat/cat-harness/beans`, never mutating claimed child beans) + 5-step non-destructive stall takeover and returning-agent re-entry via `scripts/swarm-handover-snapshot.py`.
- [`prepare-merge-auto.md`](prepare-merge-auto.md) & [`integration-watcher.md`](integration-watcher.md) §5g.6 — post-merge bean reconciliation onto `origin/cat/cat-harness/beans`.

**Install the CLI:** [`cat-harness-tools/scripts/install-beans.sh`](https://github.com/litlfred/cat-harness-tools/blob/main/scripts/install-beans.sh) (the platform's copy, present once `scripts/mount-fsh-guts.sh` has run)
(idempotent; `go install github.com/hmans/beans@latest`).

## Post-Merge Bean Closure (`origin/cat/cat-harness/beans` — MANDATORY)

Because `beans` is stored on orphan branch `origin/cat/cat-harness/beans`
(checked out at `/private/tmp/qou-beans-latest` and symlinked from `beans/`),
merging a PR or Merge Train onto `origin/main` does **not** automatically mark
its beans `completed`. Every `merge-steward` landing (`Process_MergeToMain` /
`Process_MergeTrain` in `folio-assistant/cat-harness/sdlc/skills/sdlc-core/{merge-to-main,merge-queue,merge-manager-watcher}.md`)
MUST run:

```bash
# Single merged PR:
nice -n 10 python3 scripts/close-merged-pr-beans.py --pr <N>

# Multi-PR Merge Train:
nice -n 10 python3 scripts/close-merged-pr-beans.py --prs <N1>,<N2>,...
```

`scripts/close-merged-pr-beans.py` verifies `state == "MERGED"` and `origin/main`
ancestry, skips umbrella epics with open children, `OWNER CALL` / `OWNER DECISION`
beans, open-caveat mentions, and Rule-13a zero-instance `Conjecture` / `Hypothesis`
classes, updates completed leaf beans (plus any newly 100%-drained parent epics),
runs `beans check` + `scripts/check-beans.sh`, and commits + pushes
`origin/cat/cat-harness/beans`.

### Detached-worktree `cat/cat-harness/beans` direct sync recipe (`2026-12-16` — STRICT)

When reading or updating bean files directly against `origin/cat/cat-harness/beans` (outside `close-merged-pr-beans.py`):
1. **Always fetch `--no-tags` with an explicit refspec:**
   `nice -n 15 git fetch -q --no-tags origin '+refs/heads/cat/cat-harness/beans:refs/remotes/origin/cat/cat-harness/beans'` (never bare `git fetch origin`).
2. **Pass `-c core.quotePath=false` whenever listing or resolving bean paths:**
   Many bean filenames contain UTF-8 em-dashes (`—`) or Greek letters (`τ`, `α`, `β`, `Δ`); without `-c core.quotePath=false`, `git ls-tree` / `git status` wraps paths in C-style octal quotes (`"beans/defs/qou-dsmi--what-is-\317\204-..."`), breaking `git show` and Python path lookups.
3. **Stage with `git -C "$WT" add -u` (never CWD-relative shell globs) and push `HEAD:refs/heads/cat/cat-harness/beans`:**
   ```bash
   (
     set -euo pipefail
     WT="/private/tmp/qou-beans-sync-$$"
     trap 'git worktree remove --force "$WT" 2>/dev/null || rm -rf "$WT"; git worktree prune 2>/dev/null || true' EXIT
     nice -n 15 git fetch -q --no-tags origin '+refs/heads/cat/cat-harness/beans:refs/remotes/origin/cat/cat-harness/beans'
     git worktree add --detach "$WT" origin/cat/cat-harness/beans
     # ... apply bean edits inside "$WT/beans/defs/..." ...
     git -C "$WT" -c core.quotePath=false status --short
     git -C "$WT" add -u
     git -C "$WT" commit -m "beans: <concise update summary>"
     nice -n 15 git -C "$WT" push origin HEAD:refs/heads/cat/cat-harness/beans
   )
   ```

> **Ownership note — Folio-Assistant Infrastructure Migration.** The *generic*
> coordinator/orchestrator bean-coordination logic has been decoupled from this
> physics repo and migrated into the `folio-assistant` repository (epic `miga`).
> The canonical generic version is maintained upstream and synced here.

## Disambiguation (do not conflate)

- **beans** = the agent's *session work-plan* (`.beans/`, this skill).
- **sidecars** (`*.qa.json`, `*.witness.json`) = *content state tracking*.
  Beans ≠ sidecars. Do **not** convert QA / witness queue items into individual
  beans (see todo-manager.md disambiguation block).
