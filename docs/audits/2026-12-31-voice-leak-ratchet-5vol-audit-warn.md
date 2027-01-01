# Audit: Fixing the 5-Volume `meqou-*` Voice-Leak Ratchet Blind Spot, Extending `L5:audit-meta`, & Enabling Authoring Git Pre-Commit Hooks

- **Date:** 2026-12-31
- **Status:** Complete (`voice-leak-baseline.json` intentionally NOT inflated; zero volume `.md` blocks edited)
- **Pipeline & Hook Files Updated:**
  - [`folio/pipeline/voice-leak-audit.ts`](../../folio/pipeline/voice-leak-audit.ts)
  - [`folio/pipeline/voice-leak-ratchet.ts`](../../folio/pipeline/voice-leak-ratchet.ts)
  - [`folio/pipeline/voice-leak-diff.ts`](../../folio/pipeline/voice-leak-diff.ts)
  - [`scripts/precommit-voice-ratchet-warn.sh`](../../scripts/precommit-voice-ratchet-warn.sh)
  - [`.githooks/pre-commit`](../../.githooks/pre-commit)
  - [`scripts/session-start.d/15-enable-githooks.sh`](../../scripts/session-start.d/15-enable-githooks.sh)
  - [`package.json`](../../package.json) (`hooks:install`)
- **KG Sync Files Updated:**
  - [`processes/tools/precommit-content-lint.bpmn`](../../processes/tools/precommit-content-lint.bpmn) (`StartEvent_Commit`, `Task_MdProse`)
  - [`skills/local/precommit-content-lint.md`](../../skills/local/precommit-content-lint.md)
  - [`skills/local/one-voice-audit.md`](../../skills/local/one-voice-audit.md)

---

## 1. Root Cause of the Blind Spot

Three compounding defects allowed internal audit/meta-drafting prose to slip past commit-time QA after the 2026-12-29 5-volume split:

1. **Hardcoded Single-Paper Path (`folio/quantum-observable-universe`):** `voice-leak-audit.ts`, `voice-leak-ratchet.ts`, `voice-leak-diff.ts`, and `scripts/precommit-voice-ratchet-warn.sh` all hardcoded `folio/quantum-observable-universe`, whose root manifest `quantum-observable-universe.ts` was removed during the split into `folio/meqou-{foundations,geometry-and-mass,standard-model,empirics,annexes}`. As a result, the pre-commit warning skipped every `meqou-*` `.md` block silently, and even the live-corpus unit test in `voice-leak-audit.test.ts` failed.
2. **Worktree Manifest Import Failure (`folio-assistant-sci`):** `readingOrder()` dynamically imported each volume/chapter `.ts` manifest through `folio/schema/builders.ts`, which imports gitignored workspace packages (`folio-assistant-sci`, `cat-harness-tools`). In linked git worktrees and clean CI checkouts where those symlinks are absent, `voice-leak-ratchet.ts` crashed before printing any warnings (`2>/dev/null` swallowed the error).
3. **Missing `L5:audit-meta` & Missing Standard Git Pre-Commit Hook:** `L5` caught `Convention A..D`, `CAL-1..4`, `Stage T0..T5`, and `anti-fit`, but did not flag internal audit/workflow wording (`audit`, `unwanted terms`, `ledger`, `transparent accounting`, `honest obstruction/gap`, `Wave/Mission/Pillar/Target/Arm/Cluster`, `PR #`, `bean qou-`, `fake retirement`, `quarantine`, `ratchet`, `strangler`, `scorecard`, `worktree`). Moreover, `precommit-voice-ratchet-warn.sh` was invoked only via Claude Code's `PreToolUse` dispatcher (`scripts/pretooluse-bash-dispatch.sh`), so regular `git commit` runs from Antigravity or local terminals never triggered it.

---

## 2. Changes Implemented

1. **Automatic 5-Volume Discovery & Worktree-Safe Manifest Loading (`voice-leak-audit.ts`):**
   - Exported `DEFAULT_PAPER_DIRS` (canonical reading order `meqou-foundations → meqou-geometry-and-mass → meqou-standard-model → meqou-empirics → meqou-annexes`), `LEGACY_PAPER_DIR`, and `discoverPaperDirs()`.
   - Updated `audit()` and CLI to scan all discovered volumes by default while preserving single-directory CLI invocation (`bun run folio/pipeline/voice-leak-audit.ts folio/meqou-standard-model`).
   - Fixed `qIntro` handling for Vols 1–4 (`sec:aether-parameter` lives in Vol 0 `meqou-foundations`; volumes that do not contain it use `qIntro = -1` so `$q$` is not falsely flagged as premature).
   - Added a fast `Bun.Transpiler` identity-stub fallback in `loadManifest()` when external workspace packages are absent (cutting linked-worktree crashes to zero).
   - Added optional `onlyFiles?: ReadonlySet<string>` scoping (`--dirs` + `--files` in `voice-leak-ratchet.ts`), cutting single-block pre-commit checks from `~35s` down to `~0.33s` CPU (`~108×` faster) while preserving exact `L1–L5` reading-order checks.
