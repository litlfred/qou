---
# qou-f4ej
$schema: bean/1.0.0
title: "Tighten resolveCanonicalFormal bare-name fallback: qou:QOU.CanonicalAction.proportional_iff resolves to SpiderMovePartition.lean"
status: in-progress
type: bug
priority: high
parent: qou-5vkl
tags:
  - stabilization
  - result-completeness
  - lean-equivalence
targets:
  - "prop:qou-canonical-action-scale"
created_at: 2026-12-30T01:22:00Z
updated_at: 2026-12-30T17:35:00Z
---

## Defect & Evidence (surfaced during S6 Wave-3 cold `proof-narrative-lean-equiv` review, `origin/main @ 6e5cfaac6633`)

`folio/quantum-observable-universe/quantum-observable-universes/qou-canonical-action-scale.ts:6` sets:
`lean: { ref: "qou:QOU.CanonicalAction.proportional_iff", validation: "leanok" }`
(`authorNotes` line 14 records `QOU.CanonicalAction.proportional_iff`, `not_proportional`, `not_unique_up_to_scalar`, moved to `MathlibContrib` under bean `qou-gucy` / PR `#17452`).

When `resolveCanonicalFormal("qou:QOU.CanonicalAction.proportional_iff", repoRoot)` in `folio-assistant-sci/pipeline/lean-formal-ref.ts` fails direct module-path lookup under `folio/quantum-observable-universe/lean/`, its tree-walk fallback searches all local `.lean` files by **bare declaration name** `proportional_iff` without checking namespace/module-prefix compatibility, and erroneously returns:
- **`folio/quantum-observable-universe/lean/MathlibExt/Cluster/SpiderMovePartition.lean:289` (`MathlibExt.Cluster.SpiderMove.proportional_iff`)** — a completely unrelated Goncharov–Kenyon dimer spider-move theorem!

Consequences:
1. `qa-agent-entry.ts`, `qa-sweep.ts`, and `result-completeness-ratchet.py` hash the wrong Lean file (`SpiderMovePartition.lean`) and wrong theorem statement into `field_hash.{lean,lean_statement}` for `prop:qou-canonical-action-scale` (and any other moved `MathlibContrib` reference whose bare declaration name collides with an unrelated local theorem).
2. A naive cold-review sweep that trusts `resolveCanonicalFormal` without checking the namespace would either false-fail or stamp a hash against the wrong theorem.

## Wave-5 Corpus-Wide Measured Census (`origin/main @ 6e5cfaac6633`, live Bun `resolveCanonicalLean` cross-checked against `LeanIndex` & `lean-ref-check.py`)

Executed live `resolveCanonicalLean(ref, repoRoot, cache)` (`folio-assistant-sci/pipeline/lean-formal-ref.ts:351-398`) across all **`7,611`** `.ts` content blocks (**`3,417`** blocks carrying `lean.ref`) across all papers in `folio/` (`quantum-observable-universe`: `7,176` blocks, `speculative-open-problems`: `183`, `leitner2005-formal-groups`: `136`, `fothleitner2003-quaternionic-flags`: `74`, `unital-groebner-bases`: `42`; `lean-electrical-networks` has markdown outlines only).

### 1. Five-Tier Live `resolveCanonicalLean` Breakdown (`3,417` `lean.ref`s)

