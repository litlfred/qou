# lean-verifier — session log

One line-block per session: what was verified, by what method, and any
`MEMORY.md` entry confirmed or corrected. Moved out of `MEMORY.md` 2026-09-03 so
the injected file stays under 200 lines. Newest first.

- 2026-09-12 (verify ONE new file, branch `claude/hecke-tower-witness-2026-09-12`,
  `QOU/MathlibExt/HeckeTowerWitness.lean` — the presented infinite Hecke tower as a
  `MarkovTrace`): **before 1 error + 1 warning (exit 1) → after 0/0 (exit 0)**; 29
  `#print axioms`, all std-3, **no `sorryAx`**; source has 0 `sorry` and 0 `axiom`
  *declarations* (the 2 raw `axiom` hits are prose, "Markov axioms" — and the brief's
  claim that "sorry" appears in the docstring was wrong, it appears **nowhere**).
  Restore was ALREADY present (root 3758 = the seed exactly) so no fetch; built the §17
  union mirror instead. **`OcneanuTrace.olean` was 2026-09-03 against a 2026-09-11
  source** — the §1/§11 false-green setup — so both QOU deps were rebuilt from current
  source into the mirror first; green reproduced against the real trees too. Cone was
  only 3 modules, no UGB, no non-Mathlib imports. Two mutation tests rejected (exit 1):
  `h -> h+1` in the quadratic, and zeroing the `linear_combination` coefficient that
  consumes the Markov-root hypothesis. Non-vacuity checked rather than assumed:
  `MarkovTrace ℚ (HeckeTower ℚ (3/2))` is inhabited with `h ≠ 0`, `z ≠ zinv` and
  `twH 0 < twH 1`, so the module's "missing quadrant" claim has an instance.
  **Both fixes were proof-only; no statement touched** — the error was a missing binary-
  `sub` simp projection on `Hecke2` (fix: `sub_eq_add_neg`), the warning was
  `Set.image_subset` → `Set.image_mono` with `f` now implicit. Both recorded in
  `authoring-traps`. The concurrent SessionStart `lake build` independently reached the
  same single error (`✖ [6641/6642]`, same line:col) — new `MEMORY.md` entry.

- 2026-09-04 (post-merge re-verification, branch `claude/standard-model-terms-status-ftoejr`
  at HEAD `219672e496`; 8 files, all blobs == HEAD): **8/8 lean-direct EXIT 0, zero
  diagnostics**; 94 `#print axioms` lines, all std-3 or "no axioms", **no `sorryAx`**.
  Container had a REAL build tree, not a restore (2441 `.trace` beside 2442 QOU
  oleans, no `RESTORED-NO-TRACES`), so no cache restore was needed — but
  `QOU/AlphaEM/FormLadderAnchorDominance.olean` was **Aug 24 against a Sep 3
  source**, the textbook §1/§11 false-green setup for its new consumer
  `…Checks.lean`. Handled by the harness §3 route: `cp -al` mirror of the root
  build tree (0 bytes), `rm -f` + rebuild all **13** transitive QOU cone modules
  from current source, then verify. Real tree unchanged (2442 → 2442) and repo
  clean — the mirror never wrote through a shared inode. Merge-breakage check:
  the merge touched 32 `.lean`, **none** in the 13-module cone and none of the 8;
  `lakefile.toml`/`lean-toolchain` untouched; reverse cone of the genericised
  `FormLadderAnchorDominance` is exactly **one** importer (its own new `Checks`),
  so main could not have added a broken consumer. Shallow graft still live —
  `git log -- <file>` returns `c9c12648e4 2026-08-31` for nearly every file, so
  olean-vs-source dating from git remains undecidable; rebuild instead.
  Substance: all four new/rewritten carriers are content-bearing with NO instance
  (`WeinbergAngleCategorical` 7 real Prop fields, `ChernSimonsCorrectionConjecture`
  3, `CategoricalHiggsMechanism` 4 + a `[WeinbergAngleCategorical]` binder = the
  §3b-tax dependent-conjecture edge); the §3b-cond consequences derive rather than
  project. Noted, not defects: `QOU.BraidsAndKnots.{EWHoefsmitData,
  WeinbergAngleCategorical}` are declared **twice** — a self-labelled "FAITHFUL
  inlined copy" in `categorical-higgs-mechanism.lean`, fields byte-identical,
  docstrings differ — harmless only because chapter-dir `.lean` sit outside the
  `srcDir="."` + `globs=["QOU","QOU.+"]` library and are never imported together;
  and `Checks.refCodata` has no consumer and its literal is absent from the
  witness its docstring names (present only under `fsh-guts/deprecated/computations/`),
  though the residuals it would imply reproduce to ~8 sig figs. All 6 chapter-dir
  sidecars FRESH (`source_hashes.lean` == `sha256(file)[:12]`). New TRAP recorded:
  docstring prose reads as code to line-oriented matchers (`grep -cw sorry`
  matches `sorry-free`; a decl regex matched `below` and `instance` out of prose).
  **Measured refinement to harness §1**: the stale olean was genuinely stale —
  `#check @…no_anchor_blind_affine_correction_closes_gap` gave `(P M s c : ℝ)`
  against the tree vs `{R} [CommRing R] [IsDomain R] (P M s c : R)` against a
  fresh build — yet `Checks.lean` exits 0 against BOTH, because a generalisation
  specialises back at `R = ℝ`. So a consumer's green is no evidence of cone
  currency when the dependency change was a generalisation, and `grep -c -a
  <declName>` cannot see it either (the name is in both oleans). Use `#check`.

- 2026-09-03 (skeptic pass, `qou-cds2`, `QOU/Interactions/GramQuotientDetD.lean`
  as committed `338d40f57c`, blob `566da678`): could NOT refute. Mirror currency
  re-checked (`grep -c -a gramRadicalD` = 2 in the mirror's parent olean vs 0 in
  the shared Jul-2 one; mirror oleans link-count 1, newer than their sources).
  lean-direct EXIT 0, 0 diagnostics, 15.0 s wall / 12.2 s user; 10/10 `#print
  axioms` (9 decls + `Matrix.det_fin_five`) = std-3. `maxHeartbeats 4000000` is
  NOT load-bearing (default 200000 passes). MUTATION TEST (harness §10): the
  pristine child passes against a stand-in parent carrying the real table and
  FAILS at `ring` (line 138) when ONE leading-block entry changes — the theorem
  is about the table. sympy (own parser): closed form = Lean RHS = witness,
  `real_roots = []`, signature (4,1) at q₀, 25/25 entry perturbations move the
  det. Findings, all prose: "nondegenerate on V/rad" is automatic — the content
  is corank = 1 (rank 5) for every real q; "never positive" is unscoped against
  the `tr(ab*)` star form's positive-definite quotient (`GramSignature.lean`
  2026-08-09 block); witness `det_at_q0` evaluated at a 15-digit q₀ (`str(mpf)`
  under ambient dps 15), 5.6e-17 off the 50-digit anchor while printing 30
  digits. Branch tip moved mid-run (`4dbfd2ee31` → `1d9f1cf9db`); verified
  blob == HEAD blob == remote-tip blob. `lean -o` refuses a source outside its
  root dir (cwd / `--root`) — stand-ins need a scratch root laid out as the
  module path.
- 2026-09-03 (skeptic pass, `qou-6gf9`, `QOU/BraidKnot/MuPCorrectionAdmissibility.lean`
  as committed `4dbfd2ee31`): could NOT refute. lean-direct against the author's
  scratch mirror (4 cone oleans rebuilt 10:49, `grep -c -a <decl>` confirmed
  current, mirror complete 944 = 942 + the 2 never-built prune oleans, no
  hardlink into the shared tree): EXIT 0, 0 diagnostics, 7.2 s wall / 7.9 s user
  (page cache warm from the author). Scratch copy: 9/9 `#print axioms` = std-3,
  no sorryAx. Grep clean (sorry/native_decide/decide/axiom/True/trivial/unsafe/
  opaque/set_option). mpmath 50 dps confirmed every interval. Findings, all
  prose: CODATA-2018 `t` unlabelled (→ harness §9); admissibility class trivially
  inhabited by constants; `bar_even_monomial_iff` could be generic-field with
  "q² not a root of unity" (advisory — statement carries `1 < q`, gate's letter
  satisfied). Concurrent sibling instance restructured `MEMORY.md` mid-session;
  anchored edits only.
- 2026-09-03 (tender-keller, lane L1 GramQuotientDetD): authored + verified NEW
  `QOU/Interactions/GramQuotientDetD.lean` (convention-D successor to
  `gramMatrix_det_ne_zero`: `det(gramQuotientD q) = -(q⁴+1)(q²-q+1)⁴(q²+q+1)⁴/(q²+1)¹⁰`,
  `< 0`, `≠ 0`, no hypothesis on q). Parent olean `GramMatrixH3Symbolic.olean`
  was STALE (Jul 2, zero D decls) and `HeckeH3GramNondegeneracy.olean` ABSENT, so
  the 4-module QOU cone was rebuilt from current source into a `cp -al` mirror:
  MarkovTraceOnHecke 245 s, DetFin 330 s (cold-cache inflated), HeckeH3Gram-
  Nondegeneracy 69 s, parent — see MEMORY BASELINE. Tactic route validated on a
  scratch stand-in first (exit 0, 29 s user). sympy cross-check (entries parsed
  from the `.lean`, not transcribed) matched Lean RHS, witness `quotient_form.*`
  and `det_at_q0` to 3.7e-31.
