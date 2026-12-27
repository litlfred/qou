---
$schema: folio-memory/v1
id: this-cache-branch-restores-to-root-lake-and-the-per-paper-tree-is-a-st
label: trap
summary: "this cache branch restores to ROOT `.lake`, and the per-paper tree is a stale decoy"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`lake-cache/qou-v4-24-0` (25 parts) extracts to `$ROOT/.lake/` (root
workspace layout: `.lake/packages/*/.lake/build/lib/lean` + `.lake/build/lib/lean`).
Measured 2026-08-29: **3407 mathlib oleans** + 2275 QOU-library oleans,
`Mathlib.Tactic.olean` and `Matrix/Trace.olean` present. The pre-existing
`folio/quantum-observable-universe/lean/.lake/packages/**` tree is a
**partial decoy** (~726 mathlib, QOU lib = 0) — do NOT point LEAN_PATH at
it. Build LEAN_PATH from the ROOT `.lake` package `build/lib/lean` dirs.
(The prior log's "6990 mathlib" was not what THIS restore produced; 3407 is
the QOU-cone partial and it is sufficient for QOU + Mathlib.Tactic files.)

---

prune the log, never the TRAPs. (Pruned 2026-09-03: entries 08-29 → 09-03
collapsed; every distinct lesson from them lives in a TRAP above.)

- 2026-09-03 (magnus-o6ov decay-bound): NEW `QOU/MassTheory/MagnusHookDecayBound.lean`
  (imports sibling `MagnusHookExteriorPower` for `esymm`; 3 thms over
  `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`). EXIT 0 AS AUTHORED, no
  fix. v4.24.0 facts confirmed live: `Finset.abs_prod` takes exactly those three
  binders + explicit `(s) (f)`; `Finset.abs_sum_le_sum_abs (f) (s)` needs
  `[IsOrderedAddMonoid]` which IsStrictOrderedRing supplies; `abs_sub` (`|a-b| ≤
  |a|+|b|`) exists, no deprecation; `Mathlib.Algebra.Order.BigOperators.{Group,
  Ring}.Finset` are real modules with oleans in the partial restore. Dep olean was
  ABSENT → built lean-direct into `$ROOT/.lake/build/lib/lean/QOU/MassTheory/`
  (4m48s wall / 11s user, cold TRAP), then target 6s. All 3 thms std-3 axioms,
  no sorryAx. Only diagnostic: `unusedSectionVars` warning on thm 1 (`[DecidableEq
  ι]` inherited from the file's `variable` line; the sibling's `esymm` does not
  need it either) — a warning, not an error; left untouched per "statements
  unchanged". Disk 1.9G free, 3470 mathlib oleans, no marker — as last session.
- 2026-09-03 (two-nucleon-sign-defect): NEW `QOU/QBeta/TensorCouplingCannotUnbindSinglet.lean`
  (Mathlib-only). As authored exit 1 — 4 mechanical fixes, see the "4×4
  complex-matrix" TRAP; no statement touched, no sorry. Final: lean-direct EXIT 0,
  8/8 decls std-3 axioms, 0 sorryAx. Part (B) `Real.sqrt` lemmas compiled as
  authored. Cold 3m29s wall / 25s user; warm 8s. Cache already restored.
- 2026-09-03 (braid-twist-flip): two content-block `.lean` (S₃≅D₃ trefoil
  monodromy) EXIT 0, no sorryAx; one needed `QOU.Basic.olean` built lean-direct
  first. Found the `/tmp` → `ELAN_TOOLCHAIN` trap (top of file).
- 2026-09-02 (qtr-kron / magnus-o6ov): `QuantumTraceTower.lean` (first QOU import;
  rebuilt the dep olean from CURRENT source first to avoid a false green) and
  `MagnusHookExteriorPower.lean` (`Finset.sum_powerset_card` does not exist →
  `Finset.sum_powerset`; aggregator `Mathlib.olean` ABSENT from this partial
  restore, so a literal `import Mathlib` errors — verify via a temp copy with
  narrowed imports). Both EXIT 0, std-3 axioms. `/usr/bin/time` not installed;
  use the bash builtin.