| Tier in `lean-formal-ref.ts` | Live Count | Share | Verdict |
|---|---:|---:|---|
| Tier `(a)` Direct `<module>.lean` + `fileDeclaresName` (line 374) | `843` | `24.67%` | Clean qualified resolution |
| Tier `(c1)` Exact namespace-qualified FQN `declMap.get(parsed.decl)` (line 383L) | `1,143` | `33.45%` | Clean qualified resolution (`6` `leitner2005` `alias` decls missed because `_DECL_RE` line 240 omits `alias`) |
| Tier `(b)` Basename `lakeBasenameMap.get(name + ".lean")` **before** `(c1)` (line 376) | `211` | `6.18%` | **`18` Cat-1B wrong-file hijacks** (`9` wrong non-empty files + `9` wrong-module 1-line `import` shims) + **`81` Cat-2B vacuous 1-line `import MathlibContrib` shims** + `112` Cat-2A intended files |
| Tier `(c2)` Unqualified `_SHORT` bare-name fallback `declMap.get("\|short\|" + name)` (line 383R) | `41` | `1.20%` | **`19` Cat-1A true cross-domain wrong-theorem collisions** + `19` Cat-2A same-topic drifted-namespace fallbacks + `3` `leitner2005` `alias` fallthroughs |
| Tier `(d)` Non-declaring direct-file fallback `directExists && fileDeclaresAnything(direct)` (line 396) | `10` | `0.29%` | **`10` Cat-1C wrong-file bindings** (`2` no-sibling `q-ilp-crystal-limit` [`qou-lk0b`] + `8` blocks whose `*_complete`/`*_statement` theorem lives only in their sibling `.lean`) |
| Tier `(e)` `undefined` (line 397) | `1,169` | `34.21%` | **`1,163` Cat-2C `MathlibContrib`-blind `undefined`s** (`523` without sibling `.lean`; **`138` carry truncated 2-key/0-key Lean attestations**) + `3` `leitner2005` `alias` `undefined`s + **`3` Cat-3 unresolved refs** |
| **Total** | **`3,417`** | **`100.00%`** | **`1,986` clean (`58.12%`) · `47` Cat-1 wrong bindings (`1.38%`) · `1,381` Cat-2 fragile/shim/`undefined` (`40.42%`) · `3` Cat-3 unresolved (`0.09%`)** |

### 2. Six Root-Cause Bugs Identified in `lean-formal-ref.ts` & Companion Tooling

1. **`MathlibContrib` blindness (`lean-formal-ref.ts:256,365`):** `resolveCanonicalLean` scans only `pkg.lakeRoot` (`folio/<paper>/lean`) and never indexes `.lake/packages/mathlib-contrib-src/MathlibContrib` (`4,386` files moved under epic `qou-tcvs`), causing `1,163` valid refs to return `undefined` (and causing moved refs whose short name survives once locally to fall into Tier `(b)` or `(c2)` hijacks!).
2. **Tier `(b)` basename fallback runs BEFORE Tier `(c1)` exact FQN and lacks `fileDeclaresAnything` / namespace checks (`lean-formal-ref.ts:376-379`):**
   - Running `(b)` ahead of `(c1)` lets an unrelated file `<name>.lean` (visited first in APFS `readdirSync` LIFO DFS stack order) **preempt an exact FQN match that exists locally in `declMap`** (`18` Cat-1B hijacks!).
   - Omitting `fileDeclaresAnything` on `(b)` re-opens the exact `qou-cu0a` false-green defect on **`81` 1-line `import MathlibContrib...` shims** (`90` total empty shims returned by `(b)`), making file-level Lean checkers pass vacuously on an `import` line and dropping `lean_statement`.
3. **Tier `(c2)` `_SHORT` bare-name fallback (`lean-formal-ref.ts:383`) ignores namespace/module prefix completely:** binds `19` blocks (`12` with no `.lean` sibling!) to completely unrelated theorems in other domains whenever a short identifier (`proportional_iff`, `green_unique`, `hopf_trace`, `level_unique`, `pieceA`, `mass_le`, `mass_split`, `channel_algebra`, `channel_split`, `qValue`, `fourier`, `interaction`, `reflection_iff`, `borelCoeff`, `sq_sum_eq`, `band_strictly_between`, `delta_max_uniform_bound`) appears in exactly one local file.
4. **Tier `(d)` non-declaring direct-file fallback (`lean-formal-ref.ts:396`):** returns `<module>.lean` when `fileDeclaresAnything(direct)` is true even when `<module>.lean` does **not** declare `parsed.name` (`10` Cat-1C blocks).
5. **`_DECL_RE` omits `alias` (`lean-formal-ref.ts:240`) & `buildLakeBasenameMap`/`buildLakeDeclMap` omit `if (e.name === ".lake") continue;` (`lean-formal-ref.ts:136,266`):**
   - Missing `alias` breaks all `6` `Leitner2005/Thesis/Items.lean` `alias` targets (`3` return `undefined`, `3` fall through via `_SHORT`).
   - Platform bean `folio-assistant-7ppv` noted the `.lake` exclusion asymmetry vs `listPackageLeanFiles` (line 428) and was auto-closed on PR `#1465` before adding the exclusion. Measured live in Bun: in `ugb` (where `folio/unital-groebner-bases/lean/.lake` is a real directory), `resolveCanonicalLean` walks all vendored Mathlib files (`0` `.lake/` false hits on `ugb`'srefs, answering `7ppv`'s open question, at ~20s I/O cost); in `main-base`/CI where `folio/quantum-observable-universe/lean/.lake` is a real directory rather than a worktree symlink, walking `.lake/packages/` indexes ~14k Mathlib + Batteries + MathlibContrib files into the same `map`/`short` tables in filesystem order.