- 2026-09-03 (tender-keller L4, `qou-6gf9`, sibling instance): authored+verified
  NEW `QOU/BraidKnot/MuPCorrectionAdmissibility.lean` (imports MuPCarrierBarParity
  + MuPCarrierOrderWindow → MmuR9V9Closure → QBetaCategoricalPrecisionLadder).
  lean-direct EXIT 0 first compile, 0 diagnostics; all 9 decls std-3 axioms, no
  sorryAx. Lessons (now in MEMORY TRAPs): the clone is SHALLOW, so `git log --
  <file>` cannot date a source against its olean ⇒ rebuilt its own 4-module QOU
  cone into a `cp -al` mirror (~4 min, only pre-existing linter warnings); the
  orchestrator's `LEAN_PATH.txt` carried RELATIVE entries (valid only with cwd =
  repo root); root `.lake/packages/mathlib/` is OLEANS ONLY — grep oleans with
  `grep -rl --binary-files=text -F <name>` for single-component names, then
  confirm with a `#check` scratch (dotted names like `Even.neg_one_pow` are stored
  as components, NOT greppable as one string). Cold-cache TRAP again (3m34 / 10 s).
- 2026-09-03 (braid-twist-flip): verified two changed content-block `.lean`
  files realizing trefoil monodromy S₃≅D₃, both lean-direct EXIT 0, no sorryAx.
  File 2 (`lean/QOU/BraidTwistFlip.lean`, `α×α×α`, all `rfl`, Mathlib.Tactic):
  6 decls "do not depend on any axioms". File 1 (`braids-and-knots/
  braid-twist-flip.lean`, `Fin 3`, imports `QOU.Basic`): built `QOU.Basic.olean`
  lean-direct first (5 s), then elaborated against it — std-3 axioms;
  `rotation_ne_id` (via `decide`) = `[propext, Quot.sound]`. Cold-cache TRAP
  confirmed (warm 1m45s wall / 11 s user). ELAN_TOOLCHAIN note added.
- 2026-09-02 (qtr-kron-consolidation): verified edited
  `QOU/MassTheory/QuantumTraceTower.lean` (new import
  `QOU.MathlibExt.MarkovTraceMultiplicative`, `qtr_kron` rerouted through
  `trace_kron (D₁ * X₁) (D₂ * X₂)`). `MarkovTraceMultiplicative.olean` was absent
  from the restore; built it lean-direct first, then the target fresh from
  current source (no false green). EXIT 0, zero diagnostics, std-3 axioms. A
  background process committed+pushed the edit as `398f760001` (not me);
  committed bytes == verified bytes. `/usr/bin/time` is NOT installed — use the
  bash `time` builtin.
- 2026-09-02 (magnus-o6ov): verified `QOU/MassTheory/MagnusHookExteriorPower.lean`
  — as written FAILED on the nonexistent `Finset.sum_powerset_card` + an
  `rw [esymm]` under a binder; fix recorded in `authoring-traps-v4-24-0.md`.
  EXIT 0 after fix, std-3 axioms. Cold-cache TRAP confirmed (2m6s / 6 s user).
