---
# qou-6f4w
$schema: bean/1.0.0
title: 'P1 [QOU Bridge Drain]: Discharge QOU Physics-Bridge Axiom-Field Classes, Shim Guards & Toy Instances'
status: todo
type: feature
priority: high
tags:
    - lean
    - qou-bridge-gap
    - axiom-field-audit
    - de-vacuification
created_at: 2026-11-19T08:19:51Z
updated_at: 2026-12-27T11:40:00Z
parent: qou-dxbw
---

## Scope & Audit Metrics (`QOU_BRIDGE_OR_PHYSICS_GAP`)

- **Source Witness:** `computations/audits/lean-axiom-field-and-mathlib-gap-audit.witness.json`
- **Cross-Linked Existing Epics:** `qou-6qbv` (*De-vacuify Lean :True carriers*), `qou-c8p8` (*close class field debt*), `08a2` (*keystone de-abstraction*), `qou-rtxm`
- **Uninstantiated / Toy Carriers:** **866** (`457` uninstantiated `class`es, `396` uninstantiated `structure`s, `13` `TOY_ONLY_INSTANCE`) across `647` `.lean` files
- **Total `Prop` Fields:** `1766`  |  **Downstream Theorem/Def Consumers:** `1394`
- **Standalone Physics/Bridge `axiom` / `opaque` Declarations:** `41` `axiom`, `53` `opaque`

---

## Concrete Discharge & Honesty Triage Plan

1. **Discharge Provable Algebraic / Rational-Certificate Bridges Now:**
   - Replace uninstantiated confinement LP/SDP premise carriers (`ConfinementSDPData`, `OperatorSelectionLP`, `ConfinementGradingCorrespondence`) on concrete nuclei/hadrons using the full-rank GPMT Gram completion + Two-Term Photon QED closed-form certificates (`QOU/Interactions/TwoTermPhotonGPMTConfinementSDP.lean`).
   - Instantiate `BringsEulerCharacteristicContext` (`euler_eq : eulerChar = -6` in `lean/QOU/ArchimedeanUniverse/brings_euler_characteristic.lean:103`) from explicit genus-4 Riemann–Hurwitz / cellular Euler count $2 - 2g = -6$ once `M2` lands.
   - Replace skeleton/toy instances (`TowerSummandRealization` in `lean/QOU/PhiQJSJ.lean:55`, `ClassicalLimitStpart`, `CemeteryGroupEmergence`, `ShellClosureNFTermCount`, `TensorGenerationFree`) with genuine non-zero algebraic realizations.
2. **Eliminate Unpinned `: Prop` & Free-Data Premise Laundering:**
   - Audit and repair the `34` carriers with unpinned `: Prop` fields and `43` shim-guarded carriers so every conditional theorem states its exact mathematical hypothesis rather than a free proposition variable.
3. **Explicitly Label Genuinely Open Conjectures (`§3b-cond`):**
   - For irreducible open physical conjectures (`WittenKappaGramDeterminant`, `BringZeroModeBlochClass`, `HorizonStructure` / `PNeqNP`, `BigBangHeatDeath`), keep explicit `Conjecture` naming and block-manifest `conditional` status rather than fabricating toy instances.

---

## Named Flagship Physics-Bridge Carriers

| Status | Kind | Carrier (`class` / `structure`) | Consumers | Prop Flds | Data Flds | Location (`folio/quantum-observable-universe/...`) |
|---|---|---|---:|---:|---:|---|
| `SHIM_UNIN` | `class` | `QOU.Archimedean.BringZeroModeBlochClass` | 1 | 1 | 0 | `lean/QOU/Archimedean/EmCouplingBringZeroMode.lean:306` |
| `UNINST` | `class` | `QOU.ArchimedeanUniverse.BringsEulerCharacteristicContext` | 5 | 1 | 2 | `lean/QOU/ArchimedeanUniverse/brings_euler_characteristic.lean:103` |
| `UNINST` | `class` | `QOU.ParticleInteractions.ConfinementSDPData` | 2 | 3 | 4 | `mass-theory/confinement-sdp.lean:17` |
| `TOY_ONLY` | `class` | `QOU.BraidKnot.ConfinementGradingCorrespondence` | 2 | 1 | 2 | `lean/QOU/BraidKnot/ConfinementGradingCorrespondence.lean:34` |
| `TOY_ONLY` | `class` | `QOU.PhiQJSJ.TowerSummandRealization` | 2 | 1 | 1 | `lean/QOU/PhiQJSJ.lean:55` |
| `SHIM_UNIN` | `structure` | `QOU.ComputationalHorizon.HorizonStructure` | 0 | 0 | 1 | `information-theory/computational-horizon.lean:243` |
| `UNINST` | `class` | `QOU.Information.QouPNeqNp` | 2 | 1 | 0 | `lean/QOU/Information/QouPNeqNp.lean:89` |