6. **Companion script/extractor bugs (tracked in `qou-ghia` & `qou-rlct`):**
   - `cat-harness-tools` (`qa-utils.ts:1058`, `qa-agent-entry.ts:169`, `qa-agent-write.ts:170`) and `scripts/check-{wall-side,base-ring}.ts` use `["']([^"']+)["']`, truncating primed Lean refs (`VacuumEpsilon'`, `IsStrictlyNoncommutative'`, `aether_parameter_unique'`);
   - `scripts/result-completeness-ratchet.py:145` splits `foo.{u}` on `.`, misclassifying `16` universe-polymorphic `..._package.{u}` theorems as unresolved;
   - `scripts/lean-ref-check.py` omits `MathlibContrib` (`458` false `missing`) and `"fothleitner2003"`.

---

### 3. Category 1 — All `47` True Cross-Module / Wrong-File Misresolutions

#### Category 1A — `19` Tier `(c2)` `_SHORT` Cross-Domain Wrong-Theorem Collisions

| # | Block (`sib` = co-located `.lean`) | Requested `lean.ref` | Wrong File & Decl Returned by `resolveCanonicalLean` | True Target Declaration |
|---:|---|---|---|---|
| 1 | `def:ecalle-borel-resummation` (`appendix-surreals/ecalle-borel-resummation.ts`, `sib=T`) | `qou:Borel.borelCoeff` | `QOU/Transcendental/MathlibExt/TwoLevelSummation/Phi/BorelCoeffAddTwo.lean:27` (`MathlibExt.TwoLevel.borelCoeff`) | `MathlibContrib.Analysis.SpecificLimits.BorelResummation:64` (`Borel.borelCoeff`) |
| 2 | `prop:colour-ladder-green-function-unique` (`braids-and-knots/colour-ladder-green-function-unique.ts`, `sib=F`) | `qou:QOU.MassTheory.MTower.KenyonChainGreen.green_unique` | `QOU/Observations/CoulombGreenChirality.lean:51` (`CoulombGreenChirality.green_unique`) | `MathlibContrib.Algebra.MTower.KenyonChainGeometryCore:129` (`KenyonChainGreen.green_unique`) |
| 3 | `prop:hopf-trace-formula` (`brings-surface/hopf-trace-formula.ts`, `sib=F`) | `qou:QOU.Core.HopfTrace.ChainEnd.hopf_trace` | `HeckeTemperleyLieb/TLHopfLinkRow.lean:144` (`TLHopfRow.hopf_trace`) | `MathlibContrib.QuantumAlgebra.HopfAlgebras.HopfTraceFormula:183` (`ChainEnd.hopf_trace`) |
| 4 | `prop:confinement-level-unique` (`knots-particles-confinement/confinement-level-unique.ts`, `sib=T`) | `qou:QOU.HeckeTL.BlockEnergyLevel.level_unique` | `QOU/Transcendental/MathlibExt/QGevreyOrder/LevelUnique.lean:19` (`QGevreyOrder.level_unique`) | `MathlibContrib.QuantumAlgebra.BlockEnergyLevel:180` (`BlockEnergyLevel.level_unique`) |
| 5 | `prop:delta-max-uniform-bound` (`mass-archimedean-realisation/delta-max-uniform-bound.ts`, `sib=F`) | `qou:QOU.Transcendental.MassTheory.Backing.DeltaMaxUniformBound.delta_max_uniform_bound` | `QOU/MassTheory/DeltaMaxUniformBound.lean:93` (`QOU.MassEndomorphism.delta_max_uniform_bound`, pre-backing stub) | `MathlibContrib.Analysis.Backing.DeltaMaxUniformBound:34` (`delta_max_uniform_bound`) |
| 6 | `lem:piece-a-hook-content-identity` (`mass-endomorphism/piece-a-hook-content-identity.ts`, `sib=F`) | `qou:QOU.BraidKnot.PieceA.pieceA` | `MathlibExt/CitedLatticeCubBonds.lean:186` (`MathlibExt.CitedLattice.pieceA`, cubic lattice sum) | `MathlibContrib.LowDimTopology.PieceAGeneral:492` (`PieceA.pieceA`, Young hook-content) |
| 7 | `prop:topological-mass-upper-bound` (`mass-endomorphism/topological-mass-upper-bound.ts`, `sib=T`) | `qou:QOU.Torsion.TopologicalMassBoundData.mass_le` | `QOU/Transcendental/TaylorWoodward/OrthantGaussianSymmetry/MassLe.lean:18` (`MathlibExt.OrthantGaussian.mass_le`) | Sidecar `mass-endomorphism/topological-mass-upper-bound.lean:125` |
| 8 | `prop:topological-mass` (`mass-endomorphism/topological-mass.ts`, `sib=T`) | `qou:MathlibExt.AugmentedMassSplit.mass_split` | `QOU/StandardModel/WeakMixingBidoublet.lean:145` (`WeakMixingBidoublet.mass_split`) | `MathlibContrib.RingTheory.AugmentedMassSplit:100` (`AugmentedMassSplit.mass_split`) |
| 9 | `prf:positive-pair-product-half-ceiling` (`mass-theory/positive-pair-product-half-ceiling-proof.ts`, `sib=F`) | `qou:QOU.FlavorDressing.sq_sum_eq` | `QOU/MassTheory/GradedBindingFunctionalPairTerm.lean:165` (`GradedBindingFunctionalPairTerm.sq_sum_eq`) | `MathlibContrib.Data.Real.PairProductCoefficientBound:46` (`FlavorDressing.sq_sum_eq`) |
| 10 | `prop:two-vortex-channel-algebra` (`mechanics-of-the-aether/two-vortex-channel-algebra.ts`, `sib=F`) | `qou:QOU.FluidDynamics.TwoVortexChannelAlgebra.channel_algebra` | `QOU/PreTranscription/T2N12BarParitySpin.lean:198` (`T2N12BarParitySpin.channel_algebra`) | `MathlibContrib.Algebra.Ring.TwoVortexChannelAlgebra:108` (`TwoVortexChannelAlgebra.channel_algebra`) |
| 11 | `prop:interface-band-between-isospin-weights` (`nuclear-interactions/interface-band-between-isospin-weights.ts`, `sib=T`) | `qou:QOU.Nuclear.InterfaceBandBetweenIsospinWeights.band_strictly_between` | `QOU/Nuclear/GramSignature.lean:872` (`QOU.QBeta.GramSignature.band_strictly_between`) | Sidecar `nuclear-interactions/interface-band-between-isospin-weights.lean:33` |
| 12 | `prf:spin-isospin-edge-channel-split` (`nuclear-interactions/spin-isospin-edge-channel-split-proof.ts`, `sib=F`) | `qou:QOU.Nuclear.SpinIsospinEdgeChannelSplit.channel_split` | `QOU/MassTheory/SpinOrbitGammaZeroGrading.lean:118` (`SpinOrbitGammaZeroGrading.channel_split`) | `MathlibContrib.Data.Fintype.SpinIsospinEdgeChannelSplit:217` (`SpinIsospinEdgeChannelSplit.channel_split`) |
| 13 | `prop:spin-isospin-edge-channel-split` (`nuclear-interactions/spin-isospin-edge-channel-split.ts`, `sib=T`) | `qou:QOU.Nuclear.SpinIsospinEdgeChannelSplit.channel_split` | `QOU/MassTheory/SpinOrbitGammaZeroGrading.lean:118` (`SpinOrbitGammaZeroGrading.channel_split`) | `MathlibContrib.Data.Fintype.SpinIsospinEdgeChannelSplit:217` (`SpinIsospinEdgeChannelSplit.channel_split`) |
| 14 | `def:tau-decay-q-value` (`nuclear-interactions/tau-decay-q-value.ts`, `sib=T`) | `qou:QOU.TauDecay.qValue` | `QOU/Nuclear/NineStrandBetaAmplitude.lean:212` (`NineStrandBetaAmplitude.qValue`, neutron decay) | Sidecar `nuclear-interactions/tau-decay-q-value.lean:43` (`QOU.TauDecay.qValue`) |
| 15 | `def:categorical-fourier` (`quantum-observable-universes/categorical-fourier-transform.ts`, `sib=F`) | `qou:QOU.Core.MomentTransformUnique.fourier` | `QOU/Transcendental/MathlibExt/BostConnes/Waves.lean:46` (`BostConnes.fourier`) | `MathlibContrib.Data.Finset.MomentTransformUnique:191` (`MomentTransformUnique.fourier`) |
| 16 | `prf:qou-canonical-action-scale` (`quantum-observable-universes/qou-canonical-action-scale-proof.ts`, `sib=F`) | `qou:QOU.CanonicalAction.proportional_iff` | `MathlibExt/Cluster/SpiderMovePartition.lean:177` (`SpiderMove.proportional_iff`) | `qou-canonical-action.lean:128` / `MathlibContrib` (`QOU.CanonicalAction.proportional_iff`) |
| 17 | `prop:qou-canonical-action-scale` (`quantum-observable-universes/qou-canonical-action-scale.ts`, `sib=F`) | `qou:QOU.CanonicalAction.proportional_iff` | `MathlibExt/Cluster/SpiderMovePartition.lean:177` (`SpiderMove.proportional_iff`) | `qou-canonical-action.lean:128` / `MathlibContrib` (`QOU.CanonicalAction.proportional_iff`) |
| 18 | `def:categorical-interaction` (`quantum-universes/categorical-interaction.ts`, `sib=F`) | `qou:MathlibExt.CategoricalTime.interaction` | `QOU/Nuclear/GammaGammaAtom.lean:48` (`GammaGammaAtom.interaction`) | `MathlibContrib.CategoryTheory.CategoricalTime:203` (`CategoricalTime.interaction`) |
| 19 | `rem:rh-associator-gamma-relations` (`speculative-open-problems/riemann-hypothesis-framing/rh-associator-gamma-relations.ts`, `sib=F`) | `qou:AssociatorGamma.reflection_iff` | `QOU/Molecular/SigmaPiMixingBraid.lean:244` (`SigmaPiMixingBraid.reflection_iff`) | `MathlibContrib.RingTheory.PowerSeries.AssociatorGammaRelations:219` (`AssociatorGamma.reflection_iff`) |

