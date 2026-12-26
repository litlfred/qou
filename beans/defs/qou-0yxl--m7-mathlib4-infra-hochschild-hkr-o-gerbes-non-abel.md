---
# qou-0yxl
$schema: bean/1.0.0
title: 'M7 [Mathlib4 Infra]: Hochschild HKR, O^×-Gerbes, Non-Abelian 2-Stokes, Surreal Transfer, q-Borel & Conic SDP Duality'
status: todo
type: feature
priority: high
tags:
    - lean
    - mathlib-gap
    - homological-algebra
    - convex-duality
created_at: 2026-11-19T08:19:50Z
updated_at: 2026-12-22T22:28:45Z
parent: qou-dxbw
---

## Scope & Audit Metrics (`M7_HOCHSCHILD_GERBES_STOKES_QBOREL_SDP`)

- **Source Witness:** `computations/audits/lean-axiom-field-and-mathlib-gap-audit.witness.json`
- **Mathlib4 Target Surface:** Hochschild homology/cohomology HH_* & HKR isomorphism, O^x-gerbe cohomology & spectral sequences, manifold differential k-forms / contact forms & Yekutieli non-abelian Stokes 2-holonomy, Conway surreal / Hahn / hyperreal transfer, q-Gevrey / q-Borel–Laplace / Ramis–Sauloy alien derivations, Carleman–Frechet–Shohat moment determinacy, and conic SDP strong duality under Slater / Goldman–Tucker strict complementarity
- **Cross-Linked Existing Beans:** `qou-a8rj`, `qou-6ers`, `qou-ghc6`, `qou-jvua`, `qou-vspi`, `qou-pan0`, `qou-7b7v`, `qou-x1rm`, `qou-yc05`, `qou-9h4t`, `hypr`, `qou-c8p8`, `qou-rtxm`
- **Uninstantiated / Toy Carriers:** **138** (`63` uninstantiated `class`es, `71` uninstantiated `structure`s, `4` `TOY_ONLY_INSTANCE`) across `97` `.lean` files
- **Total `Prop` Fields:** `271`  |  **Downstream Theorem/Def Consumers:** `328`
- **Standalone `axiom` / `opaque` Declarations in Cluster:** `3` `axiom`, `32` `opaque`

---

## Concrete Mathlib4 / QOU Build Plan

1. **Hochschild Homology $HH_\bullet$, Čech/Gerbe Cohomology & Spectral Sequences:** Instantiate `Cover` & `Refines` (`QOU/MathlibExt/CechColimit.lean`, 56 combined consumers), `LES` (`LongExactSequence.lean`, 12 consumers), `SpectralSequencePage`, and $\mathcal{O}^\times$-gerbe 2-cocycle classes.
2. **Manifold Differential $k$-Forms, Contact Structures & Non-Abelian 2-Stokes:** Extend Mathlib's normed-space `DifferentialForm` to smooth manifolds (`qou-jvua`, `qou-ghc6`) to instantiate `ContactForm`, `CoreLeviFormContext`, and Yekutieli multiplicative-integral 2-holonomy.
3. **Surreal/Hyperreal Transfer, $q$-Borel/Carleman Moment Determinacy & Conic SDP Strong Duality:** Instantiate `SurrealField` (`AppendixSurreals/Basic.lean`, 29 consumers) via Mathlib `Hyperreal` (`hypr`), formalize $q$-Gevrey / Ramis–Sauloy `AlienDerivationSystem` & Stone–Weierstrass compact-support `StieltjesDeterminate`, and build finite-dimensional conic/SDP Slater duality (`HasFiniteLPDuality`, `StrictComplementarityPair`).

---

## Top Priority Uninstantiated / Toy Carriers (Ranked by Consumer Count)