---

## Top 20 High-Consumer QOU Physics-Bridge Axiom Carriers

| Status | Kind | Carrier (`class` / `structure`) | Consumers | Prop Flds | Data Flds | Location (`folio/quantum-observable-universe/...`) |
|---|---|---|---:|---:|---:|---|
| `UNINST` | `structure` | `QOU.CategoricalQExtDeriv` | 20 | 2 | 5 | `lean/QOU/QuantumObservableUniverse/Instanton.lean:28` |
| `UNINST` | `structure` | `QOU.QuantumUniverse` | 16 | 7 | 9 | `lean/QOU/QuantumObservableUniverse/CategoricalFoundations.lean:210` |
| `UNINST` | `structure` | `QOU.CategoricalLagrangian` | 16 | 1 | 4 | `lean/QOU/QuantumObservableUniverses/QDifferentialGeometry.lean:69` |
| `UNINST` | `structure` | `QOU.AntipodeIndependence.FrobeniusHopfDataPreAxiom` | 15 | 3 | 8 | `lean/QOU/QuantumObservableUniverse/AntipodeIndependence.lean:53` |
| `UNINST` | `structure` | `QOU.Archimedean.GramMatrix` | 14 | 1 | 1 | `nuclear-interactions/gram-weighted-qvalue.lean:20` |
| `UNINST` | `structure` | `QOU.ComputationalHorizon.ResolutionTree` | 13 | 3 | 2 | `information-theory/computational-horizon.lean:63` |
| `UNINST` | `structure` | `QOU.BundleInitialConditions` | 13 | 1 | 1 | `measurement-observation/bundle-initial-conditions.lean:62` |
| `UNINST` | `structure` | `QOU.QuantumObservableUniverse` | 12 | 5 | 6 | `lean/QOU/QuantumObservableUniverse/CategoricalFoundations.lean:405` |
| `UNINST` | `structure` | `QOU.RecursiveBraneTower` | 12 | 5 | 1 | `lifting-and-descent/recursive-brane-tower.lean:27` |
| `UNINST` | `structure` | `QOU.Braiding.SpectralIdempotentData` | 12 | 2 | 1 | `mass-theory/hecke-markov-transition.lean:47` |
| `UNINST` | `class` | `QOU.AlgebraicSubstrate.QouObstructionReductionContext` | 11 | 7 | 6 | `lean/QOU/AlgebraicSubstrate/qou_obstruction_reduction.lean:52` |
| `UNINST` | `structure` | `QOU.BraidKnot.SpinInvolution` | 11 | 6 | 1 | `knots-particles-confinement/spin-involution.lean:33` |
| `UNINST` | `structure` | `QOU.BraidKnot.SpinInvolution` | 10 | 6 | 2 | `mass-theory/spin-involution-lp-dual-invariance.lean:70` |
| `UNINST` | `class` | `QOU.QBeta.StateIntegral.Recursion` | 10 | 5 | 0 | `lean/QOU/QBeta/StateIntegralRecursionLattice.lean:86` |
| `UNINST` | `structure` | `QOU.Archimedean.BetaDecayData` | 10 | 5 | 5 | `predicted-spectra/hadron-half-life.lean:50` |
| `UNINST` | `structure` | `QOU.Brings.ColorTubeCoordinates` | 10 | 4 | 9 | `brings-surface/color-tube-coordinates.lean:26` |
| `UNINST` | `structure` | `QOU.Torsion.ArchimedeanMassFormula` | 10 | 4 | 2 | `lean/QOU/ArchimedeanMassFormula.lean:56` |
| `UNINST` | `class` | `QOU.StandardModel.ThetaQCDFraming.BarInvolution` | 10 | 4 | 1 | `lean/QOU/StandardModel/ThetaQcdFramingCp.lean:73` |
| `UNINST` | `structure` | `QOU.WedderburnMass.FilteredAlgebra` | 10 | 3 | 1 | `mass-theory/curvature-rank-gb-stratification.lean:42` |
| `UNINST` | `structure` | `QOU.MassCore.CellularDepth.OrthIdem` | 10 | 2 | 0 | `mass-theory/cellular-depth-filtration.lean:72` |

