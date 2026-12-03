# Constructive strata: the project axioms, local classical use, algebraic noncomputable defs, and choice in proofs

Beans `qou-zfhp`, `qou-4ljd`, `qou-8h7w`, `qou-b18u` (milestone `qou-ifwe`). Issue #10916.
Branch `claude/constructive-classical-axioms-2026-12-03`, cut from main `7d3442341`.

## 0. What was measured, and against what

Two different trees are involved. Say which one a number comes from.

- **Source.** Axiom declarations were found by grep over `folio/*/lean`, keeping only
  column-0 (and indented) `axiom <ident>` lines that are not inside a comment. The
  `#print axioms` results in §1 come from lean-direct
  (`lean -DautoImplicit=false -s 65536`) against oleans built **from current source**
  for the cone of each file (7 modules: `UGB.GrobnerShirshov.{Elem, Basic, DiamondLemma,
  CompositionLemma, NormalForms}`, `QOU.GrobnerShirshov.{Flatness, StrongMultiplicativity}`,
  and `QOU.Observations.B1HyperbolicRowsTheorem`).
- **Census.** §§2–4 come from `scripts/lean/axiom-strata` run over the restored
  olean cache (`lake-cache/qou-v4-24-0`, QOU oleans dated **2026-11-21**). That cache
  predates main's current module layout. In particular it has **no `QOU/GrobnerShirshov/`
  modules at all**, and `B1HyperbolicRowsTheorem` sits under `QOU/AppendixSurreals/`
  rather than `QOU/Observations/`. So the census counts are a census of the 2026-11-21
  build, the same population as the 2026-11-29 baseline, not of today's source. A
  census of today's source needs a reseeded cache; that is noted as open in §5.

## 1. `qou-zfhp`: the project axioms

### 1.1 The nine in the baseline: eight are gone

| # | Axiom (baseline name) | Status on main `7d3442341` |
|---|---|---|
| 1 | `HoefsmitMatrix_hecke_relation` | gone. `HeckeTemperleyLieb/HeckeAlgebra/Hoefsmit.lean` records that the `opaque HoefsmitMatrix` and both axioms were removed. |
| 2 | `HoefsmitMatrix_braid_relation` | gone (same file). |
| 3 | `heckeFormalGenerator_T_relation` | now a **theorem**, `QOU/BraidsAndKnots/Formal.lean:488`, stated over every `[CommRing R]`, with 0 axioms and 0 opaques by its own docstring. |
| 4 | `MarkovTrace_markov_axiom` | deleted 2026-11-23; `QOU/BraidsAndKnots/MarkovTrace.lean:220` and `HeckeTemperleyLieb/Common.lean:130` record why (bean `qou-ck1f`). |
| 5–7 | `IwahoriHeckeAlgebra.{bar_centralIdempotent_transpose, centralIdempotent_central, centralIdempotent_orthogonal}_axiom` | deleted with `centralIdempotent`, 2026-11-23. `HeckeTemperleyLieb/IwahoriHeckeAPI.lean:262` records that with the old `def` they forced every `e_λ = 0`. |
| 8 | `weierstrass_diff_eq_axiom` | gone from the library; only a reference in `QOU/InformationTheory/JetHorizon.lean:208` remains. |
| 9 | `b1_holds_at_row` | **live**, `QOU/Observations/B1HyperbolicRowsTheorem.lean:83`. |

### 1.2 Three axioms the census never saw

`QOU/GrobnerShirshov/StrongMultiplicativity.lean` declared `tensorOrder`,
`tensorRewritingSystem` and `tensor_gs_basis` (cited to Bokut–Chen 2014 §§2.1, 3). They
are not in the baseline because the cache the census reads has no `QOU/GrobnerShirshov`
oleans. Measured before any change:

```
'QOU.GrobnerShirshov.tensor_gs_basis' depends on axioms:
  [propext, Classical.choice, Quot.sound,
   QOU.GrobnerShirshov.tensorOrder, QOU.GrobnerShirshov.tensorRewritingSystem,
   QOU.GrobnerShirshov.tensor_gs_basis]
```

No declaration anywhere in the repository uses any of the three (grep over `folio/`,
`scripts/`, `docs/`; the only hits outside the file are dated audit documents).

