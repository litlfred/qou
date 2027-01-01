---
name: precommit-content-lint
description: "Content-type pre-commit linting gateway (Process_PrecommitContentLint): route staged commit paths by content type (folio/**/*.ts manifests, folio/**/*.md prose, computations/** probes/witnesses, *.lean & baselines, beans/defs/*.md, deletions) to their specific fast warn-only pre-commit tools, backed by diff-scoped preflight and post-merge shrink-only lint ratchets."
roles: [collaborator]
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/findings.schema.json
---

# Content-Type Pre-Commit Linting (`Process_PrecommitContentLint`)

## 🟥 Architectural Rule (owner directive, 2026-12-30 12:27–12:28Z)

Verbatim: *"can we add a linter (if not there) for authors on commit to catch
these bugs?"*, followed by: *"(depends on type of content... so general process,
with specific tools) (add to KG)"*. Recorded in
[`docs/coordination/owner-rulings.md`](../../docs/coordination/owner-rulings.md),
2026-12-30.

Pre-commit checks in `qou` are **one general content-type routing process** in
the Knowledge Graph ([`processes/tools/precommit-content-lint.bpmn`](../../processes/tools/precommit-content-lint.bpmn),
`Process_PrecommitContentLint`), executed by the single `PreToolUse` dispatcher
[`scripts/pretooluse-bash-dispatch.sh`](../../scripts/pretooluse-bash-dispatch.sh).
When an authoring agent runs `git commit`, the gateway inspects the staged /
touched paths and dispatches **only** the fast (`< 1s`, or diff-scoped) specific
linter(s) for the content types present in that commit, returning one combined
non-blocking warning payload.

## Content-Type Routing Table

| Content type (path pattern) | BPMN activity | Pre-commit hook / tool (`scripts/`) | What it catches on commit | Downstream gate / ratchet |
|---|---|---|---|---|
| **Block manifests** (`folio/**/*.ts`, excluding `pipeline/`, `schema/`, `lean/`) | `Task_TsManifests` | `precommit-ts-escape-warn.sh` → `check-ts-string-escapes.py --staged` (Tool `ts-string-escapes-check`) | Invalid JSON string escapes (`\mathrm`, `\alpha`, `\{`) that crash `site-publish.yml` `lean-kg-ingest.ts:307` (`#21695`) or strip backslashes, plus silent JS control-character LaTeX collisions (`\tau`→TAB, `\nu`→LF, `\frac`→FF, `\rho`→CR, `\beta`→BS, `\varphi`→VT) | `scripts/paper-preflight.sh` (`--base` blocks new / `title:` escapes); `scripts/lint-gates.sh` (`ts-string-escapes:title` = `0`, `ts-string-escapes` shrink-only) |
| **Narrative prose** (`folio/meqou-*/**/*.md`, plus legacy `folio/quantum-observable-universe/**/*.md`) | `Task_MdProse` | `.githooks/pre-commit` (`precommit-voice-ratchet-warn.sh --git-hook`) + `pretooluse-bash-dispatch.sh` (`precommit-voice-ratchet-warn.sh`) → `folio/pipeline/voice-leak-ratchet.ts --dirs ... --files ...` | New `L1–L5` voice-leak counts above locked baseline across all 5 `meqou-*` volumes: Lean prose (`L1`), backticked identifiers (`L2`), first/second person (`L3`), premature `q` / forward links (`L4`), and internal project/audit/meta-drafting jargon (`L5`, including `L5:audit-meta`: `audit`, `unwanted terms`, `ledger`, `transparent accounting`, `honest obstruction/gap`, `Wave/Mission/Pillar/Target/Arm/Cluster`, `PR #`, `bean qou-`, `fake retirement`, `quarantine`, `ratchet`, `strangler`, `scorecard`, `worktree`) | `folio/pipeline/voice-leak-diff.ts` (5-volume merge-steward warning, `L1/L2/L3/L5`); [`one-voice-audit`](one-voice-audit.md) |
| **Computations & witnesses** (`computations/**/*.py`, `*.witness.json`) | `Task_Compute` | `precommit-precision-warn.sh`, `precommit-tolerance-floor-warn.sh`, `precommit-tolerance-tautology-warn.sh`, `precommit-bootstrap-order-warn.sh` | `float64` literals / `mp.mpf(float)`, import-time `mp.dps`, tolerance floors sized to residuals, tautological witness assertions, bootstrap ordering inversions | `scripts/compute-qa.py` (`processes/tools/compute-qa.bpmn`); [`compute-audit`](compute-audit.md) |
| **Lean 4 & ratchet baselines** (`*.lean`, `docs/audits/*baseline*.json`) | `Task_LeanRatchets` | `strangler-ratchet-diff.py --base HEAD --warn --quiet`, `precommit-ledger-shrink-warn.sh` | New transcendental-boundary, base-ring, `MathlibExt`-namespace, divided-power, matrix-use, or local-classical crossings, or unintended ledger shrinks | `scripts/strangler-ratchet-diff.py` (merge-queue block on new crossings); [`strangler-guard`](strangler-guard.md) |
| **Work items** (`beans/defs/*.md`) | `Task_Beans` | `precommit-bean-id-warn.sh` (plus `prebranch-bean-loss-warn.sh` on `checkout -b/-B`) | Malformed bean IDs, missing frontmatter schema fields, or unpushed local bean edits before branch switches | `scripts/check-beans.sh`, `check-bean-parents.ts` |
| **Deletions / retirements** (any `D` status path) | `Task_Deletions` | `fsh-guts-deletion-guard.py --hook` | Deleting tracked KG content without a byte-identical copy on `cat/cat-harness/fsh-guts` or recorded owner consent | `scripts/fsh-guts-deletion-guard.py --base origin/main`; [`fsh-guts-recycle-bin`](fsh-guts-recycle-bin.md) |