---

## Standalone Physics-Bridge `axiom` / `opaque` Declarations (Sample up to 18)

- `opaque QOU.BraidKnot.tauM_n` (`braids-and-knots/markov-trace-inductive-limit.lean:51`)
- `axiom QOU.Archimedean.single_term_limit` (`climax-volume-mass/q-momentum.lean:132`)
- `axiom QOU.VertexAlgebra.AlgElement.embed_succ` (`climax-volume-mass/vertex-algebra-relations.lean:117`)
- `axiom QOU.VertexAlgebra.AlgElement.mul` (`climax-volume-mass/vertex-algebra-relations.lean:125`)
- `axiom QOU.VertexAlgebra.observability` (`climax-volume-mass/vertex-algebra-relations.lean:198`)
- `axiom QOU.VertexAlgebra.self_dual_curvature` (`climax-volume-mass/vertex-algebra-relations.lean:299`)
- `opaque QOU.AeonBoundary.AeonRecyclingHolds` (`information-theory/aeon-boundary-generates-chart.lean:31`)
- `opaque QOU.QuantumComputationalUniversality.QuadraticLevelHolds` (`information-theory/quantum-computational-universality.lean:51`)
- `opaque QOU.QuantumComputationalUniversality.QuantumUniversalityHolds` (`information-theory/quantum-computational-universality.lean:60`)
- `opaque QOU.QuantumComputationalUniversality.DescentDecompositionHolds` (`information-theory/quantum-computational-universality.lean:67`)
- `opaque QOU.QuantumComputationalUniversality.InformationContentHolds` (`information-theory/quantum-computational-universality.lean:73`)
- `axiom QOU.Torsion.neutron_mass_from_substrate_axiom` (`knots-particles-confinement/categorical-neutron.lean:71`)
- `axiom QOU.Torsion.proton_mass_from_substrate_axiom` (`knots-particles-confinement/categorical-proton.lean:69`)
- `opaque QOU.BraidsAndKnots.HeckeNormalForm` (`knots-particles-confinement/confinement-grading-correspondence-conditional.lean:50`)
- `opaque QOU.BraidsAndKnots.confinementLevel` (`knots-particles-confinement/confinement-grading-correspondence-conditional.lean:63`)
- `opaque QOU.BraidKnot.confined` (`knots-particles-confinement/confinement-phase-stratification.lean:42`)
- `opaque QOU.BraidKnot.mu` (`knots-particles-confinement/confinement-phase-stratification.lean:49`)
- `opaque QOU.BraidKnot.sigmaF` (`knots-particles-confinement/confinement-phase-stratification.lean:52`)


