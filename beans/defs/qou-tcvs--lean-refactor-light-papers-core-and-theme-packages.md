---
# qou-tcvs
$schema: bean/1.0.0
title: 'Lean refactor: light papers, core and theme packages, write-ups'
status: in-progress
type: epic
priority: high
tags:
    - lean-hierarchy
    - lcc
created_at: 2026-12-28T01:32:09Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-5vkl
---

Owner, 2026-12-28 (QOU project chat, verbatim): "Keep lean hierarchy and themes=lean package with extended mathlib contrib thematic areasa. add LCC as secondary hierarchy. Support multiple. And then write the human narrative like litlfred/marthlib for each lean package for the core library", "And do lean recactor so paper content is light", "Add as epic under stabilizer milestone", "(allow multiple LCC per paper as needed)".

Plan of record: Claude Doc "Lean package hierarchy", draft 3 (https://claude.ai/artifact/6e8YXyDJkiYyCuayAC7wTB).

Scope:
1. Classify every candidate module (script, then content read): table of module, target package, reason.
2. Create MathlibContrib (Mathlib areas and namespaces) and the theme packages (QuantumAlgebra, LowDimTopology, ArithmeticGeometry, QSeries, ComplexGeometry, RandomWalks, HomologicalAlgebra, ElectricalNetworks, OperatorAlgebras, ConicOptimization, AnalyticMechanics reserved).
3. Move one theme at a time out of the papers, leaving a one-line import shim at each old path, so content blocks and importers keep compiling. Up to about 4,346 paper modules are candidates.
4. Retire shims theme by theme (old files to fsh-guts, never deleted), updating lean.ref.
5. One mathlib4-style volume per core package (woven prose, lemma-box convention, lean-narrative-flow, blind QA).
6. Speculations gets its own package; reseed the Lean cache.

LCC is the second index: lists per scheme, first entry shelves. Papers: qou folio/classifications.json, checked by scripts/check-paper-classifications.py (PR #21091). Ingest skills: folio-assistant-core PR #1028.

Thread: "Propose Lean package hierarchy and refactor" in the QOU project. Branch claude/project-thread-qyour9.

## 2026-12-28 16:10Z — MathlibContrib lives in the fork litlfred/mathlib4 (issue #21316)

Owner: "This includes the split to the little Fred mathlib fork" (12:59Z); card tap 15:52Z "Now, only port-free files". MathlibContrib is a Lake package in the `MathlibContrib/` directory of litlfred/mathlib4, required by commit from the qou paper lakefile. Batch 1 is 43 files: litlfred/mathlib4#36 and the qou branch claude/project-thread-jap8e4. Of 1,951 candidates, 790 are not touched by the 4.35 port (#20482); the other 1,161 wait for it. Each later batch is asked before its pull requests open. For lean-direct, build the package with scripts/lean-mathlib-contrib-direct.sh.

## 2026-12-28 — batch 2 in draft

Owner card tap 16:47Z "Move these 268 only". Drafts: litlfred/mathlib4#37 and qou #21334, stacked on mathlib4#36 and qou #21317. Merge order: mathlib4#36, qou #21317, mathlib4#37, qou #21334. Port-free files left: 479; ask before the next batch. 19 of those fail on Lean 4.35 and most of the rest mention qou in their text.

## 2026-12-30 13:05Z — Wave-3 Post-#21664 Live Lean Package Refactor Census (`qou @ 2cbe887b9203`, `litlfred/mathlib4 @ 931b6cb040`)

Measured read-only by stabilization slot S8 after the 5-paper MEQOU split (`#21664`) and `MathlibContrib` Batches 1–6 (`litlfred/mathlib4` `MathlibContrib/` currently holds `4,386` modules at `931b6cb040`; `qou` `lakefile.toml` pins `bee7336fc2d1`, 1 commit behind `mathlib4#50`).

### 1. Per-`[[lean_lib]]` Live Module & Shim Counts in `folio/quantum-observable-universe/lean/` (`32,197` `.lean` files)

| `[[lean_lib]]` | Total | Root | `MathlibContrib` Shims | Local Shims | Non-Shim Remaining | Non-Shim Movable | Non-Shim Stay-in-`QOU` |
|---|---:|---:|---:|---:|---:|---:|---:|
| `MathlibExt` | 2,419 | 1 | 1,006 | 101 | 1,311 | 1,282 | 29 |
| `QCalculus` | 100 | 1 | 47 | 0 | 52 | 50 | 2 |
| `TwistedFrobeniusHopf` | 35 | 1 | 17 | 0 | 17 | 17 | 0 |
| `ToricConicOpt` | 31 | 1 | 26 | 0 | 4 | 3 | 1 |
| `CompactQuantumMetrics` | 147 | 1 | 14 | 0 | 132 | 113 | 19 |
| `HeckeTemperleyLieb` | 893 | 1 | 169 | 0 | 723 | 610 | 113 |
| `BraidKnotOctonion` | 1,836 | 1 | 371 | 0 | 1,464 | 700 | 764 |
| `ElectricalNetworks` | 105 | 0 | 38 | 0 | 67 | 67 | 0 |
| `QOU` | 26,631 | 1 | 2,683 | 145 | 23,802 | 6,722 | 17,080 |
| **TOTAL** | **32,197** | **8** | **4,371** | **246** | **27,572** | **9,564** | **18,008** (+7 roots = 18,015) |

Why `18,008` non-root modules currently stay in `QOU`: `15,860` import a paper module, `2,127` carry model vocabulary, `17` held until strangler debt clears (`MathlibExt`: 16, `ToricConicOpt`: 1), `3` duplicate declaration collisions (`QOU.BraidKnot.inversionCount`, `QOU.Core.GammaGammaIsospinChannel` 6 names, `QOU.MassTheory.reweight_is_coefficient_ratio`).

### 2. Remaining Movable Pool by Target Area (`owner-rulings.md` 2026-12-29: theme folders inside `MathlibContrib`)

Across the live placement plan (`211` movable modules held back because they import a staying `QOU` module; `13` blocked by target name collisions; `9,483` live / `9,538` committed-plan ready-now):

| Target Folder in `MathlibContrib` | Total Classified | Ready Now (0 blocking deps) | Strict 0-Naming-Issue & Import-Closed (`cl_strict`) | First-1,000 Clean Batch 7 Slice |
|---|---:|---:|---:|---:|
| `MathlibContrib` (core Mathlib areas) | 3,533 | 3,457 | 2,070 | 520 |
| `LowDimTopology` | 2,603 | 2,481 | 509 | 156 |
| `QuantumAlgebra` | 1,059 | 1,059 | 374 | 60 |
| `QSeries` | 794 | 792 | 495 | 72 |
| `ArithmeticGeometry` | 729 | 707 | 488 | 57 |
| `ComplexGeometry` | 458 | 458 | 433 | 60 |
| `RandomWalks` | 208 | 206 | 85 | 31 |
| `HomologicalAlgebra` | 132 | 132 | 132 | 16 |
| `OperatorAlgebras` | 115 | 115 | 2 | 1 |
| `ElectricalNetworks` | 73 | 73 | 71 | 26 |
| `ConicOptimization` | 3 | 3 | 1 | 1 |
| **TOTAL** | **9,707** | **9,483** (`9,538` committed JSON) | **4,660** (`5,385` w/o Data catch-all) | **1,000** |

**Batch-7 Naming-Audit Gate Finding (`scripts/mathlib-contrib-naming-audit.py --check`):**
- `mathlib-contrib-naming-audit.py` currently tracks `4,386` fork modules against a shrink-only baseline (`qou-namespace: 2,695`, `model-word: 259`, `catch-all: 227`, `paper-folder: 33`, `flat-folder: 12`) and exits `1` on any `NEW` finding.
- While `mathlib-contrib-tidy-names.py --only` strips `PAPER_FOLDERS`, camelCases `file-case`, and deduplicates `doubled`, `mathlib-contrib-batch.py` does **not** filter or rewrite `namespace QOU.*` (`3,457` ready-now modules; `434` in the unfiltered first-1,000) or `MODEL_WORDS` (`204` post-tidy; `66` in unfiltered first-1,000).
- Filtering `mathlib-contrib-batch.py`'s `select()` to `0` `QOU` namespaces, `0` post-tidy `MODEL_WORDS`, `0` `Data` catch-all without `Mathlib.Data.*`, and excluding the `6` modules in open PRs `#21703` & `#21707` yields **`4,660` strictly `0-naming-issue`, import-closed modules ready immediately** (`4.6` clean 1,000-file batches, starting with Batch 7 = `1,000` modules: `QOU: 580, MathlibExt: 360, ElectricalNetworks: 25, BraidKnotOctonion: 12, QCalculus: 11, HeckeTemperleyLieb: 10, ToricConicOpt: 1, TwistedFrobeniusHopf: 1`).

### 3. Shim Retirement & `speculative-open-problems` Package Footprint

- **`MathlibContrib` shims in `qou` (`4,371` total):**
  - **`1,664`** have **`0` local `.lean` importers AND `0` `folio/**/*.ts` `lean.ref` citations** (purely unreferenced shims, ready to retire to `fsh-guts` with zero `.lean`/`.ts` edits).
  - **`133`** have `0` local `.lean` importers but are cited by `folio/**/*.ts` `lean.ref`s (`194` `MathlibContrib` shims total cited by `lean.ref`).
  - **`2,555`** are still imported by `>= 1` non-shim local `.lean` module.
- **Local intra-`qou` shims (`246` total: `101` in `MathlibExt`, `145` in `QOU`):** **`86`** have `0` local `.lean` importers and `0` `.ts` citations.
- **`folio/speculative-open-problems/` (`184` `.ts` blocks, `15` co-located `.lean` files, `0` Lake package yet):**
  - `76` `qou:...` `lean.ref` entries resolve to **`46` modules** (`+ 26` stale/unresolved `lean.ref`s actively being repaired by open PR `#21721`): `17` are already `MathlibContrib` shims, and **`29` are non-shim `QOU.*` modules (`100%` exclusive to `speculative-open-problems`, `0` shared with `meqou-*`; `12` with zero external `.lean` importers)**. Wait for `#21721` to merge before extracting `folio/speculative-open-problems/lean/`.
- **Active Open-PR Disjointness Map (`0` active `MathlibContrib` batch PRs on `litlfred/mathlib4` or `litlfred/qou`):**
  - `litlfred/mathlib4`: only `#34` (`module-pages` doc pilot).
  - `litlfred/qou` Lean-touching open PRs to stay disjoint from: `#21703` (`4` `ElectricalNetworks` ring-first restatements), `#21707` (`MathlibExt/SL2ClebschGordan` case-collision fix), `#21721` (`speculative-open-problems` `lean.ref` repairs), `#21731` (`lean-validation-sync.py` `MathlibContrib` support), `#21540` (`5` `Transcendental` splits).

## Sub-Epic Organization (2027-01-01)

Per owner approval (`2027-01-01`, 2-3 level hierarchy & domain grouping), all flat direct open children remain open with exact IDs intact under thematic sub-epics:

| Sub-Epic | Open Children | Domain |
|---|---:|---|
| `qou-tcg1` | 3 | Lean refactor: Core/Mathlib4 extraction & electrical modules |
| `qou-tcg2` | 17 | Citation-support audit findings: Samples 10..25 & QOU/Speculations audit |
| `qou-tcg3` | 15 | Citation-support audit findings: Samples 26..40 |