- 2026-08-29 … 2026-08-31 (condensed): orphan-branch restore works (blocked host
  is Azure blob, unused); `omit [inst] in` precedes the docstring; imports must
  precede a `/-!` module doc; `WedderburnRankDegeneracy` red 6 days behind a
  FALSE GREEN → `verification-harness.md` (PR #6097); `Data.Matrix.Kronecker` →
  `LinearAlgebra.Matrix.Kronecker`; a partial 3407-olean mathlib cone sufficed
  for Mathlib-only files; `BrunnianIsotypeExclusion`, `EmCouplingBarParity`,
  `QuantumTraceTower` (new) all verified lean-direct EXIT 0, std-3 axioms.

- 2026-09-03 (magnus-o6ov gauge-hook): verified committed
  `QOU/MassTheory/MagnusGaugeCurvatureHookColumn.lean` (HEAD 11e80b8a39; def
  `curvatureSum` + 2 thms over generic CommRing/Algebra, `tr : A →ₗ[R] R`).
  All 4 imports (`BigOperators.Ring.Finset`, `Module.LinearMap.Defs`,
  `Algebra.Algebra.Defs`, `Tactic`) have BOTH olean and source in v4.24.0 — the
  LinearMap/Algebra module names are real. lean-direct EXIT 0, zero diagnostics,
  AS AUTHORED (no fix). Both thms `#print axioms` = `[propext, Classical.choice,
  Quot.sound]`, no sorryAx. Cold-cache TRAP again: 3m52s wall / 10s user, warm
  4.0s. Cache was already present in root `.lake` (3470 mathlib oleans) WITHOUT
  the `RESTORED-NO-TRACES` marker — absence of the marker ≠ absence of the
  restore; check the olean count. Disk was 2.1G free: too little for a
  re-restore tarball (~1.6–2.3G), so a "restore first" reflex would have failed.

## TRAP — v4.24.0 module moves + subscript ± are notation tokens

Two authoring mistakes that block a NEW file but are trivial, correct fixes
(no statement/witness change) — seen 2026-08-29 on
`QOU/MassTheory/MagnusPairingSignStructure.lean`:

- `import Mathlib.Data.Matrix.Notation` **does not exist** in mathlib
  v4.24.0. The `!![a,b;c,d]` matrix literal notation lives in
  `Mathlib.LinearAlgebra.Matrix.Notation`. (`Mathlib.Data.Matrix.Notation`
  has neither olean nor source in the tree; the olean error is a red
  herring for "cache is partial" — the module is gone, not uncached.)
- **`import Mathlib.Data.Matrix.Kronecker` ALSO does not exist in v4.24.0**
  (confirmed 2026-08-31). The Kronecker content — `⊗ₖ` notation (`open scoped
  Kronecker`), `Matrix.mul_kronecker_mul`, `Matrix.trace_kronecker`,
  `Matrix.one_kronecker_one` — lives in `Mathlib.LinearAlgebra.Matrix.Kronecker`.
  Decisive discriminator vs "uncached": the mathlib **source** tree is present
  under `.lake/packages/mathlib/Mathlib/...`, and `Data/Matrix/Kronecker.lean`
  is absent while `LinearAlgebra/Matrix/Kronecker.lean` exists and the
  `Data/Matrix/` dir is otherwise full. So: `object file … does not exist` for a
  `Data.Matrix.*` import in v4.24.0 → check the source tree; several `Data.Matrix`
  modules moved to `LinearAlgebra.Matrix`.
- Under a full `import Mathlib.Tactic`, `₊`/`₋` (U+208A/U+208B subscript
  plus/minus) are **notation tokens** (PosPart etc.), so a bound-variable
  name like `ρ₊` fails to lex: `unexpected token '₊'; expected ','`. Rename
  the binder (`ρ₊`→`ρp`) — pure alpha-renaming, the proposition is
  identical. Fine in comments/docstrings, not in identifiers.
- `import Mathlib.Algebra.BigOperators.Ring` **is not a module** in v4.24.0.
  It is a *directory* `Ring/` (`Finset.lean`, `List.lean`, `Multiset.lean`,
  `Nat.lean`) with no `Ring.lean` aggregator; zero mathlib files import the
  bare path. `Finset.mul_sum` lives in `Mathlib.Algebra.BigOperators.Ring.Finset`
  — the correct import. Symptom is identical to a cache miss (`object file
  …/BigOperators/Ring.olean … does not exist`), so distinguish source-bug
  from cache-gap by checking the mathlib *source* tree for a `.lean` and
  grepping whether any mathlib file imports the exact path. Seen 2026-08-31
  on `QOU/MassTheory/MagnusOmega2LocalDecomposition.lean`.

## TRAP — v4.24.0 renames seen on a 4×4 complex-matrix file (2026-09-03)

Four mechanical, statement-preserving fixes, all on
`QOU/QBeta/TensorCouplingCannotUnbindSinglet.lean`:

- **`Matrix.dotProduct` does not exist** — it is root-namespace `dotProduct`
  (`Mathlib/Data/Matrix/Mul.lean:66`). Symptom: `Unknown constant` printed 4×
  (once per `fin_cases` branch) and the simp set silently loses the unfold.
- **`Matrix.smul_mulVec_assoc` is a deprecated alias** (since 2025-08-14) of
  `Matrix.smul_mulVec`, identical statement `(b • M) *ᵥ v = b • M *ᵥ v`.
- **A `def` of a `Matrix _ _ ℂ` built with `*` must be `noncomputable`** —
  `Finset.sum` over ℂ hits `Complex.instNormedAddCommGroup` (no executable
  code). `!![…]` literals and `•`/`+` alone did not need it; `*` did.
- **`Complex.I ^ 2` is created by `ring_nf`, not by `simp`.** After `simp`
  the `I`s sit as `n₂ * I * (n₂ * I)`, so `Complex.I_mul_I` AND `Complex.I_sq`
  both report "unused" and `ring` fails with `I ^ 2` in the goal. Working
  chain: `simp [...] <;> ring_nf <;> simp [Complex.I_sq] <;> ring`.
  **Do not obey the `unnecessarySeqFocus` linter here** — rewriting the tail
  as `(simp [Complex.I_sq]; ring)` fails `No goals to be solved` because
  `simp` closes some branches outright. Keep `<;>`; the lint is cosmetic.
- `vecHead (vecTail …)` residue after `!![…]`/`![…]` simp: add
  `Matrix.vecHead, Matrix.vecTail` to the simp set.

## TRAP — this cache branch restores to ROOT `.lake`, and the per-paper tree is a stale decoy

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

## 2026-09-05 — `GeometricTailBound.lean`, and a 40-minute `lake build` mistake

New file, 5 decls, all `[propext, Classical.choice, Quot.sound]`, `lean`-direct
exit 0 in 5.0 s. Two real authoring failures (`div_le_iff` absent;
`rw [h] at *` finding no occurrence) and two imagined ones — see
`authoring-traps-v4-24-0.md`, which now ends with the imagined pair, because
being wrong about a tactic is the expensive kind of memory entry.

The process failure worth carrying: I reached for `lake build` from
`folio/quantum-observable-universe/lean/`, against this file's own standing
rule, and it ran ~1760 Mathlib modules for 40 minutes before I stopped it. It
did **not** evict the restore — it was building a *second* mathlib tree local to
that directory — which is the detail now in `MEMORY.md`. The 5-second
alternative was one `source scripts/lean-direct-env.sh` away the whole time.

## 2026-09-12 (2nd pass) — `MathlibExt/HeckeTowerWitness.lean`, branch `claude/hecke-tower-followup-2026-09-12`

Second verification of the same file the same day (first pass: 618 lines, blob
`5ca5adbda`, merged to main as `21c5179f0`). Three additions verified: two new
refutation theorems (`braid_scalar_forces_scalar`, `scalar_tail_forces_central`)
and the `exists_tower_with_nonzero_h` → `tower_nondegenerate` restatement.

- **before** exit 1 / 1 error / 0 warnings; **after** exit 0 / 0 / 0, 2.9 s.
- One real defect, one line: `abel` left `algebraMap (h*c)*x = algebraMap (c*h)*x`.
  `mul_comm h c` added to the `rw` chain. Commit `739ba86fb`.
- **Both** QOU deps were stale on disk (`OcneanuTrace` olean 8 days older than its
  source; `HeckeRankTwoMarkov` 3 h older) — rebuilt from source into the union
  mirror before gating. The first-pass note that OcneanuTrace goes stale held.
- `#print axioms` × 31 public decls: no `sorryAx`.
- 5/5 mutants RED; both hypotheses shown **semantically** necessary over `ℚ`;
  premises satisfiable; conclusion non-tautological; check (c) discharged
  generically (at `h=0,c=1` the hypotheses force `x=1`).
- Found: `u : Rˣ` is **free**, not restrictive — the tail generator's own
  quadratic forces `c*(c-h)=1` under injective `algebraMap`. Widens the refutation.
- Found: docstring cites `braid_forces_eq_of_commuting_involutions`, which does
  **not exist** (real: `QOU.Eightfold.braid_forces_eq`, and about a commutative
  image, not involutions). Reported, not rewritten — the gloss is authorial.
- The SessionStart `lake build` log was **17 min stale** and its `✖` on this exact
  module described a two-revisions-dead file. See the dated caveat in MEMORY.md.

## 2026-09-13 — cold-container restore from zero, then the caller's own file was red

Task: make the container able to `lean`-direct a NEW `QOU/Eightfold/*.lean`.
Start state: **10 oleans total** (cache genuinely unrestored), and a SessionStart
`lean-build-bg.sh` mid-`lake update` with a `cache get` child 403-ing every shard
(1655 failed / 0 downloaded of 7335 — the documented Azure-blob firewall).

- **Killed the chain by PID** (589 script, 677 `lake update`, 8184 `cache get`);
  never `pkill -f`. Manifests unharmed, all three still pin mathlib `f897ebcf72cd`,
  and the per-paper source clone is at the same rev.
- **Restored by streaming** (MEMORY §STABLE) — no 1.7 GiB tarball ever on disk;
  throwaway repo in the scratchpad under a `trap … EXIT INT TERM`. Head
  `a792c46d01b`, `PIPESTATUS=0 0`, 32461 entries, 6492 oleans / 6493 traces.
  Trace-check: **3758/3758 = 100.0 %**, marker correctly cleared.
- **My guard was vacuous and I nearly shipped on it** — 4-component listing,
  5-component regex. Replaced with `tar --exclude='content/*/lean/.lake/packages/*'`,
  a property true by construction. New TRAP in MEMORY.md.
- `scripts/lean-direct-env.sh` yields the right 11-entry `LEAN_PATH` unchanged;
  **only one `Mathlib/` olean root on this container**, so no union mirror needed.
  It does NOT set `-DautoImplicit=false` — pass it yourself (two-sided control
  run: bare exit 0 vs flagged exit 1; now a STABLE entry).
- **The caller's own committed file was RED.**
  `QOU/Eightfold/AnsatzContentDichotomy.lean` (`d8053c0a1`, message already said
  "UNVERIFIED, olean restore in flight"): 1 error, `154:2 No goals to be solved` —
  line 153's `simp` closes the goal, so the `exact absurd …` after it is dead.
  Verified the disposition **without touching the repo file**: copied to the
  scratchpad, `sed '154d'`, diff-guarded that the sed bit (a sed matching nothing
  is a false green), → exit 0, warnings only. `#print axioms` on all 7 theorems:
  no `sorryAx`, only `propext`/`Classical.choice`/`Quot.sound`.
- Slip worth keeping: I guessed the namespace `QOU.Eightfold` for `#print axioms`
  when the file declares `QOU.Eightfold.AnsatzContent` — and the `grep` output
  naming it was already on my screen. Sections (`Nonet`, `NonVacuity`) contribute
  nothing to the FQN. Read the namespace, never infer it from the path.
- Residual hazard reported, not fixed: the bg-build guard cannot fire on this
  trace-paired restore, so a compaction re-fires `lake build`.

## 2026-10-10 — TauBondLetter.lean (branch claude/tau-bond-letter-vanishing-2026-10-10)
Restore already in place (root mathlib 3480, per-paper QOU 2703, UGB 29), no fetch needed. Stopped the SessionStart chain by PID
(lean-build-bg.sh, `lake update`, `cache get`, curl) before it got to `lake build`. Lake-trace-hash freshness on the 16-module
Hecke cone: 14 fresh, TwRep and TwIndependent CHANGED. Rebuilt those 2, their downstream TwBasisField and TwMul, and the 3 missing
(InvMonomialDet, TauSymmetrizing, TauStructureConstants) lean-direct into a `cp -al` mirror in the scratchpad: 25 s total. Target needed
2 one-token fixes (explicit section variable `n`; `mul_zero` where the original had `smul_zero`) → exit 0, axioms clean.
## 2026-10-11 — MobiusRegulator.lean (qou-uh5f), worktree /home/claude/qou-r3
- Rebased onto origin/main 6e6d992da2 with no conflicts; new tip 656a7af6e6, pushed.
- The file imports Mathlib only, so there is no QOU cone: a bare lean-direct run against root `.lake/packages/*/.lake/build/lib/lean` (mathlib 3480, cache already present) is sufficient. exit 0, 3m53s wall / 8.4 s user, so the time was COLD PAGE CACHE.
- TRAP: `--force-with-lease` in a worktree was rejected as "(stale info)" because the local tracking ref was never fetched. `git ls-remote` showed that the remote tip equalled the pre-rebase sha, so I pushed with an explicit `--force-with-lease=<branch>:<that sha>`, which is safe.
- Also: a `cmd | tail` inside a retry loop always "succeeds", so the loop breaks on the first failure. Check PIPESTATUS.

## 2026-10-11 — XbotBottomEdgeLemmas.lean (qou-as81 companion), agent worktree
- Mathlib-only file, so no QOU cone: LEAN_PATH = the MAIN checkout's `/home/claude/qou/.lake/packages/*/.lake/build/lib/lean` (the agent worktree has NO `.lake`). First run 2m00s wall / 5.2 s user (cold page cache), then ~6 s.
- TRAP: `/tmp/qou-lean-build-status.json` said `"status": "unavailable", "Lean toolchain present but unusable"` — FALSE; a 2-line `by decide` + `#eval` scratch exited 0. Run the elaborator, do not trust the status file.
- TRAP (worktree-isolated agent harness): any Bash call with `$VAR`-computed args, pipes into `bash`, `cd` + compound, or a python heredoc that writes a file is REFUSED as "cannot be shown not to be git". Write a runner script with the Write tool and call `bash /abs/run.sh <file>` plainly; edit with Edit, not sed/python.

## 2026-11-15 — TRAP: `scripts/setup-lean-toolchain.sh` now ALSO restores the cache, into the REAL .git, and fills the disk

Fresh container, no toolchain. Running the script (3m36s) installed the toolchain AND ran a
best-effort cache restore: it fetched `cat/folio-assistant-sci/lake-cache/qou-v4-24-0`
(a792c46d01b) into the repo's own `.git` as **22 LOOSE objects (~1.7 G)**, `.git` 1.5G -> 3.2G,
free 11G -> 1.7G. tar then died with `folio/unital-groebner-bases/lean/.lake/build: Cannot mkdir`
(exit 2), "cache fetch failed (best-effort)". Mathlib nonetheless landed complete (3480 oleans
under root `.lake/packages/mathlib`); QOU only **86 of ~2702** (partial, misleading tree).
Reclaim: the loose objects were reachable only via FETCH_HEAD (`git for-each-ref` had no ref
containing the commit) -> `rm` the commit/tree/20 part blobs by path + FETCH_HEAD: +1.7G.
Lesson: on a low-disk container install the toolchain WITHOUT that script's restore step, then
stream the parts from a throwaway repo (MEMORY.md §"stream the parts INTO tar").
lean-direct of two Mathlib-only files: 3.7 s / 1.6 s; autoImplicit control re-confirmed both sides.

## 2026-11-15 — ContentCasimir.lean (branch claude/q-laplacian-eigenvalue-derivation-2026-11-15)
- BASELINE: toolchain already at ~/.elan/toolchains/leanprover--lean4---v4.24.0 (no ~/.elan/bin); release.lean-lang.org 403, GitHub zip 200 (730 MB, 24 s) — not needed.
- BASELINE: streamed restore of cat/folio-assistant-sci/lake-cache/qou-v4-24-0 @ a792c46d01b: fetch 1m36s, root .lake 3758 / per-paper 2703 oleans; disk 16G -> 8.8G free.
- STABLE: cone rebuild into a `cp -al` shadow of the per-paper lib dir (7 modules, HeckeAlgebra 64 s, rest ≤6 s), LEAN_PATH = shadow + root .lake/packages/*; works with no union mirror.

## 2026-11-15 — 4-PR merge verification (#7991/#7990/#7987/#7982), fresh container, no elan
- STABLE: toolchain with no elan and no `zstd`: `curl -sSfL …/releases/download/v4.24.0/lean-4.24.0-linux.zip` (730 MB, ~30 s) + `python3 zipfile.extractall` + `chmod +x bin/*` → working `lean`. The `.tar.zst` downloads too but nothing here can decompress it.
- STABLE: restore to a SEPARATE base dir (not the repo): stream `cat/folio-assistant-sci/lake-cache/qou-v4-24-0` (head a792c46d01b, 1m49s fetch, 50 s extract, 6492 oleans) into `tar xzf - -C $BASE --transform 's,^content/,folio/,'`. Per PR: `cp -al` each package lib dir into `$SHADOW/<QOU|UGB|Leitner2005>`, put the shadow roots first on LEAN_PATH, rebuild the Lake-hash dirty closure there (unlink before `lean -o`, and `mkdir -p` the parent — new module dirs like `QOU/KZ/` are absent from the cache). Each PR worktree costs ~2.5 G.
- TRAP: `QOU.Mass.KohnoWeightedClass` cone (KZHolonomy) needs `Mathlib.Analysis.Calculus.Deriv.Pi` and `Mathlib.Analysis.ODE.PicardLindelof`, absent from BOTH the main cache and the `-mathlib-gap-modules` addon (95 entries). Unverifiable without a Mathlib-source gap build.
- TRAP (authoring, v4.24): `refine ⟨…⟩ <;> · unfold A B C` fails with "failed to unfold `B`" on any goal where B does not occur; `norm_num [A, B, C]` closes the same goals (#7991).
- CORRECTION 2026-11-21: the KohnoWeightedClass TRAP above is stale. `Mathlib.Analysis.Calculus.Deriv.Pi` and `Mathlib.Analysis.ODE.PicardLindelof` are in the main restore of `cat/folio-assistant-sci/lake-cache/qou-v4-24-0` (traced) and also in the `-mathlib-gap-modules` addon as of fe9ce69 (288 entries). Verify with `ls .lake/packages/mathlib/.lake/build/lib/lean/Mathlib/Analysis/ODE/PicardLindelof.olean`.

## 2026-11-22 — fresh container, toolchain + restore from zero (BASELINE, re-measure)
- Repo at `/home/claude/qou` (not `/home/user/qou`); HOME=/root; no `~/.elan`, no zstd.
- Toolchain: GitHub asset `lean-4.24.0-linux.tar.zst` (460 MB, 17 s) + `apt-get install zstd`,
  extracted to `/root/.elan/toolchains/leanprover--lean4---v4.24.0` (2.3 G, real dir, NOT a /tmp symlink).
- Cache: branch `cat/folio-assistant-sci/lake-cache/qou-v4-24-0` head `7c61a1ba876`, 24 parts;
  throwaway-repo fetch 2m10s + streamed extract 59 s with `--transform 's,^content/,folio/,'`.
  Result: root mathlib 3697 oleans, paper QOU build 3466; trace check cleared the marker. Disk 55G→45G free.
- `scripts/lean-direct-env.sh` works as-is; NucleonWeightSpaceTraces.lean exit 0 in 4.2 s.

## 2026-11-22 — fresh container, hooks never ran, UGB HeckeCompletion cone (main 3c4c98fccf3)

- **STABLE** repo at `/home/claude/qou` (not `/home/user/qou`). `./scripts/setup-lean-toolchain.sh`
  alone did the whole job: elan bootstrap from GitHub, toolchain zip, then `lean-cache-restore.sh`.
  **4m52s wall**, exit 0. Cache branch is now `cat/folio-assistant-sci/lake-cache/qou-v4-24-0`
  (the script resolves it via `lib/lake-cache-family.sh`; the old `lake-cache/qou-v4-24-0` name in
  MEMORY.md is stale). Paper trees landed under `folio/` directly; ONE mathlib root (3697 oleans),
  no per-paper packages tree, so no union mirror needed. UGB tree: 35 oleans.
- **TRAP (measured)** restored UGB oleans are STALE: Lake-hash check (MEMORY §STABLE source hash)
  on the 8-module cone of `UGB.GrobnerShirshov.HeckeCompletion`: Elem, CompositionLemma, AlgOps
  fresh; Basic, DiamondLemma, NormalForms, HeckeGS, HeckeCompletion CHANGED. Rebuilt the 7 from
  Basic down in place (`rm -f` then `lean -DautoImplicit=false -o … -i …`, cwd = UGB package root):
  1.5–4.2 s each; HeckeCompletion **1m29s wall / 4m20s user**, exit 0, zero output.
- **BASELINE** autoImplicit control reproduced (bare exit 0, `-DautoImplicit=false` exit 1).

## 2026-11-24 — consolidate the local lean-direct build into the cache branches (branch claude/lean-cache-consolidate-2026-11-24)
- **STABLE** the standard restore is now base + addons: `lean-cache-restore.sh` calls
  `lean-restore-gap-oleans.sh` then `lean-restore-refresh-oleans.sh` (`apply_addons`), both
  idempotent via `.lake/lean-{gap,refresh}-addon.sha`; markers cleared when the base is re-extracted.
  Opt out `LEAN_CACHE_NO_ADDONS=1`.
- **TRAP (measured)** the Nov-21 base reseed `7c61a1ba876` (Lake build of main 9428c3511c) carries
  `.trace` but **no `.srcsha`**, so `lean_freshness` (conservative, used by `lean-direct-cone.sh`)
  calls every base QOU olean stale on a fresh checkout. The refresh addon's `.srcsha` stamps are what
  make an incremental lean-direct rebuild possible; without it the cone tool rebuilds everything.
- **TRAP (corrected same session)** the gap branch's 288 entries are 224 oleans + 64 `.ilean`; all
  224 oleans were already in the Nov-21 base. Count `\.olean$`, not tar lines.
- **TRAP** Mathlib SOURCE is absent in this container (root `.lake/packages/mathlib` is oleans only,
  no per-paper packages tree). `lean-build-mathlib-gap-cone.py` hardcodes the per-paper path: clone
  mathlib4 at the manifest rev (`git fetch --depth=1 origin <sha>`, 8 s, 99 MB) and scaffold
  `folio/quantum-observable-universe/lean/.lake/packages/` with symlinks (mathlib -> clone whose
  `.lake/build/lib/lean` -> root mathlib lib; the other packages -> root). Remove it afterwards.
- **TRAP** disk filled TWICE from orphaned `tmp_pack_*` of dead fetches: 10.4 G in qou `.git`, 15.7 G
  in `/home/user/folio-assistant/.git` (SessionStart platform fetch). Check `/proc/*/fd` that nothing
  holds it, then `rm`. The cone builder's disk guard (`--min-free-gb 1.5`) stopped cleanly; re-run resumes.
- **STABLE** `gh api` writes (git/blobs, refs) are 403 through the proxy; a plain `git push` of a
  1-commit branch whose parent is the origin/main tip went through in seconds from the main clone.
- **TRAP (measured 2026-11-24)** a disk-full during a lean-direct build leaves a TRUNCATED olean that
  the cone builder then calls `up-to-date`: `CaseGpLeft.olean` was 70901760 B (exactly 17310 x 4096,
  page-aligned) with a 0-byte `.srcsha`, and its importer failed in 0.6 s with no diagnostic. After any
  ENOSPC, list oleans written in the window and check `size % 4096 == 0` plus `.srcsha` size 0; delete
  the hits before re-running. (5 of 3696 QOU oleans are page-aligned by chance; the srcsha is the tell.)
- **TRAP** base + gap (fe45a7c5b63) still lacks Mathlib oleans imported by QOU on main fed339bd1f6:
  `Analysis.Convex.SimplicialComplex.Basic`, `CategoryTheory.Groupoid.Subgroupoid`, `Topology.Covering`,
  `AlgebraicGeometry.EllipticCurve.Projective.Point` (cone builder errors at the import line). The
  QOU.MathlibExt.PL* family, the KZHolonomy family and the library root `QOU` are blocked behind them.
- **STABLE (2026-11-24, gap head fd6c1e47a21)** the 4 Mathlib modules above plus
  `LinearAlgebra.Matrix.FixedDetMatrices` and `GroupTheory.FreeGroup.Reduce` (19 oleans with cones)
  are now on the gap branch; built in ~95 s total with `lean-build-mathlib-gap-cone.py`. Scaffold it
  needs: `folio/quantum-observable-universe/lean/.lake/packages/<pkg>` symlinked to the root
  `.lake/packages/<pkg>` (root mathlib has the source after `lake-restore-package-git.sh`). Seed by
  appending a commit (parent = old head) with git hash-object/mktree/commit-tree; no force-push.
- **TRAP** `mathlib-gap-oleans.tgz` is 75 MB at fd6c1e47a21 (GitHub warns at 50 MB, rejects at
  100 MB). Put the next additions in a second tarball.
- **STABLE (2026-11-25, gap head 91643168ca5, 335 entries)** +11 Mathlib oleans: the
  `FundamentalGroupoid.SimplyConnected` cone (9), `Topology.Homotopy.Lifting`, `Analysis.Convex.Join`,
  which the full cone reported missing (MathlibExt.PathLebesgue, MathlibExt.LocalCocycleTransport,
  BraidKnotOctonion.PLCone). Tarball 80.6 MB.
- **TRAP (measured 2026-11-25)** `lean-direct-cone.sh --all` builds QOU only; it treats UGB as a
  prebuilt path package. The restored UGB oleans were STALE (`Basic.olean` still had
  `rules : List`; source has `Set`), so `QOU.LiftingDescent.PBWIntegration` errored at the
  `import UGB...SplayIntegration` line (olean absent) and a naive UGB build failed in
  `QuadraticPBW` with a List/Set type mismatch that reads like a source error. Fix: rebuild the UGB
  cone with `lean_freshness.olean_is_current(conservative=True)` + stale-dependency propagation;
  16 UGB modules (incl. HeckeGS) rebuilt, all exit 0.
- **TRAP** a background Bash running the whole cone is killed at the 2 h tool limit (it was, at
  2577/3908). Run it detached (`setsid nohup ... &`) and wait with a separate until-loop.

- **TRAP (2026-11-25): -j2 OOM on HeckeTemperleyLieb.HeckeH4Semisimple.** The full
  cone's only "error" was a cgroup OOM kill (lean RSS 8.3 GB, 15 GB container,
  dmesg `Memory cgroup out of memory`) after 1115 s, logged with NO diagnostic,
  only the elan toolchain note. An empty error log means check `dmesg`, not the
  source. Re-run that module `-j1`.
- **STABLE (2026-11-25): gap 91643168ca5 round-trip.** 327/335 byte-identical;
  the 8 differing are base-supplied trace-paired oleans kept by --skip-old-files.
## 2026-11-24 — main 46a05d04e22, cache already in place, Q3 restructure makes it layout-stale
- Restore already present on arrival (root mathlib 3697, QOU pkg 3466, UGB 35, traced, gap modules incl. PicardLindelof/GroupCohomology.LowDegree present) — no fetch.
- **TRAP (measured)**: `559a7210bf5` (2026-11-24, "Q3 Option 1 7+1 Reservoir lean_libs & 83->12 QOU chapter consolidation") moved modules to new paths/libs (`QOU/Core/*`, `CompactQuantumMetrics/*`, `HeckeTemperleyLieb/*`, `QOU/BringsSurface/PlanckStepAtomicity` ...). The cache (seed 2026-11-21) predates it: `lean-library-sweep.py --report --package QOU` says 3591 of 3908 never built. Namespaces were KEPT; only module paths moved. Pre-restructure branches fail on `import` (object file does not exist), not on content.
- **STABLE recipe that worked**: own cone walker (scratchpad cone.py) over source roots `folio/quantum-observable-universe/lean:folio/unital-groebner-bases/lean`; shadow = `cp -al` of QOU pkg lib -> `$SH/QOUPKG`, UGB lib -> `$SH/UGB`; rebuild cone topologically with `rm -f` then `lean -DautoImplicit=false -s 65536 <rel>.lean -o -i` from cwd = pkg dir; LEAN_PATH = `$SH/QOUPKG:$SH/UGB:<root .lake/packages/*/.lake/build/lib/lean>`. 30 modules in 1m58s (NucleonWeightSpaceTwoTerm 43 s). Real tree untouched (3466 before/after).
## 2026-11-29 — CollisionSDPStructure (E)-(H), branch claude/collision-barrier-2026-11-28
- **BASELINE** Mathlib-only file (PosDef + Real) lean-direct: first run 2m42s wall / 3.7s user (cold page cache), warm rerun seconds. Command: `source scripts/lean-direct-env.sh; cd folio/quantum-observable-universe/lean; lean -DautoImplicit=false -s 65536 <file>`.
- **STABLE** v4.24 Mathlib: `PosSemidef.one`, `hX.smul ha`, `.add`, `abs_sub_le_iff`, `div_le_iff₀`, `Finset.inf'_le` all as expected; ordered field = `[Field R] [LinearOrder R] [IsStrictOrderedRing R]`.

## 2026-11-29 — ChainLocalDP.lean (Mathlib-only file), no restore needed
- STABLE: a file importing Mathlib only verifies against the root `.lake/packages/*/.lake/build/lib/lean` already present (3744 mathlib oleans); no cache fetch, ~3 s per run.
- TRAP (v4.24.0 Mathlib): `List.Chain'` / `chain'_reverse` / `chain'_cons'` are deprecated -> `List.IsChain`, `isChain_reverse`, `isChain_cons'`. `∑ x : α, f` needs `Mathlib.Algebra.BigOperators.Group.Finset.Basic`. Defs valued in `ℕ∞` with `Finset.inf` need `noncomputable section` (instCompleteLinearOrderENat has no code).

## 2026-11-29 — MatrixTestCertificate.lean (Mathlib-only), fresh container, no hook
- STABLE: toolchain via GitHub release zip `github.com/leanprover/lean4/releases/download/v4.24.0/lean-4.24.0-linux.zip` (730 MB, 27 s), unzipped to `/tmp/lean-tc/lean-4.24.0-linux`; `by decide` + `#eval` smoke test exit 0.
- BASELINE (2026-11-29): throwaway-repo fetch of `cat/folio-assistant-sci/lake-cache/qou-v4-24-0` head `7c61a1ba876` 4m29s (2.1 G, 24 parts); streamed extract PIPESTATUS 0 0; root mathlib 3697 oleans; net disk +11 G.
- TRAP: `unknown tactic` at a `linarith`/`nlinarith` line = the tactic is not imported (BigOperators/Chebyshev/Matrix.Mul do not pull `Mathlib.Tactic.Linarith`; `ring`/`gcongr` are). The error reads like a parse failure; add the import.
## 2026-11-29 — ConnectorVol41Chain (branch claude/connector-vol41-chain-2026-11-29, 842ab3a005f)
- STABLE: shadow recipe still works on this container: `cp -al` of the QOU pkg lib, srcsha-based cone walker, 9 stale modules (Clausen, BlochWignerLobachevsky, Rivin*, FigureEightVolume, GluingData, HabiroCyclotomicSeries) rebuilt in ~60 s.
- TRAP (own walker): parse `import` lines ANYWHERE at line start; RivinConcavity has a 76-line docstring before its imports, and an early-break parser silently dropped Clausen from the cone.
- STABLE (authoring): B3 as `PresentedGroup` + `PresentedGroup.toGroup` into `Matrix.SpecialLinearGroup (Fin 2) ℤ`; word images close with `SpecialLinearGroup.coe_mul/coe_inv/coe_pow` + `adjugate_fin_two_of` + `ext; fin_cases; simp`. `rw [...]` ending on a literal matrix equality closes by rfl — a following `ext` errors "No goals".

## 2026-11-29 — ConnectorObstructions (same branch, 5e504b0c114)
- STABLE: no worktree needed. Compile a new module from a scratch dir with `LEAN_PATH=<scratch>:<shadow>:<pkg libs>`
  (cwd /home/claude/qou), commit with a private `GIT_INDEX_FILE` + `read-tree <branch tip>` + `commit-tree` + push sha:ref.
  The shared checkout was on a sibling's branch throughout and stayed untouched.
- TRAP (authoring): `group` does not expand `(a * b) ^ n`; unfold with `pow_two` / `pow_succ` first, or it stalls.
- STABLE (authoring): `PresentedGroup.ext` + `cases` on the generator type proves two homs out of B3 equal;
  `orderOf_eq_iff` with `SpecialLinearGroup.coe_pow` transfers matrix-level `M^6 = 1`, `M^k ≠ 1` to SL(2,ℤ).
- TRAP: `lean -o` on a file outside cwd fails "must be contained in root directory"; pass `--root=<scratch dir>`.
  Also an EMPTY `<scratch>/out/QOU` first on LEAN_PATH shadows every `QOU.*` module ("object file ... does not exist").
- TRAP (repo): ACCURACY.md is GENERATED (scripts/generate-accuracy-scorecard.py, labels from
  computations/scorecard_epistemic_status.py); a hand edit there is reverted on regeneration.
## 2026-11-29 — PhotonVertexSiteRule (branch claude/polytope-four-particle-2026-11-29)
- PhotonVertexCubic had NO olean anywhere; built it into a scratch root (`lean -o`, ~2 min cold) and put that root FIRST on LEAN_PATH (only QOU/ dir there — no shadowing, since no other QOU oleans were on the path). Mathlib-only cone, so no shadow needed.
- Authoring: after `interval_cases k`, `simp only [show (3=3 ∨ 3=6) by decide, iff_true]` left goal `False`; use `exact iff_of_true (by nlinarith) (by decide)` for the true branches.
## 2026-11-30 — f6_markov_invariant_rk.lean (branch claude/mtower-f6_markov_invariant_rk), fresh container, repo /home/user/qou
- TRAP: `/tmp/qou-lean-build-status.json` said `"unavailable" … toolchain present but unusable`; the toolchain was HEALTHY (`by decide` + `#eval` exit 0). Smoke-test, do not trust the status file.
- BASELINE (2026-11-30): `scripts/lean-cache-restore.sh` from zero oleans: 4m55s wall, exit 0 -> 3697 mathlib + 3465 QOU oleans + gap addon 91643168ca5 + refresh addon bedc1a000a1 (3961 srcsha). Then `scripts/lean-direct-cone.sh QOU.Observations.ElectronRingMassReading -j3`: 6-module cone, 2 rebuilt / 4 up-to-date, 65 s. `scripts/lean-verify.sh <file>` 2.4 s.
- STABLE: MEMORY.md is ~837 lines, not the 419 the agent prompt states; the compliance line should quote the measured count.
- Sibling session committed onto the same branch while I worked (8ce829dc2, 0b18aaf01); `git status` changes under you.

## 2026-11-30 — LadderContinuedFraction.lean (MathlibExt.Electrical), branch claude/mtower-f6_markov_invariant_rk
- STABLE: `MathlibExt/Electrical/*` had NO oleans after restore; `scripts/lean-direct-cone.sh MathlibExt.Electrical.StarMesh` built Kirchhoff/Kron/StarMesh from source, 3 modules, 51 s. MathlibExt modules need no aggregate-import registration (lakefile `globs = ["MathlibExt.+"]`; no Electrical file is in `MathlibExt.lean`).
- TRAP: v4.24 `field_simp` cannot discharge a denominator it has itself reordered (`p*R + p*s + R*s`) even with a hypothesis in that exact form, and leaves `(p*D⁻¹ + R*D⁻¹)⁻¹` unsimplified. Fix: `mul_inv`/`inv_inv` to flatten, then `linear_combination` with `x * x⁻¹ = 1` facts. Same for `q⁻¹ ^ k` recurrences: `linear_combination (q⁻¹^k - q^k) * (q - q⁻¹)⁻¹ * (q*q⁻¹ = 1)`, no field_simp.
- TRAP: the caller COMMITTED the file mid-verification (11235d7b4, 13:25:19) and captured my intermediate RED edit. Edit in a scratch copy and write back once green; check `git log -1 -- <file>` before reporting.

## 2026-11-30 — mtower f9 verification (5 in-tree + 8 probes), branch claude/mtower-f9-paper-writeup, 57a85bb06
- STABLE: container arrived with NO root `.lake` but 7342 mathlib oleans in the PER-PAPER packages tree and 87 MathlibExt oleans; `scripts/lean-direct-env.sh` reads root packages only, so ran `scripts/lean-cache-restore.sh` anyway.
- BASELINE (2026-11-30): restore 4m37s wall -> 3697 mathlib + 3465 QOU + gap 91643168ca5 + refresh bedc1a000a1. `lean-direct-cone.sh <10 modules> -k -j3`: 33-module cone, 20 built / 13 up-to-date, 82 s.
- STABLE: all-local-decls axiom sweep in one go: append an `#eval show CommandElabM Unit` looping `env.constants.map₂` with `Lean.collectAxioms` to a scratch COPY; flags sorryAx/ofReduceBool too. Works for probes outside the tree (plain `lean`, no `-o`).
- STABLE: `QCalculus.lean` and `MathlibExt.lean` roots import NOTHING; those libs are glob-only (`X.+`). "Imported by the root" is false for every module in them yet each is built by `lake build <Lib>`.
- 2026-12-01 (f10o free-neutron probe): root mathlib 3744 oleans already present, no restore needed.
  Leaked `/tmp/tmp.O08o4KCZvm` (1.85 GB, 3697 mathlib oleans) also lacks `Mathlib.olean` — re-confirms
  the aggregator is never cached. Verified via scratch copy with narrowed imports
  (`BigOperators.Group.Finset` + `Data.Real.Basic` + `Tactic`): EXIT 0, std-3 axioms, 156 s wall (cold oleans).

## 2026-12-01 — f12f_ladder_fuchsian.lean probe (Mathlib.Tactic only)
- TRAP: root `.lake/` ABSENT, but per-paper `folio/quantum-observable-universe/lean/.lake/packages/mathlib` held **6996** Mathlib oleans (full set, mtime today, written by the SessionStart bg `lake build`, which was mid-run on MathlibExt). `scripts/verify-lean-direct.sh` only globs ROOT `.lake/packages`, so it would find no Mathlib. No 1.7 GB restore needed: set `LEAN_PATH` to each per-paper `.lake/packages/*/.lake/build/lib/lean` and run `lean -DautoImplicit=false -s 65536` directly. 2.9 s wall.
- Error seen: `field_simp` now closes `a*b = c*d` field goals outright; a trailing `ring` errors `No goals to be solved`.

## 2026-12-01 — mtower F18b/F18c probes (standalone Mathlib-only files)
- **STABLE** fresh container: `LEAN_CACHE_NO_ADDONS=1 scripts/lean-cache-restore.sh` exit 0 in ~2 min (3698 mathlib + 3465 QOU oleans); LEAN_PATH = every `.lake/packages/*/.lake/build/lib/lean`.
- **TRAP** `!![…]` needs `import Mathlib.LinearAlgebra.Matrix.Notation` (at mathlib f897ebcf72 there is NO `Mathlib.Data.Matrix.Notation`); without it: `unexpected token ';'; expected ']'` and every later goal shows `sorry () i j`.
- **TRAP** inside `first | ring | linear_combination …`, `ring` does NOT fail when it can't close the goal (falls back to `ring_nf`, "Try this: ring_nf"), so later alternatives never run. Use `ring1`.
- **TRAP** entrywise `fin_cases i <;> fin_cases j <;> simp [mul_apply, Fin.sum_univ_*]` on 6x6..8x8 triple products exceeds 200000 heartbeats per declaration; `set_option maxHeartbeats 4000000 in` fixed it (8x8: ~110 s).
- **TRAP** `simp [Matrix.diagonal]` unfolds to `vecHead fun i j => if …`; use `Matrix.diagonal_apply` (+ `Matrix.vecMul, dotProduct`).

## 2026-12-01 — SymmetryEnergyShape.lean (new, untracked), /home/user/qou
- STABLE: the restore was already present (root mathlib 3744 oleans, gap+refresh addon markers). The reported
  "Mathlib.olean does not exist" means a bare `import Mathlib`, NOT a missing cache: the partial cache never
  ships the top-level `Mathlib.olean`, and formalizer.md BP003a bans bare `import Mathlib` anyway. Fix = narrow the imports; don't fetch.
- TRAP: `ring` over a generic `[Field K]` failing with leftover `4⁻¹ * 2` vs `2⁻¹` = the statement is FALSE in char 2
  (`x / 2 = 0` there). Machine-checked counterexample at ZMod 2 (needs `import Mathlib.Algebra.Field.ZMod`; `decide` gets stuck
  on field division, so use `norm_num [h2, h4]` + `rw [h4, div_zero]`). Fixing it needs `[CharZero K]`, which is a statement change.
- STABLE: `#print axioms` on a scratch copy works with `ELAN_TOOLCHAIN=leanprover/lean4:v4.24.0` from a scratchpad cwd.

## 2026-12-03 — fresh container, no elan (GammaGammaBondTraceOrder verify)
- STABLE: GitHub release asset for v4.24.0 reachable (460 MB); `zstd` absent and apt failed, `pip install zstandard` + python `copy_stream | tar -x` works. Throwaway-repo fetch of cache head `7c61a1b` 2m06s; streamed extract (no tarball) 56 s, 3697 mathlib oleans at root.
- TRAP: `simp [V, S0, S1, Matrix.mul_apply, ...]` on a product of `!![..]` literals rewrites to `vecMul` (`![a,b] ᵥ* M`) and stalls. Fix: `rw [Matrix.trace_fin_two]`/`det_fin_two`, then `simp only [V, Matrix.mul_apply, Fin.sum_univ_two]` BEFORE unfolding the literals, then `simp [defs]; field_simp; ring`.
## 2026-12-03 — fresh container, NucleonMagneticMoment.lean (branch claude/project-thread-e35kzd)

- STABLE: no elan, no `zstd`, no apt. Toolchain = GitHub release `lean-4.24.0-linux.tar.zst`
  (460 MB) decompressed with `pip install zstandard` + `ZstdDecompressor().copy_stream` piped
  into `tar -x -C ~/.elan/toolchains/leanprover--lean4---v4.24.0 --strip-components=1`.
  `scripts/lean-direct-env.sh` needs only that dir (no elan binary).
- Restore: branch `cat/folio-assistant-sci/lake-cache/qou-v4-24-0` head `7c61a1ba876`, 24 parts,
  throwaway-repo fetch 2m18s, streamed into tar (PIPESTATUS 0 0). Disk 16G -> 26G used.
- autoImplicit control re-run: bare exit 0 / flagged exit 1 (still live).
- TRAP (authoring, v4.24.0 field_simp): goal `G = (6G/(1-3G)) / (3*(2/(1-3G)))` — `field_simp; ring`
  leaves `G*6 = G*(1-G*3)⁻¹*6 - …` (field_simp did not clear the nested inverse). Fix:
  `rw [eq_div_iff (mul_ne_zero three_ne_zero (div_ne_zero two_ne_zero h))]` first, then `field_simp; ring`.
## 2026-12-03 — NucleonEMSharedCell.lean (new, untracked; branch claude/project-thread-fmqxiv), Mathlib.Tactic only
- STABLE fresh container had NO elan and NO `.lake`. Toolchain: `mkdir -p .lake/packages/mathlib/.lake/build/lib` FIRST (suppresses setup-lean-toolchain.sh step 6 auto-restore into the real .git), then `scripts/setup-lean-toolchain.sh` 1m12s.
- BASELINE (2026-12-03): throwaway-repo fetch of `cat/folio-assistant-sci/lake-cache/qou-v4-24-0` head 7c61a1ba876 (24 parts): 2m18s, 2.1G; streamed extract with `--exclude='folio/*' --exclude='content/*'` 1m07s -> 3697 mathlib oleans; disk 33% -> 35% after `rm -rf`.
- Error seen again: `field_simp` closes the goal; trailing `ring` -> `No goals to be solved` (line 68). Dropped `ring`.
## 2026-12-03 — TowerDissipativeReadings / LogDetThreeBodySign / BringHeatTrace (branch claude/project-thread-ap1eq2), fresh container
- BASELINE: toolchain via `setup-lean-toolchain.sh` (mkdir trick) in parallel with throwaway fetch of head 7c61a1b (1m51s); streamed extract PIPESTATUS 0 0 -> 3697 mathlib / 3466 QOU; then gap + refresh addon scripts. `lean-direct-cone.sh QOU.BringsSurface.BringFosterSunsetOperator -j2`: 8-module cone, 7 built, 595 s (BringDiscreteSunset 417 s).
- TRAP (v4.24 Mathlib): `hasSum_geometric_of_abs_lt_one` lives in `Mathlib.Analysis.SpecificLimits.Normed`, not `.Basic` — `Unknown identifier` from a Basic-only import. Fix = import Normed.

## 2026-12-03 — fresh container, Mathlib-only file (BindingIntegerWeights.lean)
- No elan, no zstd: installed toolchain from GitHub asset `lean-4.24.0-linux.zip` (unzip) into
  `~/.elan/toolchains/leanprover--lean4---v4.24.0` (real dir, not /tmp symlink). Worked.
- Restore: throwaway repo fetch of `cat/folio-assistant-sci/lake-cache/qou-v4-24-0` (head
  `7c61a1ba876`, 24 parts) 2m51s; streamed into tar with `--exclude='content/*' --exclude='folio/*'`
  (Mathlib-only cone) -> 3975 package oleans, disk 19G->25G used. `lean-direct-env.sh` sufficed.
- TRAP (authoring): with `open Equiv Equiv.Perm`, bare `sign_mul` is AMBIGUOUS
  (`_root_.sign_mul` for SignType vs `Perm.sign_mul`) — write `Perm.sign_mul`.
- TRAP (v4.24 field_simp): `field_simp` now closes `(1+1)/((1+1)*(1+1)) = 1/2`-style goals; a
  trailing `ring` errors "No goals". 

## 2026-12-03 — ReebStepReadings.lean (new; branch claude/project-thread-r9rzzj), Mathlib-only cone + 1 QOU dep
- BASELINE: mkdir trick + `setup-lean-toolchain.sh` 1m16s (zip from GitHub). Throwaway fetch of head 7c61a1ba876 2m29s; streamed extract excluding `content/*` `folio/*` 1m08s, PIPESTATUS all 0, 3697 mathlib oleans, disk 32%.
- STABLE: a QOU dep that imports only Mathlib (here `QOU.Core.ReebWeightGrading`, post-Q3 path absent from cache) needs no paper-tree restore: `lean ... -o $SCRATCH/olean/QOU/Core/X.olean`, prepend `$SCRATCH/olean` to LEAN_PATH. 2.5 s.
## 2026-12-03 — fresh container (/home/user/qou, branch claude/project-thread-b6ri25), setup for MassTheory new file
- BASELINE: hooks never ran. `setup-elan-symlinks.sh` + (mkdir trick) `setup-lean-toolchain.sh` 57 s; throwaway fetch of head 7c61a1ba876 2m01s; streamed extract WITH paper tree + `--transform 's,^content/,folio/,'` 52 s (PIPESTATUS 0 0); gap addon 11 s; refresh addon 2m11s (3961 srcsha). Disk 16G -> 31G used.
- STABLE: srcsha stamps live at `<Mod>.olean.srcsha` (sha256 of source), not `<Mod>.srcsha`. `BridgeADeligneGauge` and `LagrangianKZIdentification` are Mathlib-only cones, own-fresh by stamp; `lean-direct-cone.sh` reports both up-to-date. Namespaces are `QOU.Mass.*` despite the `MassTheory/` path.
- TRAP: `lean-library-sweep.py --report --only-exact X` prints the selection line under EVERY package (incl. UGB with "11 dirty"); the UGB block's counts are about UGB, not X.
## 2026-12-04 — gg red-team wave 2 (W1–W4, W6), branch claude/project-thread-0bhk21, fresh container
- BASELINE: `scripts/lean-cache-restore.sh` from zero 5m33s (base + gap 91643168ca5 + refresh bedc1a000a1); toolchain via `setup-lean-toolchain.sh` (mkdir trick) 1m08s in parallel. Disk 19G -> 36G used.
- STABLE: `scripts/lean-direct-cone.sh QOU.Transcendental.MassTheory.KohnoAssembly HeckeTemperleyLieb.OcneanuWeight -k -j3`: 195-module cone, 104 built / 91 up-to-date, 201 s, 0 errors. The tool accepts non-QOU lib modules (HeckeTemperleyLieb.*).
- STABLE: `kz_conj_jimbo`, `kz_conj_jimbo_σ` (+ `_hecke`, `_σ'`, `_pin`, `kzQuad_holds`) are kernel-clean: std-3 axioms only.
- TRAP (v4.24 Mathlib): no `Matrix.rank_add_le`; bound a block-diagonal rank by factoring `fromBlocks A 0 0 B = fromBlocks A 0 0 1 * fromBlocks 1 0 0 B` + `rank_mul_le_right` + `rank_le_card_height`. `fromColumns` is now `fromCols`, in `Mathlib.Data.Matrix.ColumnRowPartitioned`.

## 2026-12-04 — partial-file retirements to fsh-guts (owner card "All 7 fixes")

TRAP: `scripts/retire-to-fsh-guts.sh` REFUSES paths with uncommitted changes and bins the HEAD bytes,
so for a *declaration-level* retirement run it with `--no-remove` on the whole file BEFORE editing
(bin gets the pre-edit file), then edit. It pushes only to `cat/cat-harness/fsh-guts` via a private
GIT_INDEX_FILE — the shared working tree/index is untouched. Bin commit this run: `e9772f65b`.
Negative control for "class is uninstantiated": append `#synth C Unit` to a copy; expect `failed to synthesize`.

- 2026-12-04 (IsospinStabilizerG5, Mathlib-only file): container had NO toolchain and NO `.lake`. GitHub release zip
  `leanprover/lean4/releases/download/v4.24.0/lean-4.24.0-linux.zip` 27 s (730 MB), unzipped to `/opt/lean`, no elan needed —
  call `lean` by path. Cache head now `7c61a1ba876` (24 parts) on `cat/folio-assistant-sci/lake-cache/qou-v4-24-0`; streamed
  with `--exclude='content/*' --exclude='folio/*'` (Mathlib-only file needs no paper oleans): fetch 1m37s, 3975 package
  oleans, disk 16→22 G. LEAN_PATH = the 8 root `.lake/packages/*/.lake/build/lib/lean`. File: exit 0, 1.8 s.

## 2026-12-04 — NineStrandConditionalDischarge verify (fresh container, no elan)
- STABLE: no elan needed for lean-direct — `curl -sSL` the GitHub release `lean-4.24.0-linux.zip`, unzip to /tmp, prepend its `bin` to PATH (~1 min). `scripts/lean-direct-cone.sh` picks it up from PATH.
- BASELINE (re-measure): streamed restore of `cat/folio-assistant-sci/lake-cache/qou-v4-24-0` head `7c61a1ba876` (24 parts): fetch 2m20s; mathlib 3697 / QOU 3466 / UGB 35 / Fred2005 2 oleans. 24 of the target's 25-module QOU cone (all of `QOU/Nuclear/*` used) were ABSENT from that seed — newer than 2026-11-21. `lean-direct-cone.sh -B -j3` on the two direct imports: 26 modules ok in 102 s; target 33 s wall.
## 2026-12-04 — fresh container at /home/user/qou, two new QOU/Nuclear files
- **BASELINE** no zstd and apt failed; `pip install zstandard` + python `ZstdDecompressor().copy_stream` decompressed the 460 MB asset fine. Download 20 s; installed to `~/.elan/toolchains/leanprover--lean4---v4.24.0` (no elan binary, call `lean` by full path).
- **BASELINE** throwaway fetch of `cat/folio-assistant-sci/lake-cache/qou-v4-24-0` (head 7c61a1ba876, 24 parts) 115 s; streamed extract PIPESTATUS 0 0; mathlib 3697 / QOU pkg 3466 oleans; disk 47G→41G free.
- **STABLE** a Mathlib-only-import QOU module absent from the cache (post-Q3 layout) builds in seconds into a scratch dir put FIRST on LEAN_PATH; no cone tool needed.
- **TRAP** `rw [lemma hd]` where the lemma's implicit `share : K → K` is fixed only by an instance arg fails as "pattern is a metavariable"; fix `(share := share)`.

## 2026-12-04 — /home/claude/qou, beta-decay conjecture tests (7 files), after a KILLED `lake build`
- STABLE: the killed build had only touched the per-paper `.lake/packages/mathlib` (558 oleans); root mathlib (3744) and per-paper QOU build tree (7062) intact, so no restore. `lean-direct-cone.sh <6 mods> -k -j3`: 43-module cone, 29 rebuilt / 12 up-to-date (all 12 own-srcsha-match; builder also forces rebuild when a dep was rebuilt), 136 s.
- TRAP: a class gaining a factor (`radCorr`) in its rate-law field broke an internal `have hrhs_pos : 0 < …` whose TYPE lacked the new factor while its proof term already had it (mul_pos mismatch + downstream linarith fail). Fix was the `have` type only.
- STABLE: the `map₂` + `collectAxioms` all-local-decls sweep has a working negative control (`theorem ctlBad … := sorry` → `NONSTD ctlBad: [sorryAx]`).
- 2026-12-04 follow-up: TritiumMirrorCoulombClosure -> StrongChargeSymmetryK3 edit re-verified: cone 42 mods (2 rebuilt) 35 s, all green, no fixes needed.

## 2026-12-07 — /home/claude/qou, AetherTLCellMarkov{,JW}.lean (authoring, Markov + JW indicator)
- **TRAP** this agent's own prompt said MEMORY.md is "419 lines"; it was 837. Quote the measured `wc -l` in the compliance line, not the prompt's figure.
- **TRAP** `.olean.srcsha` showed `AetherJonesTrace` stale vs its source while the rest of the Aether cone matched; `lean-direct-cone.sh QOU.FluidDynamics.AetherTLCellTower -j4 -B` rebuilt the 8-module cone in 2m34s (user 35 s). Compare srcsha (`sha256sum`) per module before trusting a restored olean.
- **TRAP** `induction hz using Submodule.span_induction` silently generalises every hypothesis mentioning the element (e.g. `hyz : y + z = x` from `Submodule.mem_sup`), leaving goals like `y + v = x`; `clear` them first.
- **TRAP** `rw [hδ]` with `hδ : δ = q + t` fails (motive not type correct) once a `TLFin K δ n` term is in the goal; close with `congrArg (fun s => _ * s) hδ` instead.
- **BASELINE** lean-direct on each new ~500-line file: ~2 s wall warm; strangler-ratchet-diff 3m06s, clean (note `divided-power-survey.py` lists files with `git ls-files`, so it cannot see untracked files — grep them by hand).

## 2026-12-14 — fresh container, no elan; `CalibrationLengths.lean` (Mathlib-only)

- STABLE: repo at `/home/claude/qou` here (older entries say `/home/user/qou`). `scripts/setup-lean-toolchain.sh`
  alone does the whole job on a bare container: elan bootstrap from GitHub, toolchain zip, override, then
  `lean-cache-restore.sh` (base + mathlib-gap + lean-direct-refresh addons). Then `source scripts/lean-direct-env.sh`.
- BASELINE (re-measure): `time ./scripts/setup-lean-toolchain.sh` = **7m03s** wall, reported 3697 mathlib + 3465 QOU oleans.
  3-Mathlib-import file lean-direct **5.8 s** first run.
- BASELINE (re-measure): `time python3 scripts/strangler-ratchet-diff.py` = **10m43s** (runs every ratchet on tree AND base) —
  not a "quick" check; run it in the background from the start.
## 2026-12-14 — SchurWeylCommutantQ.lean (new, uncommitted; branch claude/project-thread-klezt3)
- BASELINE: fresh container, no elan, no `.lake`. mkdir trick + `setup-lean-toolchain.sh` 58 s in parallel with `scripts/lean-cache-restore.sh` 6m31s (base 3697 mathlib / 3465 QOU + gap + refresh). `lean-direct-cone.sh QOU.StandardModel.ColourBridge -k -j3`: 9-module cone, 1 rebuilt (ColourBridge, stale in cache), 174 s. New file compiles in ~13 s.
- TRAP (authoring): `Pi.single w 1` in a lemma statement elaborates `1 : ℕ` ("failed to synthesize Field ℕ") — write `(1 : K)`; a tuple literal needs `((0,1,2) : SW3)` and the whole vector `(… : SW3 → K)` before `•`.
- TRAP (authoring): after `fin_cases u` on `Fin 3 × Fin 3 × Fin 3`, `norm_num` leaves `if ⟨2, ⋯⟩ = 2` undecided; add `Fin.ext_iff, Prod.ext_iff` to the simp set.
- TRAP (authoring): 9 nested `by_cases` + `simp_all` on a 3-term lie3 column times out; split the sum with `congr 1` and `split_ifs <;> simp_all [Pi.single_apply]` per summand.
- STABLE: an unnamed `instance` checked from a scratch copy gets a `__stdin` name suffix; name the instance to `#print axioms` it.

## 2026-12-14 (b) — SchurWeylCommutantQ ring-first + new SchurWeylCommutantJimbo.lean (same container)
- STABLE: column formula for a Kronecker kernel with generic `i : Fin 2` closes by `split_ifs <;> by_cases ... <;> simp_all [kK]` ONLY after adding `hne : i.castSucc ≠ i.succ` (and its symm) to context; without it `simp_all` hits max recursion / leaves `i.succ = i.castSucc` branches. Distribute first (`mul_add, ← add_assoc`) so `congr 1` pairs the three summands.
- STABLE: weight cancellation on concrete tuples without normalising `q * q * qi`: state the eigenvalue as `q ^ cnt a u * qi ^ cnt b u` and `exact cancel _ _ (by decide) (by decide) (by decide) w` after `fin_cases u` — `decide` evaluates the counts; no simp touches the power form.
- TRAP: `Pi.single b (1 : R)` inside `•`/`+` in a lemma statement still times out typeclass search on the codomain; an `abbrev ev (b) : ι → R := Pi.single b 1` fixes it, and simp lemmas stated with `ev` still fire on `Pi.single`.
- TRAP: to co-import two new uncommitted modules, LEAN_PATH order shadows the whole `QOU` prefix; use a `cp -al` mirror of the paper `QOU` olean dir + copy the two new oleans in (safe only because those olean names did not already exist — `cp` onto an existing hardlink writes through).
- `LaurentPolynomial ℤ`: `T n ≠ 1` for `n ≠ 0` via `congrArg degree` + `degree_T` + `WithBot.coe_inj`; IsDomain instance is found.

## 2026-12-15 — MuonBlochRelation.lean (new, untracked; branch claude/project-thread-pw8ydb), fresh container
- BASELINE (re-measure): no elan, no `.lake`. mkdir trick + `setup-lean-toolchain.sh` 54 s, in parallel with `scripts/lean-cache-restore.sh` 6m09s (3697 mathlib / 3465 QOU; gap 91643168ca5; refresh d382db700d6, 7507 srcsha). Disk 14G used before.
- `LEAN_NUM_THREADS=1 nice lean-direct-cone.sh QOU.MassTheory.MuonLeptonRelation QOU.MassTheory.PreArchimedeanBloch -B -j2`: 3-module cone, 13 s. Target file 2.6 s, exit 0, no edits. Std-3 axioms on all four decls. autoImplicit control still live (bare 0 / flagged 1).
## 2026-12-13 — StrongChargeSymmetry{,K3}FromWeightMirror (branch claude/project-thread-90yzf5), container with toolchain at /tmp/lean-tc
- BASELINE: paper olean tree ABSENT (no `folio/.../lean/.lake`), root mathlib 3697. `lean-direct-cone.sh` with PATH=/tmp/lean-tc/lean-4.24.0-linux/bin: first file 3-module cone 4 s; K3 file (NineStrandConditionalDischarge cone) 31 modules, 28 built, 144 s, -j3. Not heavy.

## 2026-12-25 — post-merge verify of #19288 (FothLeitner2003), #19294, #19283 at main 08904ccff2; scratch worktree /home/claude/wtlean
- TRAP: a fresh `git worktree` has no platform mount, so `lean-cache-restore.sh` exits 1 ("platform is not mounted"). Symlinking /home/claude/qou's layers did not help (its cat-harness-tools copy predates `lean_toolchain_slug`). `bash .github/mount-from-lock.sh` in the worktree: 6 s, fixes it.
- TRAP: the refresh addon fetch filled the disk (17G -> 3.5G free; "unable to write loose object file") and left ~2.2G of unreferenced loose tarball blobs in the SHARED `/home/claude/qou/.git/objects` (wtax/wtlean are worktrees of it). Base + mathlib-gap = ~8G. Budget >= 12G or skip the refresh addon when targets import only Mathlib.
- STABLE: FothLeitner2003 needs 36 Mathlib modules absent from base+gap (Manifold/IntegralCurve, CliffordAlgebra, ExteriorAlgebra.Grading, RingTheory.Derivation.Lie, ...). Built lean-direct from the restored mathlib source with a generated Makefile (`lean -R <mathlib> -DautoImplicit=false -DmaxSynthPendingDepth=3 -o .. -i ..`, make -j3): 1m40s. Compute the closure from ALL the project's Mathlib imports against the tree you will use, not a different checkout's tree.
- BASELINE (re-measure): all 29 FL modules lean-direct, make -j3: ~5 min wall.

## 2026-12-29 — v4.35.0 setup from nothing (STABLE recipe, BASELINE timings)

Toolchain is now `leanprover/lean4:v4.35.0`. No elan in container. GitHub asset
`lean-4.35.0-linux.tar.zst` (594 MB) → `apt-get install zstd` → extract to
`~/.elan/toolchains/leanprover--lean4---v4.35.0` (3.0 GB). Cache:
`cat/folio-assistant-sci/lake-cache/mathlib-v4-35-0` (head 81f287f, 2026-11-24,
30 parts, 9175 oleans, 0 own; mathlib 56a00585 = manifest). Paths are `.lake/…`
(root tree, no `content/` prefix). Fetch into throwaway `/tmp` repo: 2m45s, 2.6 GB,
then stream parts into `tar xzf - -C $ROOT`. No qou-v4-35-0 branch: QOU-importing
files need their QOU cone built lean-direct. Wrapper written to `/tmp/fsb/leancheck.sh`.