## Three-Layer Enforcement Contract

Every content-type check in `Process_PrecommitContentLint` participates in three
coordinated layers without slowing merges (`owner-rulings.md`, 2026-11-27):

1. **Author commit time (dual warn-only execution, `< 1s`):**
   - **Standard git pre-commit hook (`.githooks/pre-commit`, auto-enabled by
     `scripts/session-start.d/15-enable-githooks.sh` via `git config core.hooksPath .githooks`,
     or manually via `bun run hooks:install`):** runs
     `scripts/precommit-voice-ratchet-warn.sh --git-hook` on every `git commit`
     from Antigravity, local terminals, or any other authoring client.
   - **Claude Code `PreToolUse` dispatcher (`scripts/pretooluse-bash-dispatch.sh`):**
     resolves paths from its own location (`$here`, immune to working-directory
     changes), runs matching checks in parallel, always exits `0`, and surfaces
     findings immediately in `systemMessage` / `additionalContext` so the author
     fixes the defect before pushing.
2. **Diff-scoped preflight / merge check (blocks only NEW breakage):**
   Checks that protect site/PDF publication or drain-only boundaries run in
   diff-scoped mode against the PR merge-base (`scripts/paper-preflight.sh --base`
   for `check-ts-string-escapes.py --base`, `scripts/strangler-ratchet-diff.py`
   for Lean/ratchet crossings, `scripts/kg-update-check.sh --check` for `.jsonld`
   nodes).
3. **Whole-repo shrink-only ratchet (`scripts/lint-gates.sh` & `folio/pipeline/voice-leak-ratchet.ts`):**
   Whole-tree counts live in [`scripts/lint-baseline.json`](../../scripts/lint-baseline.json)
   and [`folio/pipeline/voice-leak-baseline.json`](../../folio/pipeline/voice-leak-baseline.json)
   and may only decrease (`scripts/lint-gates.sh --write-baseline` /
   `bun run folio/pipeline/voice-leak-ratchet.ts --shrink`), draining pre-existing
   backlog monotonically to `0`.

## Running Content-Type Checks Manually

```bash
# Block manifests (folio/**/*.ts):
python3 scripts/check-ts-string-escapes.py --selftest
python3 scripts/check-ts-string-escapes.py --staged
python3 scripts/check-ts-string-escapes.py --base origin/main
python3 scripts/check-ts-string-escapes.py --all

# Narrative prose across all 5 meqou-* volumes (L1-L5 including L5:audit-meta):
bun run folio/pipeline/voice-leak-audit.ts --quiet
bun run folio/pipeline/voice-leak-ratchet.ts
bun run folio/pipeline/voice-leak-diff.ts --base origin/main
bash scripts/precommit-voice-ratchet-warn.sh --git-hook

# Activate tracked .githooks/pre-commit locally:
bun run hooks:install

# Post-merge shrink-only ratchet slice:
bash scripts/lint-gates.sh --only ts-string-escapes
```

## Adding a New Content-Type Check

1. Write a fast (`< 1s` on touched files) standalone checker in `scripts/` with
   a `--selftest` mode (planted positives + clean negatives), a `--staged` /
   `--base <REF>` diff mode, and a `--count` mode.
2. Wrap it in an executable (`chmod 0755`) `scripts/precommit-<kind>-warn.sh`
   that exits `0` unconditionally and carries a `# bpmn-node: Task_<Kind>`
   reference to `processes/tools/precommit-content-lint.bpmn`.
3. Add the content-type branch to:
   - `processes/tools/precommit-content-lint.bpmn` (`Process_PrecommitContentLint`),
   - `scripts/pretooluse-bash-dispatch.sh`,
   - `tool-defs/index.ts` (read-only Tool node), and
   - `scripts/lint-gates.sh` + `scripts/lint-baseline.json` (via `--write-baseline`).
