# Full 18-Library Lean 4 (`v4.35.0`) Audit, Manifest Repair, and Import/Axiom Census

**Date:** 2026-12-31  
**Toolchain:** `leanprover/lean4:v4.35.0` (Mathlib rev `56a005855ea17e0b0958f73ec801ae140b0a1679`)  
**Base Commit:** `b693a4fb6dc3` (`origin/main`)  
**Branch:** `antigravity/w10-lean-18lib-audit-fixes`

## 1. Executive Summary

A full repository-wide Lean 4 (`v4.35.0`) audit was executed across all **18 Lake libraries** (`33,676` files reported by `scripts/lean-build-coverage.py`; `33,586` git-tracked `.lean` files under `folio/` and `docs/audits/`) together with recursive Lake manifest validation across all 5 packages (`root`, `qou`, `ugb`, `leitner2005`, `fothleitner2003`).

### Key Findings & Fixes Shipped in This PR

1. **Critical CI Manifest Fixes (`lake-cache-refresh.yml`, Run `52926734978`):**
   - `folio/quantum-observable-universe/lean/lake-manifest.json` was missing `«schoenflies-lean»` (`rev = 3e53b378cf289b84a120e9323b82af96e5d647f1`), causing `qou cache` to abort at `t = 30s` with `error: dependency '«schoenflies-lean»' not in manifest`, and was also missing `CombinatorialGames`.
   - `folio/quantum-observable-universe/lean/lakefile.toml` had two defects:
     1. Stale `QOUBlocks` shadow module count comment (`# 997 modules.` vs. `1007` actual modules, synced via `python3 scripts/gen-lean-blocks-shadow.py --write`).
     2. Missing `[[require]] name = "CombinatorialGames"` (`rev = dc11058704f15d954193ec8d778d0bc67b6c839d`), even though `MathlibExt.SurrealNumbers.{Cut,Field}` (part of `qou`'s `defaultTargets`) directly imports `CombinatorialGames.Surreal.*`.
   - `folio/leitner2005-formal-groups/lean/lake-manifest.json` was missing all three inherited `qou` git dependencies (`mathlibContrib`, `CombinatorialGames`, `«schoenflies-lean»`), causing `leitner2005 cache` to abort at `t = 30s` with `error: dependency 'mathlibContrib' of 'qou' not in manifest`.
   - `folio/fothleitner2003-quaternionic-flags/lean/lake-manifest.json` was absent; added with exact `v4.35.0` Mathlib pins matching `ugb` and root `lake-manifest.json`.
   - **Verification:** All 5 Lake packages pass recursive `[[require]]` closure and pin-parity checks (`0` missing entries, `0` rev mismatches), and `lake check-build` exits `0` on `qou`, `leitner2005`, `ugb`, and `fothleitner2003`.

2. **Full 33,586-File Tactic/Declaration-Level `sorry` / `admit` / Custom `axiom` Census (Comments/Docstrings/Strings Stripped):**
   - **Unintentional `sorry`: `0`** across all 18 libraries.
   - **`admit`: `0`** across all 18 libraries.
   - **Unintended custom `axiom`: `0`** across all 18 libraries.
   - Every hit across the entire corpus is an intentional, documented refutation/erratum target:
     - `FothLeitner2003`: `8` `sorry`s in `6` files (`BruhatQuatrissonBlocksAsPrinted.lean:23,31`, `HP1.lean:62`, `LeafRankAsPrinted.lean:28`, `LeavesErratum.lean:311`, `RankErratumAsPrinted.lean:25`, `Sp2Basis.lean:161,176`) — each is an intentional `*_as_printed` statement of a *false* printed claim from Foth–Leitner (2003), paired with a proved `*_false` refutation and `*_corrected` theorem.
     - `QOUAudits`: `1` intentional `axiom` in `docs/audits/artifacts/2026-08-28-eigenvalue-norm-sq-axiom-refutation.lean:60` (`eigenvalue_norm_sq_axiom`), refuted to `False` in the same file.

3. **Full 33,586-File Comment-Aware Import-Graph Integrity Audit:**
   - **`folio/` (`17` libraries, `33,555` files): `0` broken local imports.**
   - **`QOU.lean` (`18,172` imports): `0` duplicates, `0` missing modules.**
   - **`QOUAudits` (`docs/audits/`, `31` files): `44` broken local imports** across historical August–September 2026 audit probe scripts (`2026-08-23` through `2026-09-05`) referencing pre-refactor module paths (`QOU.Habiro.FlowSolution`, `QOU.Mathlib.HeckeAlgebra`, `QOU.Mathlib.ParallelogramContour`, `QOU.Interactions.QIntegerMassFormula`, `QOU.MathlibExt.QPlancherel`, `QOU.BraidKnot.MarkovAxiomsPrimitive`, and retired vacuous context-class probes in `2026-08-30-context-classes-*.lean`). Left untouched as historical audit records pending owner triage on whether to migrate or archive them out of the `QOUAudits` Lake glob.

## 2. Per-Library Coverage, `sorry`/`admit`/`axiom` Census, and Local Build Verification

| # | Library | Package | Tracked Files | `sorry` | `admit` | `axiom` | Local `v4.35.0` Build Status |
|---|---|---|---:|---:|---:|---:|---|
| 1 | `QOU` | `qou` | 26,807 | 0 | 0 | 0 | `QOU.lean` 18,172/18,172 imports valid (`0` dups, `0` missing); manifest fixed for CI full build |
| 2 | `MathlibExt` | `qou` | 2,424 | 0 | 0 | 0 | `CombinatorialGames` added to `qou/lakefile.toml` & `qou/lake-manifest.json` for `SurrealNumbers.{Cut,Field}` |
| 3 | `BraidKnotOctonion` | `qou` | 1,836 | 0 | 0 | 0 | Clean imports (`0` broken); depends on `MathlibContrib` |
| 4 | `QOUBlocks` | `qou` | 1,007 | 0 | 0 | 0 | Shadow count synced `997 -> 1007` in `qou/lakefile.toml` |
| 5 | `HeckeTemperleyLieb` | `qou` | 893 | 0 | 0 | 0 | Clean imports (`0` broken); depends on `MathlibContrib` |
| 6 | `CompactQuantumMetrics` | `qou` | 147 | 0 | 0 | 0 | Clean imports (`0` broken); 14 direct `MathlibContrib` imports |
| 7 | `ElectricalNetworks` | `qou` | 105 | 0 | 0 | 0 | Clean imports (`0` broken); 38 direct `MathlibContrib` imports |
| 8 | `QCalculus` | `qou` | 100 | 0 | 0 | 0 | Clean imports (`0` broken); 47 direct `MathlibContrib` imports |
| 9 | `Leitner2005` | `leitner2005` | 53 | 0 | 0 | 0 | `lake check-build` PASS after manifest repair (`mathlibContrib`, `CombinatorialGames`, `«schoenflies-lean»`) |
| 10 | `FothLeitner2003` | `fothleitner2003` | 43 | 8* | 0 | 0 | `lake check-build` PASS; standalone `lake-manifest.json` added (*8 intentional false-print errata) |
| 11 | `TwistedFrobeniusHopf` | `qou` | 36 | 0 | 0 | 0 | Clean imports (`0` broken); 17 direct `MathlibContrib` imports |
| 12 | `ToricConicOpt` | `qou` | 31 | 0 | 0 | 0 | Clean imports (`0` broken); 26 direct `MathlibContrib` imports |
| 13 | `QOUAudits` | `folio` (root) | 31 | 0 | 0 | 1* | 44 stale pre-refactor imports in Aug–Sep 2026 probes (*1 intentional refuted axiom) |
| 14 | `UGB` | `ugb` | 28 | 0 | 0 | 0 | **28 / 28 PASS** (`lean v4.35.0 -DautoImplicit=false`, `0` errors) + `lake check-build` PASS |
| 15 | `Leitner2005Blocks` | `leitner2005` | 21 | 0 | 0 | 0 | **21 / 21 PASS** (`lean v4.35.0 -DautoImplicit=false`, `0` errors) |
| 16 | `SpeculativeOpenProblemsBlocks` | `folio` (root) | 15 | 0 | 0 | 0 | Clean imports (`0` broken; 8 files import `QOU.*`) |
| 17 | `UGBBlocks` | `ugb` | 7 | 0 | 0 | 0 | **7 / 7 PASS** (`lean v4.35.0 -DautoImplicit=false`, `0` errors) |
| 18 | `VisualizerBlocks` | `folio` (root) | 2 | 0 | 0 | 0 | **2 / 2 PASS** (`lean v4.35.0 -DautoImplicit=false`, `0` errors) |

### Axiom Guard Status (`scripts/lean-axiom-guard.py`)

- `scripts/lean-axiom-guard.py --print-modules` lists `101` keystone modules whose transitive cone (`1,061` local modules) imports `251` transitive `MathlibContrib` modules (`litlfred/mathlib4@bee7336fc2d1cdc09b329999206db79f5d2eac62`).
- Local `lean-direct` execution requires prebuilt `MathlibContrib` `.olean`s (via `scripts/lean-mathlib-contrib-direct.sh` or the CI `lake-cache` orphan branch). On this shared VM (`94%` disk / `7.1 GiB` swap in use by parallel sibling builds), full from-source `MathlibContrib` compilation was deferred to CI `lake-cache-refresh.yml`, which is now unblocked by the manifest fixes in this PR.

## 3. Lake Manifest Closure Verification

| Package | `lake-manifest.json` Entries | Transitive `[[require]]` Closure | Missing | Rev Mismatch | `lake check-build` |
|---|---:|---:|---:|---:|---|
| `root` (`folio`) | 21 | 8 | 0 | 0 | Verified |
| `qou` | 13 | 5 | 0 | 0 | PASS |
| `ugb` | 9 | 1 | 0 | 0 | PASS |
| `leitner2005` | 14 | 6 | 0 | 0 | PASS |
| `fothleitner2003` | 9 | 1 | 0 | 0 | PASS |

## Literature

- de Moura, L. & Ullrich, S. (2021). *The Lean 4 Theorem Prover and Programming Language*, CADE-28, LNCS 12699, pp. 625–635.
- The mathlib Community (2020). *The Lean Mathematical Library*, CPP 2020, pp. 367–381 (pinned Mathlib4 rev `56a005855ea17e0b0958f73ec801ae140b0a1679` for Lean `v4.35.0`).
- Foth, P. & Leitner, A. (2003). *Quaternionic flag manifolds and Poisson structures* (errata formalized in `FothLeitner2003`).
- Begué, Á. (2024–2026). *schoenflies-lean: Jordan Curve and Jordan–Schoenflies Theorems in Lean 4* (`litlfred/schoenflies-lean@3e53b378cf289b84a120e9323b82af96e5d647f1`).
- Hernández-Espiet, V. et al. (2025–2026). *CombinatorialGames: Surreal Numbers and Combinatorial Game Theory in Lean 4* (`vihdzp/combinatorial-games@dc11058704f15d954193ec8d778d0bc67b6c839d`).