| Status | Kind | Carrier (`class` / `structure`) | Consumers | Prop Flds | Data Flds | Location (`folio/quantum-observable-universe/...`) |
|---|---|---|---:|---:|---:|---|
| `UNINST` | `structure` | `QOU.CentralExtension.CechGerbe.Cover` | 45 | 1 | 2 | `lean/QOU/MathlibExt/CechColimit.lean:96` |
| `UNINST` | `class` | `QOU.AppendixSurreals.SurrealField` | 29 | 8 | 3 | `lean/QOU/AppendixSurreals/Basic.lean:54` |
| `UNINST` | `class` | `QOU.AppendixSurreals.QCollatz` | 15 | 9 | 5 | `lean/QOU/AppendixSurreals/QCollatz.lean:65` |
| `UNINST` | `structure` | `QOU.Mathlib.LongExactSequence.LES` | 12 | 2 | 0 | `lean/QOU/Mathlib/LongExactSequence.lean:70` |
| `UNINST` | `structure` | `QOU.CentralExtension.CechGerbe.Cover.Refines` | 11 | 2 | 1 | `lean/QOU/MathlibExt/CechColimit.lean:106` |
| `UNINST` | `structure` | `MvPolynomial.SubmultSeminorm` | 10 | 5 | 0 | `lean/QOU/Mathlib/RothAuxiliaryPolynomial.lean:460` |
| `UNINST` | `structure` | `QOU.Machinery.CoxeterParabolic.MarkedPair` | 8 | 2 | 2 | `lean/QOU/Machinery/HeckeTauAssignmentGroupoidFunctor.lean:128` |
| `UNINST` | `class` | `QOU.MathlibExt.FrechetShohat.CarlemanDeterminacyStieltjes` | 7 | 1 | 0 | `lean/QOU/MathlibExt/FrechetShohat.lean:232` |
| `UNINST` | `structure` | `QOU.Archimedean.YekutieliObstructionData` | 6 | 2 | 3 | `lean/QOU/Archimedean/yekutieli_leading_coefficient.lean:90` |
| `UNINST` | `structure` | `QOU.AlgebraicSubstrate.LeviFormDefect` | 6 | 1 | 2 | `brings-surface/levi-form-defect.lean:94` |
| `UNINST` | `structure` | `QOU.Mathlib.BarGradedCollapse.BarInvolution` | 6 | 1 | 1 | `lean/QOU/Mathlib/BarGradedCollapse.lean:62` |
| `UNINST` | `structure` | `QOU.Torsion.IdempotentEndomorphism` | 6 | 1 | 1 | `lifting-and-descent/descent-eigenspaces.lean:26` |
| `SHIM_UNIN` | `structure` | `QOU.QuToQou` | 5 | 3 | 6 | `lifting-and-descent/qu-to-qou.lean:74` |
| `UNINST` | `structure` | `QOU.LiftingDescent.BBStratification.SpectralSequence` | 5 | 2 | 1 | `lean/QOU/LiftingDescent/BBStratification.lean:100` |
| `UNINST` | `structure` | `QOU.Torsion.CosimplicialCrossedGroupoid` | 5 | 2 | 5 | `lean/QOU/Torsion/YekutieliTriple.lean:112` |
| `UNINST` | `class` | `QOU.AppendixSurreals.VacuumEpsilon'` | 5 | 1 | 0 | `lean/QOU/AppendixSurreals/Conjectures.lean:410` |
| `UNINST` | `structure` | `QOU.Archimedean.SurrealPrune.SqueezeGrading` | 5 | 1 | 0 | `lean/QOU/Archimedean/SurrealGradingPrune.lean:103` |
| `UNINST` | `structure` | `QOU.CentralExtension.CechGerbe.TwistedCocycle` | 5 | 1 | 0 | `lean/QOU/MathlibExt/CechGerbe.lean:233` |
| `UNINST` | `class` | `QOU.ShellCondensation.HomologicalConjecture` | 5 | 1 | 1 | `mass-endomorphism/homological-shell-condensation.lean:59` |
| `UNINST` | `class` | `QOU.Archimedean.YekutieliStokesNormalisation` | 4 | 2 | 1 | `lean/QOU/Archimedean/yekutieli_leading_coefficient.lean:221` |

---

## Standalone `axiom` / `opaque` Declarations in `M7_HOCHSCHILD_GERBES_STOKES_QBOREL_SDP` (Sample up to 15)