#### Category 1B — `18` Tier `(b)` Basename Hijacks Preempting Tier `(c1)` Exact FQN (`9` Wrong Non-Empty Files + `9` Wrong-Module 1-Line Shims)

- **9 wrong non-empty `.lean` files returned by basename collision:**
  1. `def:special-singular-frame-field` (`appendix-surreals/special-singular-frame-field.ts`, `sib=F`): `qou:QOU.HyperbolicVolume.Neumann.FrameField` -> **`QOU/Transcendental/MathlibExt/InvariantFrames/FrameField.lean`** instead of local `QOU/Transcendental/HyperbolicVolume/Neumann/FrameField.lean:131`!
  2. `prop:mobius-energy` (`climax-volume-mass/mobius-energy.ts`, `sib=F`, **2 poisoned `.attestations.json` entries with `lean: a17e62a4ffdd`**): `qou:QOU.BraidsAndKnots.mobius_energy` -> old context-stub **`QOU/BraidsAndKnots/mobius_energy.lean`** (`namespace QOU.Braiding`) instead of `MathlibContrib.LowDimTopology.MobiusEnergyClassicalLimit:54`!
  3. `def:q-exponential` (`dynamics-of-the-vacuum/q-exponential.ts`, `sib=F`): `qou:QOU.QExponential` -> **`QCalculus/QExponential.lean`** instead of local `QOU/Core/QAnalysis.lean:101` (`structure QOU.QExponential`)!
  4. `conj:q-turbulence-spectrum` (`fluid-dynamics/q-turbulence-spectrum.ts`, `sib=F`): `qou:QOU.FluidDynamics.q_turbulence_spectrum` -> **`QOU/Transcendental/FluidDynamics/q_turbulence_spectrum.lean`** instead of `QOU/Transcendental/FluidDynamics/q_turbulence_spectrum/QTurbulenceSpectrum.lean:31`!
  5. `def:interaction-sector-taxonomy` (`knots-particles-confinement/interaction-sector-taxonomy.ts`, `sib=T`): `qou:QOU.QBeta.PairReadoutTensorReduction.Sector` -> **`BraidKnotOctonion/Topology/PL/Skein/Sector.lean`** (`QOU.MathlibExt.PL`) instead of local `QOU/Nuclear/PairReadoutTensorReduction.lean:138`!
  6. `def:yekutieli-triple` (`lifting-and-descent/yekutieli-triple.ts`, `sib=T`): `qou:QOU.LiftingDescent.YekutieliTriple` -> **`QOU/LiftingDescent/YekutieliTriple.lean`** (`QOU.Torsion`) instead of `QOU/LiftingDescent/CosimplicialCrossedGroupoid.lean:51`!
  7. `def:fundamental-object` (`quantum-universes/fundamental-object.ts`, `sib=T`): `qou:MathlibExt.Noether.FundamentalStrand` -> **`MathlibExt/FundamentalStrand.lean`** instead of local `MathlibExt/NoetherAxioms.lean:319`!
  8. `def:quantum-universe` (`quantum-universes/quantum-universe.ts`, `sib=T`): `qou:QOU.Core.FunctorialModels.StrandUniverse` -> **`QOU/Core/StrandUniverse.lean`** instead of local `QOU/Core/UniverseFromStrands.lean:57`!
  9. `conj:q-birch-swinnerton-dyer` (`speculative-open-problems/birch-swinnerton-dyer-framing/q-birch-swinnerton-dyer.ts`, `sib=F`): `qou:QOU.Observations.QBirchSwinnertonDyer` -> **`QOU/InformationTheory/QBirchSwinnertonDyer.lean`** instead of local `QOU/Observations/QBirchSwinnertonDyer.lean:45`!