They also assert nothing about the tensor product. `tensorOrder` and
`tensorRewritingSystem` are axiomatised **data** with no specifying property: the
docstring says the system carries `Σ₁`, `Σ₂` and the commutators `g₁g₂ = g₂g₁`, but no
axiom says so. So `tensor_gs_basis` says only that *some unspecified* rewriting system
on `G ⊕ G`, under *some unspecified* admissible order, is a Gröbner–Shirshov basis.
Nothing about `k⟨G⟩/(Σ) ⊗ k⟨G⟩/(Σ)` follows.

### 1.3 After this branch: the library declares no axiom

| Axiom | Change on this branch | Why |
|---|---|---|
| `b1_holds_at_row` | Demoted to `class B1PerRowConjecture : Prop` (one field, same type, no instance). `b1_hyperbolic_rows` now takes `[B1PerRowConjecture]`. | The content is unchanged; it moves from a global assumption to an explicit hypothesis of the one theorem that uses it (AGENTS.md §3b conditional-class pattern). Its only consumer is `b1_hyperbolic_rows` in the same file. |
| `tensorOrder`, `tensorRewritingSystem`, `tensor_gs_basis` | Removed, with a history note in the file giving the old statements and the reason. | Zero consumers, and no content about the tensor product (§1.2). A hypothesis class with the same three fields would carry no content either. |

Verification (lean-direct against current source, both files and their 7-module cone):
exit 0, no errors.

```
'QOU.AppendixSurreals.B1HyperbolicRowsTheorem.b1_hyperbolic_rows' depends on axioms:
  [propext, Classical.choice, Quot.sound]
'QOU.GrobnerShirshov.TensorGen' does not depend on any axioms
```

`b1_hyperbolic_rows` goes from stratum X to S2. Its choice comes from the
`open scoped Classical in` that the `Finset.filter` over the opaque predicate
`B1HoldsAt` needs. Since `B1HoldsAt` is opaque, there is no `Decidable` instance to
supply, so it stays in S2.

What a later grep will see: both files still contain the word `axiom` at the start of a
line, inside `/-! … -/` history blocks and fenced code. Those lines are comments.

### 1.4 Owner options

**Decision 1: `b1_holds_at_row`.**

- **A. Keep the conjecture class (this branch, recommended).** Costs one file. Risks
  nothing numeric: no consumer outside the file. Commits to the §3b pattern for this
  conjecture: anything that wants B1 at a row must carry `[B1PerRowConjecture]`.
- **B. Revert to the `axiom`.** Costs nothing. Keeps one declaration in stratum X, and
  the `project_axiom_dependents` ratchet then stays at 1 or more.
- **C. Delete it and `b1_hyperbolic_rows`.** As bean `qou-i6cn` notes, all three of
  `BlochSuslinRegulator`, `VanDerVeenVolumeConjecture` and `B1HoldsAt` are `opaque`, so
  the statement is uninterpreted. Deleting removes a block's `lean.ref` target, which is
  a content change.

Default if nothing is said: the PR stays open, main keeps the axiom. Recommendation
(judgement): A.

**Decision 2: the three Gröbner–Shirshov tensor axioms.**

- **A. Remove (this branch, recommended).** Zero consumers, no content.
- **B. Keep them.** Three axioms stay in the library, out of sight of the census until
  the cache is reseeded.
- **C. Formalise Bokut–Chen.** Define the coproduct deg-lex order on `List (G ⊕ G)` and
  the tensor rewriting system (the rules of `Σ` on each copy plus the commutators), and
  prove every composition reduces to zero with the composition lemma already in
  `UGB.GrobnerShirshov.CompositionLemma`. That is real work (days). It is independent of
  A: A removes the empty statements, and C would add a true one.

Default: PR stays open. Recommendation (judgement): A now; C as its own bean if the
strong-multiplicativity route (leitner2005 Thm 4.12) is wanted.

### 1.5 Outside the census: content-block siblings

The census does not read content-block `.lean` siblings (`QOUBlocks`), and they still
declare 43 axioms across 19 files (column-0 `axiom` lines, two doc lines excluded),
largest `climax-volume-mass/vertex-algebra-relations.lean` (8),
`nuclear-interactions/bar-involution-invariance.lean` (7),
`predicted-spectra/skein-finiteness-bound.lean` (4). These are tracked by bean
`qou-i6cn` and are not touched here.

## 2. The census on the restored cache, and why it is not the baseline's population

Run 2026-12-03: `run.py scan --jobs 2` with the extended scanner (§6) over the cache
restored into the worktree. Result:

| Count | 2026-11-29 baseline | 2026-12-03 (this run) |
|---|---:|---:|
| modules scanned | 7,062 | **3,466** |
| declarations | 79,060 | 62,725 |
| S0 / S1 / S2 / S3 / X | 8,539 / 8,631 / 45,141 / 16,732 / 17 | 7,264 / 6,165 / 33,139 / 16,140 / 17 |
| `local_classical` | 723 | 571 |
| `noncomputable` (non-theorem) | 4,067 | 3,615 |
| `noncomputable_without_real` | 1,791 | 1,567 |
| `zorn_without_real` | 896 | 805 |
| project axioms seen | 9 | 9 (the same nine) |

**These rows do not compare.** The cache branch now holds 3,466 QOU-side oleans; the
baseline scanned a tree of 7,062 built modules (presumably a fuller local build). And
both trees are older than today's source: this run still reports the nine axioms of
§1.1, eight of which are gone from source, and it cannot see `QOU/GrobnerShirshov`. So
the census as built measures the oleans, not main. **A census of main needs the cache
reseeded from a current build (or the full library rebuilt lean-direct).** Until then,
quote the ratios below, not the absolute counts, and quote §1 for the axioms.

## 3. `qou-4ljd`: local classical use — which of the 571 can move

The extended scanner records, for each declaration, the stratum it would have with its
own classical constants left out (`restbits`). That splits the 571:

| kind | stratum now → stratum without local classical | count |
|---|---|---:|
| thm | S2 → S2 | 379 |
| thm | S3 → S3 | 94 |
| def | S2 → S2 | 51 |
| def | S3 → S3 | 7 |
| thm | S2 → S1 | 15 |
| thm | S2 → S0 | 6 |
| def | S2 → S1 | 9 |
| def | S2 → S0 | 2 |
| opaque | S2 → S0 / S2 | 3 / 4 |
| thm | X → X | 1 |

So **only 35 of 571 (6%) can change stratum** by removing their own classical use. The
other 536 still reach choice through what they use (mostly Mathlib: field instances,
`Finset` lemmas, `Fintype` instances). Removing their `classical` lowers the
`local_classical` count but not their stratum. The plan therefore puts the 35 first.

The 35 (module as built, declaration):