## 2026-11-23 Backlog Drain Batch 2 Audit (qou-j79y, claude/backlog-drain-batch2-20261123)
- **Audited against `origin/main` (`cfd526231ce`, including #9180..#9219):** Concrete LP/SDP, ChamberGS, and confinement-tower foundations landed on `origin/main` in `06253f4b4b4` (`lean/QOU/QBeta/ECatLPDualRadical.lean`), `e5e181fad21` (`lean/QOU/MathlibInfra/SymmetryReducedDualCertificate.lean`), `9ce8d04d27a` (`lean/QOU/MathlibInfra/NuclearChamberGS.lean`), `70e23fed87a` (5-layer confinement tower `qou-5lct`), and `ff6256eeed0` (`brings_euler_characteristic.lean` port); `BarInvolution` and `BigBangHeatDeath` each carry 1 instance declaration on `origin/main`.
- **Narrowed remaining open sub-problem (Rule 13a guard — stays open):** `TwoTermPhotonGPMTConfinementSDP.lean` is not on `origin/main`, and 0-instance bridge/conjecture classes `BringZeroModeBlochClass`, `BringsEulerCharacteristicContext`, `CemeteryGroupEmergence`, `ClassicalLimitStpart`, `ConfinementSDPData`, and `QouPNeqNp` (`0` instances on `origin/main`) plus toy-only carriers (`ConfinementGradingCorrespondence`, `TowerSummandRealization`) remain open.

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T23:31:27Z)
- **Holder:** ws1-precision (`487a37fa`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws1-precision`
- **Branch:** `claude/drain-6f4w-p1-provable-carriers-toy-discharge-20261128`



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 re-measure on main 088284e8f4 (T3-honesty drain, manager call; thread 'Pinpoint outstanding decay, binding and mass errors')
Not closed. Corpus axioms are 0, but the toy and uninstantiated bridge classes listed in its witness are not re-measured by any live script here; the trivially-inhabiting census lists 7 actionable unguarded constant-field instances (HasHoefsmitData, HasHe4ChannelActiveSet, R5FullWitness, HasFiniteLPDuality, CanonicalMarkovWeightsH3, MostowRigidity, LiftedCrossingLocality).

Corpus-wide on that commit (comments stripped, .lake excluded): 0 `axiom` declarations, 0 `sorry` in folio/quantum-observable-universe (real-sorry-scan: 7, all in the FothLeitner2003/Leitner2005 library folios); lean-self-assuming-audit 39 candidates (6 class-field, 1 conjunction, 32 rewrite-by-own-hypotheses); lean-vacuous-theorem-scan 0; lean-vacuous-existential-audit 0.



## 2026-12-19 17:40Z — re-measure on main 3368248bd4 (thread 'Re-scope Navier-Stokes singularity chain', cmsg_011bkBLBMGfXd4kzKFRJBWKu8w2Yv1KU8pRUdoJknV84hE)
Method: scripts/lean-carrier-inhabited-check.py (multi-line builder scan over folio/) on the 12 named flagship/toy carriers; scripts/trivially-inhabiting-instance-census.py over 11445 .lean.
- **Inhabited now (10 of 12):** BringsEulerCharacteristicContext (ofAdjunction, MassTheory/brings_euler_characteristic.lean:242; plus the (2,4,5) instances in Core/BridgeCarrierConstructiveDischarges.lean), ConfinementSDPData (twoByTwoSylvesterSDP, realConfinementSDP), ConfinementGradingCorrespondence (canonical over CommRing), TowerSummandRealization (kashaevVolumeRealisation, positiveCardRealisation), HorizonStructure, CemeteryGroupEmergence, ClassicalLimitStpart, ShellClosureNFTermCount, TensorGenerationFree, MostowRigidity.
- **Uninhabited (2), both honestly labelled conjectures, per plan item 3 — do NOT fabricate instances:** BringZeroModeBlochClass (block restated as conjecture 2026-12-11, qou-rfj2), QouPNeqNp (speculative-open-problems/p-vs-np-framing).
- **Census:** 11 constant-field instances, 10 unguarded, 5 consumed. Triage (agent verdicts): all 5 constants are forced/correct values, not laundering — HasHoefsmitData vacuum (0,0); HasHe4ChannelActiveSet xDD=xHe3n=yTp=0 forced by its own primal_saturating_unique/active_set_eq fields; HasFiniteLPDuality box multiplier w=0 in a certified LP; CanonicalMarkovWeightsH3 y111=0 (convention D kills (1^3)); MostowRigidity Unknot volume=0 (unknot complement is not hyperbolic).
- **One real defect found:** class MostowRigidity (Confinement/MostowRigidity.lean:42) encodes no Mostow content — its fields (volume>=0, some positive gap) are satisfied by any real pair, so mass_rigidity_of_mostow proves nothing about rigidity (claims-unencoded). Fixing it is a content change (owner ask): either encode volume as a topological invariant of the complement or rename to a plain volume-with-gap record.
- **Tooling gap:** computations/audits/lean-axiom-field-and-mathlib-gap-audit.witness.json has no producer in the tree (no script references it), so the 866/1766/1394 headline counts cannot be re-measured; they are stale as of 2026-11-19.
Bean stays open: the bulk 866-carrier scope is not re-measurable without a producer.



## 2026-12-19 18:10Z — producer added (PR #16042, issue #16041)
scripts/lean-axiom-field-audit.py regenerates the witness (syntactic; selftest controls). At main 3368248bd4: 2749 Prop-field carriers; inhabited 1148, conditional_only 74, toy_only 48, uninhabited 1479; axiom 0, opaque 84, sorry 5. Not one-to-one comparable with the 2026-11-19 figures. Mostow class fix awaiting owner card.

## 2026-12-19 — trivially-inhabiting census triage (thread 'Drain witness and exact-arithmetic hygiene beans')

`scripts/trivially-inhabiting-instance-census.py` on origin/main (2026-12-19 ~18:05Z) reports 11 instances that fill a field with constant content, 10 of them unguarded, **5 actionable** (down from 7 on 2026-12-15: R5FullWitness and LiftedCrossingLocality have dropped off). Each was read by hand:

| instance | constant field(s) | verdict | why |
|---|---|---|---|
| `HasHoefsmitData 0 0` (WedderburnMassFormula.lean:85) | numGenerators=0, V_std=0 | **legit** | the empty nucleus: no generators; the eigenvalue products are empty products = 1 |
| `HasHe4ChannelActiveSet` (he4-channel-active-set.lean:130) | xDD=xHe3n=yTp=0 | **legit** as zeros | forced by complementary slackness and the active set the instance's own proof fields certify. The census does not flag the separate issue that every numeric field is a hand-copied witness value |
| `HasFiniteLPDuality heckeTwoFrobeniusLP` (BridgeCarrierConstructiveDischarges.lean:349) | w=0 | **legit** | the box multiplier is zero at the certified optimum; feasibility and gap 0 are proved |
| `CanonicalMarkovWeightsH3.canonicalInstance` | y111=0 | **legit** | under convention D the (1³) weight vanishes (ocneanuWeight_conventionD_eq_zero_of_three_rows) |
| `MostowRigidity Unknot` (Confinement/MostowRigidity.lean:78) | volume=0 | **genuine defect, in the class rather than the zero** | volume 0 is right for the unknot. But `mostow_gap` is documented as a lower bound on the distance to the next volume in the hyperbolic-volume spectrum, and the class never states that property: `mostow_gap_pos` is the only constraint, so the instance's `mostow_gap := 1` is unconstrained, and `mass_eigenvalue_isolated` just restates the field. This is the `proof-claims-unencoded` shape. The fix changes math content, so it goes to the owner on a card |

Net: 4 legit, 1 real defect (MostowRigidity). No Lean changed.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

2026-12-22: claimed (thread "Clear stalled milestone items, part 1"). Owner card posted on MostowRigidity.mostow_gap: the class never states what the gap means, and 0.3 for 5_2 is wrong (SnapPy cusped census: nearest volumes 2.7818 and 2.9441 around 2.8281). Recommended: remove the field and its two statements to fsh-guts.

## 2026-12-22 slice merged, claim released
PR #17637 is on main: the one real defect found on 2026-12-22, the unproved Mostow volume gap, is removed. PR #17502 proved when HasFiniteLPDuality is inhabited.
Still open: the uninstantiated and toy bridge carriers in the list above.

## 2026-12-27 re-measure + producer split (thread 'Re-scope Navier-Stokes singularity chain', PR #20554)
Owner 2026-12-27 10:44Z: "pick up the follow on work and keep draining". Re-measured on main db2e9b722a with scripts/lean-axiom-field-audit.py (merged in #16042), refined in PR #20554:
- 3,973 carriers: inhabited 2,141, conditional_only 74, toy_only 41, uninhabited 1,717 = 781 assumptions (class, or `: Prop` structure with no explicit data) + 936 records (ordinary structures passed as arguments, e.g. HeckeParams 385 users; no global builder expected). The drain list is the 781.
- Toy pattern fixed: "trivial"/"vacuum" inside real names (compositionsTrivial_iff, toVerlindeVacuumRow) made 10 real classes read toy-only; 51 -> 41.
- Toy triage: none of the 41 has a result leaning on its toy instance; uses are only "the class has a model" conjuncts (e.g. weak-kms-passivity-and-neutron-lifetime-proof.lean, annular-blob-coulomb-and-sylvester-decay.lean).
- Mostow: the gap was removed on the owner ruling of 2026-12-22 (PR #17637); PRs #20193/#20313/#20262 (angle-structure volume max, Futer-Gueritaud metrics, Neumann CS half) do not supply Mostow content (volume as a pi_1 invariant).
Next: work the top-consumer assumptions (Kashaev VolumeConjecture 22, FlavorDressingFunctor 16, HyperbolicVolumeBridge 16, DyadicBirthdayLowerBound 11, TypeBFoldingCpt 11) one at a time: build, or confirm labelled conjecture. Bean stays open (rule 13a).

## 2026-12-27 Kashaev target, and a class the drift audits miss (thread 'Re-scope Navier-Stokes singularity chain')
- `QOU.Kashaev.VolumeConjecture` (22 users): an honest open conjecture class (kvc_holds for all braids is the open Kashaev-Murakami-Murakami statement, with 4_1 and Borromean anchors). It should stay unbuilt; disposition = labelled conjecture, nothing to drain.
- But its content-block sibling `mass-archimedean-realisation/kashaev-volume-conjecture.lean` redeclares the same FQN with a different field set (lacks the library's `pieceVol`, `pieceVol_nonneg`; adds an unused `PieceVolumeConjecture`), and the block's lean.ref resolves to the sibling first. Library field added 2026-11-30 (0deacaa8a9); sibling never followed.
- Generalised: 83 class/structure FQNs are declared both in the library and in a content-block sibling. 53 are textually identical, 30 diverge, 12 of those are LIVE (the block's lean.ref names that FQN): QFromEpsilon, CategoricalQConnection, CategoricalQExtDeriv, CategoricalTransport, Hadron, HigherForms, InstantonConnection, Kashaev.VolumeConjecture, QExponential, QHeatEquation, QYangMillsLevi, QuantumObservableUniverse (5 with different field sets; directions mixed, e.g. HigherForms' sibling has d_squared_zero the library lacks). scripts/mirror-drift-audit.py covers def/abbrev only (48 drifted), so this class/structure drift is unmeasured by any gate; qou-u87j's "live mirror drift 0" (2026-12-22) did not include these. Owner card posted on how to resolve (one definition per FQN, per the 2026-12-22 "One definition" ruling).

## 2026-12-27 census re-run on main (thread "Finish flavour mass PRs")
trivially-inhabiting-instance-census: 7 actionable. Same 5 forced constants as the 12-19 triage, plus TheoremA/TheoremB in MathlibExt/Polylogarithm.lean, whose `agrees_at` field was defined to be what it proved (empty). Removed in PR #20578 (issue #20575; owner tap 2026-12-27 11:05:29Z "Remove the empty fields"). Bean stays open.


## 2026-12-27 owner ruled (11:34Z) "One definition, best form wins" -> PR #20639 (issue #20637)
- 12 block copies retired to fsh-guts (bin 5acd41797a); library keeps the fuller form except HigherForms (block's d_squared_zero merged in). Block-only lemmas moved to the library. Lean cones green.
- Left: `dynamics-of-the-vacuum/q-logarithm.lean` still repeats QExponential (its block points at QLogarithm.inverse); 18 other drifted class/structure pairs whose block does not name them; mirror-drift-audit.py should learn class/structure (it checks defs only).

## 2026-12-27 batches (owner card 12:31Z "Fix all, in batches")
- PR 20660: mirror-drift-audit now compares structure/class/inductive bodies (tooling).
- PR 20714 batch 1 (7 blocks, 2 clashing claims renamed), PR 20728 batch 2 (10 blocks, 5 block files binned), PR 20742 batch 3 (last 9; SpinLabels.cat_dim made a function in QOU.Core.Structures; 4 same-name different objects renamed in the blocks). Stacked: 20639 -> 20714 -> 20728 -> 20742.
- Follow-up not done: library QOU.FluidDynamics.VorticityLowerBoundContext still has a Prop field plus witness (`vorticity_bounded_below`/`bound_active`).