- **9 wrong-module 1-line `import MathlibContrib` shims preempting a live local/distinct FQN:**
  10. `prop:hoefsmit-seminormal-form` (`qou:QOU.SchurWeyl.HoefsmitForm.hoefsmit_seminormal_form`, `sib=T`) -> shim `QOU/BraidsAndKnots/hoefsmit_seminormal_form.lean` instead of local `BraidKnotOctonion/HoefsmitSeminormalForm.lean:280`.
  11. `def:elementary-strand` (`qou:MathlibExt.StrandsSplit.Elementary`, `sib=F`) -> unrelated Bost–Connes shim **`MathlibExt/BostConnes/Elementary.lean`** instead of local `MathlibExt/ElementaryStrand.lean:44`!
  12. `def:aeon-adjacency` (`qou:QOU.AeonInheritance.Adjacent`, `sib=T`) -> unrelated turning-angle shim **`QOU/Transcendental/HyperbolicVolume/Turning/Adjacent.lean`** instead of local `QOU/InformationTheory/AeonInheritance.lean:92`!
  13. `prop:schur-weyl-mass-decomposition` (`qou:QOU.SchurWeyl.MarkovWeights.schur_weyl_mass_decomposition`, `sib=T`) -> shim `HeckeTemperleyLieb/schur_weyl_mass_decomposition.lean` instead of local `BraidKnotOctonion/SchurWeylMarkovWeights.lean:252`.
  14. `conj:six-term-per-derivation-weights` (`qou:QOU.BraidKnot.SixTermPerDerivationWeights.binding_assembly`, `sib=F`) -> shim `BraidKnotOctonion/SixTermPerDerivationWeights/binding_assembly.lean` instead of local `QOU/BraidsAndKnots/SixTermPerDerivationWeights.lean:50`.
  15. `prop:quantum-peter-weyl` (`qou:QOU.AlgebraicSubstrate.OqSU2.SpinCorep.quantum_peter_weyl`, `sib=F`, **poisoned 3-key `['lean','md','ts']` `pass` in `.qa.json`**) -> shim `QOU/FluidDynamics/quantum_peter_weyl.lean` instead of local `QOU/Transcendental/CompactQuantumMetrics/OqSU2PeterWeylL2.lean:96`!
  16. `rem:glossary-hecke-algebra` (`qou:QOU.SchurWeyl.Hecke`, `sib=F`) -> import aggregator `QOU/Hecke.lean` instead of `MathlibContrib.QuantumAlgebra.SchurWeyl.HeckeAlgebra:78`.
  17. `conj:hbar-derivative-reading` (`qou:QOU.Transcendental.MassTheory.HbarCarrier.HbarDerivativeCarrier`, `sib=F`) -> empty shim `HbarDerivativeCarrier.lean` instead of `MathlibContrib.Analysis.HbarCarrier.Defs:19`.
  18. `def:q-dilogarithm` (`qou:QOU.QDilogarithm`, `sib=T`) -> shim `QOU/BraidsAndKnots/QDilogarithm.lean` instead of local `QOU/Core/QAnalysis.lean:70`.