```
  QOU.AppendixSurreals.QCollatz QOU.AppendixSurreals.reaches_cycle_of_descent thm
  QOU.AppendixSurreals.QCollatz QOU.AppendixSurreals.reaches_of_descent_of_forward thm
  QOU.AppendixSurreals.collatz_block_descent QOU.AppendixSurreals.CollatzBlockDescent.no_nonterminal_block_fixed_of_descent thm
  QOU.AppendixSurreals.collatz_block_descent QOU.AppendixSurreals.CollatzBlockDescent.reaches_of_block_descent thm
  QOU.AppendixSurreals.collatz_block_descent QOU.AppendixSurreals.CollatzBlockDescent.reaches_terminal_within_blocks thm
  QOU.BraidKnot.ExplicitCentralIdempotent QOU.BraidKnot.ExplicitCentralIdempotent.centralIdempotent opaque
  QOU.BraidKnot.IdentityBWedderburn AbsTrace.center_pi_componentwise thm
  QOU.BraidKnot.IwahoriHeckeAPI QOU.BraidKnot.IwahoriHeckeAPI.IwahoriHeckeAlgebra.centralIdempotent opaque
  QOU.BraidKnot.IwahoriHeckeAPI QOU.BraidKnot.IwahoriHeckeAPI.IwahoriHeckeAlgebra.jucysMurphy opaque
  QOU.BraidKnot.KeystoneRootsToQ0Bridge QOU.BraidKnot.KeystoneRootsToQ0Bridge.q0_value_arbitrary_on_gate thm
  QOU.BraidKnot.SeminormalCharacterConnector QOU.BraidKnot.SeminormalCharacterConnector.cellOf def
  QOU.Hecke.BondCutSymmetryFibreTower QOU.Hecke.BondCutSymmetryFibreTower.bondSum_tower thm
  QOU.Information.ObstructionVerdictCap QOU.Information.opposite_polarity thm
  QOU.Information.SkeinCounterfactual QOU.Information.SkeinObservationSystem.exists_descent_of_halts thm
  QOU.Information.SkeinHorizonLowerBound QOU.Information.not_polyObservable_or_not_horizon_cost thm
  QOU.IwahoriHecke.JonesNormalForm QOU.IwahoriHecke.JonesNormalForm.dprod_push thm
  QOU.Machinery.CoxeterReflectionCocycle QOU.Machinery.CoxeterParabolic.parityCount def
  QOU.Machinery.MarkovCosetLift QOU.Machinery.MarkovInductive.tr_finset_sum thm
  QOU.Mass.BraidedStrands QOU.Mass.BraidedStrands.strand_far thm
  QOU.Mass.FormalityBridgeF1 QOU.Mass.FormalityBridgeF1.additive_map_prod thm
  QOU.Mass.LinearLayoutNoBulk QOU.Mass.LinearLayoutNoBulk.chained_linearLayout_adj_succ thm
  QOU.Mass.QWeberInterpolation QOU.Mass.QWeberInterpolation.demoB def
  QOU.Mass.QWeberInterpolation QOU.Mass.QWeberInterpolation.demoA def
  QOU.MassTheory.BlockMeasureFromFrobeniusPairing QOU.MassTheory.BlockMeasure.FrobeniusPairingData.charSupp def
  QOU.MassTheory.BlockMeasureFromFrobeniusPairing QOU.MassTheory.BlockMeasure.FrobeniusPairingData.entangledSupp def
  QOU.Mathlib.RothAlgebraicInteger MvPolynomial.exists_preimage_sum thm
  QOU.Mathlib.RothSelection MvPolynomial.growSeq def
  QOU.MathlibExt.CechSplit QOU.CentralExtension.Cech.splitFam def
  QOU.MathlibExt.ConcaveOnSum QOU.MathlibExt.ConvexOn.sum thm
  QOU.MathlibExt.ConcaveOnSum QOU.MathlibExt.ConcaveOn.sum thm
  QOU.QBeta.HabiroEvaluationTrichotomy QOU.QBeta.HabiroEvaluationTrichotomy.qPoch_eq_zero_of_pow_eq_one thm
  QOU.QBeta.VanishingSetUnderdetermines QOU.QBeta.WenzlWeight.rescaleAt def
  QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.SeminormalRep.instDecEqSYT def
  QOU.SchurWeyl.TableauCells QOU.SchurWeyl.TableauCells.cellOf def
  QOU.Torsion.algebraic_filter_classification QOU.Torsion.algebraic_filter_classification thm```

Three of them are `opaque … := Classical.ofNonempty` carriers (`centralIdempotent`
twice, `jucysMurphy`) that must stay opaque (see the note in `IwahoriHeckeAPI.lean`), so
32 are real candidates.

### 3.1 The slice done on this branch (proof-only, statements unchanged)

The most common local use is the tactic `classical` placed before
`Finset.induction_on`, which needs `DecidableEq` on the index.
`Finset.cons_induction` needs none, and `Finset.sum_cons` / `Finset.prod_cons` replace
`sum_insert` / `prod_insert`. Nine proofs in four files were rewritten that way:

| File | Declarations | `#print axioms` before → after |
|---|---|---|
| `QOU/BraidsAndKnots/BondCutSymmetryFibreTower.lean` | `bondSum_tower` | `[propext, Classical.choice, Quot.sound]` → `[propext, Quot.sound]` |
| | `energySlope_tower` | S2 → S2 (choice via `Field K`) |
| `QOU/MassTheory/FormalityBridgeF1.lean` | `additive_map_prod` | `[propext, Classical.choice, Quot.sound]` → `[propext, Quot.sound]` |
| `ToricConicOpt/SymmetryReducedDualCertificate.lean` | `sum_zsmul_left`, `nsmul_sum_right` (private) | local classical removed; consumer `ipObj_diff_eq_sum_nsmul` stays S2 |
| `QOU/Core/QFaithfulObservableUniverseWitness.lean` | `ff_hom_sum`, `tensorHom_sum_left`, `tensorHom_sum_right`, `rightAdjointMate_sum_ff` | local classical removed; S2 → S2 (choice via the category structure) |

Verification: lean-direct (`-DautoImplicit=false -s 65536`) exit 0 for all four files,
against oleans built from current source for their cones (16 modules). Statements are
unchanged, so consumers are unaffected.

### 3.2 Plan for the rest