- `opaque QOU.AppendixSurreals.B1HyperbolicRowsTheorem.BlochSuslinRegulator` (`lean/QOU/AppendixSurreals/B1HyperbolicRowsTheorem.lean:64`)
- `opaque QOU.AppendixSurreals.B1HyperbolicRowsTheorem.VanDerVeenVolumeConjecture` (`lean/QOU/AppendixSurreals/B1HyperbolicRowsTheorem.lean:69`)
- `opaque QOU.AppendixSurreals.B1HyperbolicRowsTheorem.B1HoldsAt` (`lean/QOU/AppendixSurreals/B1HyperbolicRowsTheorem.lean:73`)
- `axiom QOU.AppendixSurreals.B1HyperbolicRowsTheorem.b1_holds_at_row` (`lean/QOU/AppendixSurreals/B1HyperbolicRowsTheorem.lean:83`)
- `opaque QOU.AppendixSurreals.QOU_FrobeniusPairing` (`lean/QOU/AppendixSurreals/Conjectures.lean:150`)
- `opaque QOU.AppendixSurreals.QOU_ObservabilityNorm` (`lean/QOU/AppendixSurreals/Conjectures.lean:155`)
- `opaque QOU.AppendixSurreals.QOU_VacuumEnergy` (`lean/QOU/AppendixSurreals/Conjectures.lean:161`)
- `opaque QOU.BraidKnot.StrictlyFeasible` (`lean/QOU/BraidKnot/ConfinementPhaseStratification.lean:92`)
- `opaque QOU.BraidKnot.ExplicitCentralIdempotent.SYT` (`lean/QOU/BraidKnot/ExplicitCentralIdempotent.lean:42`)
- `opaque QOU.BraidKnot.ExplicitCentralIdempotent.centralIdempotent` (`lean/QOU/BraidKnot/ExplicitCentralIdempotent.lean:74`)
- `opaque QOU.BraidKnot.S5bbGeometricIndex.Manifold5` (`lean/QOU/BraidKnot/S5bbGeometricIndex.lean:24`)
- `opaque QOU.BraidKnot.S5bbGeometricIndex.VectorField` (`lean/QOU/BraidKnot/S5bbGeometricIndex.lean:25`)
- `opaque QOU.BraidKnot.S5bbGeometricIndex.WenzlWeights` (`lean/QOU/BraidKnot/S5bbGeometricIndex.lean:26`)
- `opaque QOU.BraidsKnots.AtomicKnot` (`lean/QOU/BraidsKnots/LinearJSJVolume.lean:13`)
- `opaque QOU.BraidsKnots.Vol` (`lean/QOU/BraidsKnots/LinearJSJVolume.lean:21`)

## Progress Update (2026-11-28)
- Landed `MathlibExt/MagnusChenAndAssociatorConjugation.lean` (1,399 lines) via PR #10220 (`6e0070874031`) (`6e007087403154ee30d0799178fb530be3d32fca`).

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T23:31:27Z)
- **Holder:** ws8-thetak-gerbes (`8b8d6ac5`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws8-thetak-gerbes`
- **Branch:** `claude/drain-0yxl-hochschild-complex-hkr-morita-20261128`



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-11-29 — Slice 2 merged (#10287)
HochschildCochainCupAndGerstenhaber.lean on main. Everything else in M7 remains (Čech LES, gerbes, k-forms, 2-Stokes, surreal transfer, q-Borel, Carleman, conic SDP).

Progress update (post-merge): Slice 1 simplicial Hochschild complex, Morita HH_0 invariance & characteristic-free HKR landed in PR #10257 (f3c37a75eab) alongside Slice 2 (#10287, e5ece650380); remaining M7 items stay open.

## 2026-12-19 18:5x — claimed (thread "Prove TL normal forms are a basis", session_0151ZZJzzBmrxzJFkLCriZmQ)
Slice chosen: finite LP strong duality, so that `HasFiniteLPDuality` (ToricConicOpt/LpDualityHypothesisClass.lean) gets a general instance theorem: every feasible and bounded `OperatorSelectionLP` has an optimal pair with zero gap. At present it is discharged only for the one certified 2×2 LP in BridgeCarrierConstructiveDischarges. Literature first: Mathlib has Farkas only for closed (proper) cones, with no polyhedral closedness and no finite LP duality; Dvořák–Kolmogorov (arXiv 2409.08119) prove it via Fourier–Motzkin. Backup: qou-skn4.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed: finite LP strong duality slice
Proved in Lean, not yet in the repo: QOU.BraidKnot.OperatorSelectionLP.nonempty_hasFiniteLPDuality_iff (HasFiniteLPDuality is inhabited exactly when the primal is feasible and bounded below), with attainment of the minimum from closedness of finitely generated cones. Compiles on v4.24 with no sorry; axioms propext, Classical.choice, Quot.sound. File kept at /mnt/project-files/lp-strong-duality/OperatorSelectionStrongDuality.lean until the owner answers the card for the math PR. The rest of M7 (gerbes, Carleman, q-Borel, conic SDP) is not covered by this claim.
Session: https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE

2026-12-22: LP strong duality slice goes in with issue #17476 (nonempty_hasFiniteLPDuality_iff).

2026-12-22: PR #17502. The duality proof now uses Farkas' lemma on one system in (x, l), with no attainment or limit argument.

## 2026-12-22 slice merged, claim released
PR #17502 is on main: finite LP duality holds exactly when the primal is feasible and bounded below.
Still open: gerbes, Carleman, q-Borel and conic SDP duality.

## 2026-12-26 follow-up to #17502 (not a claim)
For the operator-selection LP the "bounded below" hypothesis is automatic (`x ≥ -M` and `Σx = n` give a box), so the class is inhabited exactly when the primal is feasible: `nonempty_hasFiniteLPDuality_iff_feasible`, sorry-free, standard axioms. Branch `claude/operator-lp-strong-duality-2026-12-26` (46226d0560), thread "Prove TL normal forms are a basis"; PR waits on the owner's card.