#### Category 1C — `10` Tier `(d)` Non-Declaring Direct-File Fallbacks
- `2` blocks without sibling `.lean`: `prop:q-ilp-crystal-limit` & `prf:q-ilp-crystal-limit` (`qou:QOU.PreTranscription.ConfinementConeILP.partitionFn_ground_state` -> `ConfinementConeILP.lean` lacking `partitionFn_ground_state`; tracked in `qou-lk0b`).
- `8` blocks with sibling `.lean` whose requested `*_complete`/`*_statement` theorem lives only in the sibling `.lean`, NOT in `<module>.lean` (tracked in `qou-rlct`): `thm:two-component-seifert-orbital-and-spin-stats` (**2 poisoned `.attestations.json` entries hashed against library `TwoComponentSeifertOrbitalAndSpinStats.lean`**), `prop:categorical-jet-prolongation`, `prop:mass-tower-coefficient-stratification`, `prop:mtower-nucleon-colour-recurrence-and-jtp`, `thm:groebner-shirshov-energy`, `prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb`, `prop:qbeta-convention-d-bar-parity`, `prop:tetrahedron-edge-q-weyl-bridge`.

---

### 4. Category 2 (`1,381` Blocks) & Category 3 (`3` Unresolved Refs) Summary

- **Category 2A (`134` fragile right-target fallbacks):** `19` Tier `(c2)` `_SHORT` bare-name fallbacks (`def:f-bor-borromean-observable`, `def:archimedean-condition`, `prf/prop:categorical-dq-squared`, `conj:critical-exponent`, `conj:ns-counterexample`, `conj:q-aubin-lions`, `conj:regularity-breakdown`, `def:descent-involution`, `def:yekutieli-lifting-condition`, `prop:demazure-character-formula`, `def:categorical-transfer-matrix`, `def:hyperelliptic-quintic`, `def:exceptional-divisor`, `prop:aether-radial-coordinate`, `prop:quantum-universe-exists`, `def:q-hecke-eigensheaf`, `def:q-hecke-operator`, `def:q-langlands-dual`) + `112` Tier `(b)` basename hits (`94` whole-module refs + `18` moved-directory basename matches) + `3` `leitner2005` `alias` `_SHORT` fallthroughs (`ex:non-commutative-one-dimensional`, `prop:jacobi-gs`, `cor:pbw`).
- **Category 2B (`81` vacuous 1-line `import MathlibContrib` shims via Tier `(b)`):** return a declaration-free `import` shim file, passing file-level Lean gates vacuously and omitting `lean_statement`.
- **Category 2C (`1,166` `undefined` returns = `1,163` `MathlibContrib`-moved + `3` `leitner2005` `alias`):** `526` have no `.lean` sibling; **`138` blocks currently carry truncated 2-key (`['md','ts']`) or 0-key (`[]`) `proof-narrative-lean-equiv` attestations** in `test/attestations/block-qa/`.
- **Category 3 (`3` unresolved refs):**
  1. `prop:sym2-adjoint-traceless-spin-two` (`knots-particles-confinement/sym2-adjoint-traceless-spin-two.ts:15`, `qou:SL2.unitary_sym2_adjoint`) — missing on macOS APFS because `MathlibExt/Sl2ClebschGordan.lean` overwrote `MathlibExt/SL2ClebschGordan.lean` on case-insensitive checkout (`qou-2b8w`)!
  2. `conj:vacuum-epsilon` (`appendix-surreals/vacuum-epsilon.ts:7`, `"qou:QOU.AppendixSurreals.VacuumEpsilon'"`) — `VacuumEpsilon'` exists in `QOU/Observations/Conjectures.lean:104`, broken by the `["']([^"']+)["']` prime-truncation bug (`qou-ghia`) + omitted `Conjectures` module segment!
  3. `conj:p-vs-np-qou` (`speculative-open-problems/p-vs-np-framing/p-vs-np-conjecture.ts:6`, `qou:QOU.BringsSurface.PvsNPQou`) — genuinely dangling `lean.ref` (`0` declarations anywhere; tracked in `qou-rlct`).

