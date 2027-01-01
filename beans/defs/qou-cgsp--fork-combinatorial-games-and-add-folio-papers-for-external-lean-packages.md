---
# qou-cgsp
$schema: bean/1.0.0
title: Fork CombinatorialGames, audit & fix external Lean packages, and add mathlib4-style narrative folio papers for CombinatorialGames & schoenflies-lean
status: todo
type: feature
priority: normal
parent: qou-rtxm
created_at: 2027-01-01T04:45:26Z
updated_at: 2027-01-01T04:45:26Z
---

## Context (Owner Directive, 2027-01-01)
- **Why `CombinatorialGames` is an external dependency:** Upstream Mathlib v4.35 deleted `SetTheory.PGame`, `SetTheory.Game`, and `SetTheory.Surreal` when Violeta Hernández Palacios spun them out into `vihdzp/combinatorial-games`. Per the 2026-12-26 owner ruling (`docs/coordination/owner-rulings.md`), QOU's 8 surreal files (`MathlibExt/SurrealNumbers/{Cut,Field}`, `GonshorSurreal`, `RealNumbers`, `ConwaySurrealField`, etc.) were ported onto `vihdzp/combinatorial-games` pinned at `dc11058704f15d954193ec8d778d0bc67b6c839d` (just before upstream's v4.35/Set-structure bump `d949bd1fd3` and v4.36-rc1 bump `a4006c427e`).
- **Current fork state (measured 2027-01-01):**
  - `litlfred/schoenflies-lean`: public fork exists (`lean-v4.35 @ 3e53b378cf`, `133` `.lean` files), **no `folio/` narrative treatise yet**. Also note standalone `tools/lean-rado/lakefile.toml` still points to upstream `alonamaloh/schoenflies-lean @ 05a43d29cd`.
  - `litlfred/combinatorial-games`: **no fork yet** (`qou` pins `vihdzp/combinatorial-games @ dc11058704f1`, `58` `.lean` files), **no `folio/` narrative treatise yet**.

## Deliverables (Deferred per Owner Instruction — Do Later)
1. **Public Fork & Audit of `CombinatorialGames` (`litlfred/combinatorial-games`):**
   - Fork `vihdzp/combinatorial-games` publicly under `litlfred/combinatorial-games` (matching `litlfred/schoenflies-lean` and `litlfred/mathlib4`).
   - Audit all `58` `.lean` files at `dc11058704f1` (and evaluate whether any of the 5 pre-v4.36 commits `d949bd1fd3..77a37145b3` should be cherry-picked/fixed for v4.35) for `sorry`s, custom axioms, build warnings, or API gaps needed by `qou`.
   - Open a PR on `litlfred/qou` re-pinning `lakefile.toml`, `folio/quantum-observable-universe/lean/lakefile.toml`, and `lake-manifest.json` from `vihdzp/combinatorial-games` to `litlfred/combinatorial-games`.
2. **Audit of `litlfred/schoenflies-lean` (`lean-v4.35 @ 3e53b378cf`):**
   - Audit all `133` `.lean` files for `sorry`s, custom axioms, build warnings, and `v4.35` cleanliness; align `tools/lean-rado/lakefile.toml` if still needed.
3. **`litlfred/mathlib4`-Style Narrative `folio/` Treatise ("Paper per Package") for BOTH Packages:**
   - Follow the exact non-invasive overlay convention of `litlfred/mathlib4/folio/` (`folio/README.md`, `folio/libraries.md`, per-section `structure.md` with textbook/Bourbaki heading provenance, chapter overviews, core definitions naming Lean declarations, module tables in import order linking to `doc-gen4`, `docs/HOW-TO-BUILD.md`, and GitHub Pages publish):
     - **`litlfred/combinatorial-games/folio/`:** narrative papers/chapters covering `Game`, `Surreal`, `NatOrdinal`, `Nimber`, `SignExpansion`, `Mathlib`, `Counterexamples`.
     - **`litlfred/schoenflies-lean/folio/`:** narrative paper covering `Schoenflies` & `Schoenflies/Graph` (planar graphs, $K_{3,3}$, polygonal Jordan, crosscuts, cellulations, quantitative stage tower, limit homeomorphism, Jordan–Schoenflies theorem).