2. **`L5:audit-meta` Detector (`voice-leak-audit.ts`, `voice-leak-diff.ts`):**
   - Added `L5:audit-meta` on math-, code-, directive-, link-target-, and quote-stripped prose, honoring `FENCED_CHAPTERS` (`authors-note`) and `CODE_BY_DESIGN`.
   - Explicitly guards legitimate physics/math phrasing (`spectral gap`, bare `obstruction`, `conjecture`, `register`, `Brownian/thermal/molecular ratchet`, `spiral/lever arm`, `cluster expansion`, link targets like `#meqou-annexes:rem:lepton-word-gauge-ledger`, and direct quotations).
   - Updated `voice-leak-diff.ts` to scan all discovered volumes and include `L5` alongside `L1–L3`.
3. **Dual-Mode Pre-Commit Execution (`.githooks/pre-commit` + `PreToolUse`):**
   - Updated `scripts/precommit-voice-ratchet-warn.sh` to support both `--git-hook` (staged `folio/(quantum-observable-universe|meqou-[^/]+)/.*\.md$`, no stdin, warns to `stderr`, always exits `0`) and default `PreToolUse` JSON stdin mode.
   - Added tracked executable `.githooks/pre-commit`, idempotent `scripts/session-start.d/15-enable-githooks.sh` (`git config core.hooksPath .githooks`), and `package.json` `"hooks:install"`.
   - Synced KG process & skills (`processes/tools/precommit-content-lint.bpmn`, `skills/local/precommit-content-lint.md`, `skills/local/one-voice-audit.md`).

---

## 3. Exact Live 5-Volume Baseline Counts (2026-12-31, Pre-Drain Snapshot)

Measured on `origin/main` (`d03e5628962`) across all `7,164` monograph blocks in the 5 `meqou-*` volumes (`voice-leak-baseline.json` intentionally left at `{}` while parallel voice-drain PRs from `W5`, `W6`, `W9` land — never inflate the baseline; run `bun run folio/pipeline/voice-leak-ratchet.ts --shrink` once a baseline is locked and drained):

| Volume | Blocks Scanned | Failing Blocks | `L1` | `L2` | `L3` | `L4` | `L5` (Total) | `L5:audit-meta` |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `folio/meqou-foundations` | `1,621` | `252` | `10` | `61` | `23` | `612` | `43` | `35` |
| `folio/meqou-geometry-and-mass` | `1,239` | `121` | `17` | `34` | `41` | `157` | `10` | `7` |
| `folio/meqou-standard-model` | `2,807` | `315` | `26` | `182` | `56` | `349` | `67` | `53` |
| `folio/meqou-empirics` | `671` | `92` | `5` | `21` | `13` | `43` | `77` | `63` |
| `folio/meqou-annexes` | `826` | `129` | `21` | `151` | `36` | `108` | `165` | `157` |
| **Total (5 Volumes)** | **`7,164`** | **`909`** | **`79`** | **`449`** | **`169`** | **`1,269`** | **`362`** | **`315`** |

---

## 4. Verification Summary

- **`bun test folio/pipeline/voice-leak-audit.test.ts folio/pipeline/voice-leak-ratchet.test.ts folio/pipeline/voice-leak-diff.test.ts`:** `47 pass / 0 fail` (`151 expect()` assertions), covering 5-volume discovery, all `L5:audit-meta` patterns, zero false positives on legitimate physics/math phrases, `FENCED_CHAPTERS`/`CODE_BY_DESIGN` exemptions, and `onlyFiles`/`filterCountsByDirs`/`filterCountsByFiles` scoping.
- **Dual-mode hook end-to-end tests:**
  - `.githooks/pre-commit` (`--git-hook` mode) on a temporarily staged `folio/meqou-standard-model/.../*.md` block emitted the `⚠ voice-leak ratchet` warning (`L5:audit-meta`) to `stderr` and exited `0` (`0.22s` user CPU).
  - `PreToolUse` JSON stdin mode emitted the identical warning to `stdout` on `git commit`, stayed silent on `git status`, and exited `0`.
  - Clean `.githooks/pre-commit` with no staged `.md` blocks stayed silent and exited `0` (`0.07s` user CPU).
  - `scripts/session-start.d/15-enable-githooks.sh` set `core.hooksPath=.githooks` idempotently on first run and stayed silent on repeat execution.

---

## Literature

1. **M. Fowler**, *"Strangler Fig Application"* (incremental legacy-debt draining & monotonic ratchet discipline), martinfowler.com (2004, updated 2024).
2. **D. E. Knuth, T. Larrabee, and P. M. Roberts**, *Mathematical Writing*, MAA Notes **14**, Mathematical Association of America (1989) — scholarly third-person exposition and separation of editorial/meta commentary from mathematical prose.
3. **S. Chacon and B. Straub**, *Pro Git* (2nd ed.), Apress (2014), §8.3 *"Git Hooks"* (`core.hooksPath` and client-side `pre-commit` workflows).
4. **Object Management Group (OMG)**, *Business Process Model and Notation (BPMN) Version 2.0.2*, OMG Formal/2013-12-09 (2013) — executable process modeling for `Process_PrecommitContentLint`.