## Done when
- [ ] `resolveCanonicalFormal` in `folio-assistant-sci/pipeline/lean-formal-ref.ts` enforces namespace/module qualification (never matching an incompatible namespace such as `MathlibExt.Cluster.SpiderMove` for `QOU.CanonicalAction.proportional_iff`) and/or resolves `MathlibContrib` declarations cleanly when `QOU.CanonicalAction` lives in `MathlibContrib`.
- [ ] Regression unit test added for `qou:QOU.CanonicalAction.proportional_iff` vs `MathlibExt.Cluster.SpiderMove.proportional_iff`.
- [ ] `buildLakeBasenameMap` and `buildLakeDeclMap` in `folio-assistant-sci/pipeline/lean-formal-ref.ts` exclude `.lake` (`if (e.name === ".lake") continue;`), add `alias` to `_DECL_RE`/`_DECL_KW`, index `.lake/packages/mathlib-contrib-src/MathlibContrib` cleanly, move exact FQN `(c1)` ahead of basename `(b)`, gate `(b)` on `fileDeclaresAnything` + namespace/module compatibility, and remove unqualified cross-namespace `_SHORT` `(c2)` and non-declaring `(d)` fallbacks.
- [ ] Companion tooling & corpus follow-ups (`qou-2b8w`, `qou-lk0b`, `qou-ghia`, `qou-rlct`) resolve cleanly with 0 Category-1 misbindings.
- [ ] `prop:qou-canonical-action-scale` resolves to `QOU.CanonicalAction.proportional_iff` (not `SpiderMovePartition.lean`) and receives a cold independent 4-key `proof-narrative-lean-equiv` attestation.

## Progress Reconciliation (`2026-12-30T17:35Z`)
- Reconciliation (`2026-12-30T17:35Z` on `origin/main @ 50ff25cfb8c`): Local `litlfred/qou` 16-script post-`#21664` `meqou-*` root & FQN lookup migration **landed** via PR `#21734` (`976a2eb71b4` / `4c9bd1b7c85`), and companion corpus fixes `qou-2b8w` (`#21707`), `qou-lk0b` (`#21721`), `qou-rlct` Items 1–3 (`#21721` + `#21792`), and `qou-ghia` local scripts (`#21696`) are all landed. **Still open:** upstream `folio-assistant-sci/pipeline/lean-formal-ref.ts` (`resolveCanonicalFormal`) fix + platform repin.