1. The other 32 droppable declarations, one file at a time, re-running `#print axioms`
   before and after. Cost: about a day. Risk: low (proof-only). Needs the cache
   reseeded first, because the list is from the 2026-11-21 build and several modules
   have moved (§2).
2. The 39 remaining `classical` + `Finset.induction_on` sites in the library (counted on
   source: MathlibExt 7, BraidKnotOctonion 5, HeckeTemperleyLieb 4,
   CompactQuantumMetrics 3, ToricConicOpt 3, QOU/Transcendental 3,
   QOU/GrobnerShirshov 3, others 11). Same mechanical rewrite. It lowers
   `local_classical` but mostly not the stratum. MathlibExt files wait for bean
   `qou-lwoj`.
3. The remaining ~500. Not worth doing as a sweep: the stratum does not move, and
   Mathlib's floor (§5) keeps them in S2.

## 4. `qou-8h7w`: noncomputable definitions that avoid ℝ and ℂ

The scanner now records whether a noncomputable definition's value names any
noncomputable constant (`ncinherited`). Of the 1,567:

- **855 inherit it** (the value uses `Classical.choose`, a noncomputable `Fintype` or
  `Finsupp`/`Polynomial` operation, or another noncomputable qou def). The cause is
  upstream; removing it means changing the callee, often in Mathlib.
- **712 have no noncomputable constant in the value.** For these the `noncomputable`
  keyword itself is the only cause, and it is usually redundant.

Slice done on this branch: `sl2E`, `sl2F`, `sl2H` (`QOU/Confinement/AtomicityLieRank.lean`)
had a redundant `noncomputable`. Removed; lean-direct exit 0;
`#eval (sl2E ℤ).val` gives `!![0, 1; 0, 0]`. They stay in S2 because of the proof field
of the `sl` subtype, which is the situation of bean `qou-b18u`.

Plan: (1) for the 712, delete the keyword file by file and let the compiler decide (a
def that really needs it fails to compile, so the check is mechanical). About a day.
(2) For the 855, rank callees by frequency on a reseeded census and record which are
Mathlib's. Not checked here: how many of the 712 carry an explicit `noncomputable` keyword and how
many are marked by a `noncomputable section`. The three removed on this branch were
explicit.

## 5. `qou-b18u`: choice in proofs versus choice in data

Proposal for stratum **S2p**: an S2 declaration whose data is choice-free. The compiler
already certifies this for definitions: a computable def cannot use `Classical.choice`
in its data, since `Classical.choice` has no code. So:

- a `def` is S2p if it is S2, not `noncomputable`, and its type names no noncomputable
  or classical constant;
- a theorem is S2p if it is S2 and its statement names no noncomputable or classical
  constant (choice then sits only in its proof).

On this run, of 17,312 S2 declarations that avoid ℝ and ℂ: **2,514 defs and 9,879
theorems are S2p**, and 4,919 have choice in data or in a statement. So about 72% of the
algebraic S2 population is choice-in-proofs only, which is Mathlib's floor rather than
something qou can remove.

Caveats, which is why this is a proposal and not a ratchet: the theorem test reads the
statement's constants one level deep (a computable def whose own statement involves a
noncomputable one is not followed); `implemented_by` / `@[extern]` can make a def
computable without its logical value being choice-free; and a `Prop`-valued def is never
compiled. A sound S2p needs the scanner to walk the value skipping proof subterms (one
`inferType` per subterm), which is a bigger tool change. Decision for the owner:

- **A. Report S2p with the compiler proxy (on this branch, not ratcheted).** Cheap;
  separates Mathlib's floor from qou's own choice in reports.
- **B. Build the sound walker before reporting anything.** About a day; slower scans.
- **C. Leave S2 as is.**

Default: nothing is reported beyond the new `run.py summarize` keys. Recommendation
(judgement): A now, B only if S2p is going to be ratcheted.

## 6. Tooling change

`scripts/lean/axiom-strata/AxiomStrata.lean` emits three more columns (`restbits`,
`ncinherited`, `typenc`) and `run.py summarize` reports `local_classical_droppable`,
`noncomputable_without_real_{inherited,local}`, `s2_without_real` and
`s2_choice_in_proofs_{defs,thms}`. Older 4-column scans still parse. Nothing new is
ratcheted; `baseline.json` is unchanged because it should be re-measured on a reseeded
cache (§2), not on this one. (`README.md` of that directory is being edited in PR #10945,
so its description of the new columns is left for after that merges.)