- 2026-08-29 → 08-31: orphan-branch restore works (blocked host is Azure blob,
  never used); this seed = 3407 mathlib oleans, sufficient for QOU + Mathlib.Tactic;
  `BrunnianIsotypeExclusion` / `EmCouplingBarParity` / `QuantumTraceTower` verified
  std-3; `/-!` before `import` is rejected; `omit [inst] in` precedes the docstring;
  `WedderburnRankDegeneracy` red on main 6 days behind a false green → PR #6097 and
  `verification-harness.md`.
- 2026-09-03 (magnus-o6ov-commutator): `QOU/MassTheory/MagnusCurvatureCommutator.lean`,
  self-contained (Mathlib only). As authored EXIT 1 — 3× `ring_nf made no progress`,
  all of them `ring` on a NONCOMMUTATIVE `[Ring A]` (see the new authoring TRAP).
  Fixed with explicit `mul_assoc` in the `rw` chain: −8/+2 lines, all four
  statements byte-identical. Final EXIT 0 (warm 3.8 s; cold 4m20s wall / 8.6 s user
  — page cache, not a rebuild). `#print axioms`: std-3, no `sorryAx`.
  `Mathlib.LinearAlgebra.Trace` is UNUSED (file carries cyclicity as a hypothesis);
  compiles EXIT 0 without it — reported, not removed. Mutation test: same statement
  with `hcyc` deleted fails, residual goal `tr (ρ*(y*x)) = tr (x*(ρ*y))` — the
  hypothesis is load-bearing, statement not vacuous. Root `.lake` held 3470 mathlib
  oleans with NO `RESTORED-NO-TRACES` marker; disk 1.9 G free, so no re-restore.

- **2026-09-04 (binding-law extensivity)** — New `QOU/Hecke/BindingExtensivity.lean`,
  6 decls, lean-direct exit 0, all std-3, no sorryAx. One fix: `pow_le_pow_left`
  → `gcongr` (authoring-traps). Cold 1m32s wall / **7.0 s user**, warm 4.6 s.
  Restored from a **leaked `/tmp/tmp.*`** rather than fetching — new STABLE entry
  in `MEMORY.md`. Third container reading of the two olean trees: per-paper 1236,
  root 9721.

- 2026-09-04 (branch `claude/standard-model-terms-status-ftoejr`, seven GAP beans):
  root tree was a REAL build (2443 QOU oleans / 2441 traces, no `RESTORED-NO-TRACES`);
  9-root `LEAN_PATH` from `.lake/packages/*/.lake/build/lib/lean` + `.lake/build/lib/lean`.
  Fixed `qou-yt29` (`categorical-linking-operation.lean`, a40e260b58): vacuous
  **5/5** not 2/5 — see harness §12 on extensional `True`. Now `LinkingData`
  substrate, Properties 1-2 + pre-trace 3 proved about `lk`/`preLk`, rest as class
  fields, no instance, plus an in-file falsifier. lean-direct 3.9 s, 13 decls,
  no `sorryAx`; qa-sweep 0/0/0. Docstring currency fix in the Higgs file (c32e7e393e).
  Verdict `qou-ibck`: **no closed form** for `Σ_λ 1/dim_q λ` — measured contrast,
  `Σ f^λ` = involutions and `Σ (f^λ)²` = n! both close exactly, the reciprocal
  gives 1, 2, 5/2, 19/6, 46/15, 473/144, … with no pattern; Mathlib has
  `YoungDiagram`/`Nat.Partition` but **zero** `hookLength`, so even a general
  *definition* (≠ closed form) is blocked on formalising hook lengths. Other five
  carriers audited by harness §12; all honest, two real side-findings (harness §13,
  and the `BringHyperbolicDecomposition` identical-field bridge).

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/session-log.md` (owner card "Traps and stable facts only")._
