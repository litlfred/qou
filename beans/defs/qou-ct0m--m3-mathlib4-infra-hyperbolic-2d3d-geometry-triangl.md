---
# qou-ct0m
$schema: bean/1.0.0
title: 'M3 [Mathlib4 Infra]: Hyperbolic 2D/3D Geometry, Triangle Groups Δ(p,q,r), Mostow Rigidity & Ohtsuki Asymptotics'
status: todo
type: feature
priority: high
tags:
    - lean
    - mathlib-gap
    - hyperbolic-geometry
    - 3-manifolds
created_at: 2026-11-19T08:19:50Z
updated_at: 2026-12-22T22:28:45Z
parent: qou-dxbw
---

## Scope & Audit Metrics (`M3_HYPERBOLIC_UNIFORMIZATION_3MANIFOLDS`)

- **Source Witness:** `computations/audits/lean-axiom-field-and-mathlib-gap-audit.witness.json`
- **Mathlib4 Target Surface:** Hyperbolic 2D/3D manifolds, Fuchsian/Kleinian triangle groups Delta(p,q,r) & Poincare uniformization, Thurston hyperbolization & Mostow rigidity, Casson–Rivin constrained angle-structure concavity, SL(2,C) Chern–Simons invariant, and Ohtsuki stationary-phase / steepest-descent saddle-point asymptotics
- **Cross-Linked Existing Beans:** `qou-5gai`, `qou-322e`, `qou-h2mb`, `qou-i0sr`, `qou-m8xt`, `qou-sd8y`, `qou-6x4m`, `qou-c8p8`, `qou-rtxm`
- **Uninstantiated / Toy Carriers:** **60** (`41` uninstantiated `class`es, `16` uninstantiated `structure`s, `3` `TOY_ONLY_INSTANCE`) across `53` `.lean` files
- **Total `Prop` Fields:** `119`  |  **Downstream Theorem/Def Consumers:** `116`
- **Standalone `axiom` / `opaque` Declarations in Cluster:** `0` `axiom`, `1` `opaque`

---

## Concrete Mathlib4 / QOU Build Plan

1. **Hyperbolic 2D/3D Metric & Fuchsian Triangle Groups $\Delta(p,q,r)$:** Re-base `QOU/Archimedean/HyperbolicMetric.lean` on Mathlib's `UpperHalfPlane` Riemannian metric (`qou-sd8y`, `qou-m8xt`) and construct concrete Fuchsian $\Delta(2,3,5) / \Delta(2,4,5)$ fundamental domains & Poincaré uniformization.
2. **Casson–Rivin Constrained Angle-Structure Concavity & Gluing Completeness:** Prove strict concavity of $\sum \Lambda(\theta_i)$ on the affine gluing subspace (`AngleStructure`, `mlgp` Gap 3) and bridge `IdealTriangulation` to cusped 3-manifold volume invariance (`HyperbolicVolumeBridge`, Thurston/Mostow interface).
3. **1D/3D Saddle-Point / Stationary-Phase Estimates for Ohtsuki & Kashaev:** Formalize quantitative Euler–Maclaurin with constant term + quadratic saddle-point bounds to instantiate `OhtsukiAsymptotic` (`FiveTwoOhtsukiBridge.lean`) and `VolumeConjecture` on concrete knots.

---

## Top Priority Uninstantiated / Toy Carriers (Ranked by Consumer Count)

| Status | Kind | Carrier (`class` / `structure`) | Consumers | Prop Flds | Data Flds | Location (`folio/quantum-observable-universe/...`) |
|---|---|---|---:|---:|---:|---|
| `UNINST` | `class` | `QOU.MathlibExt.HyperbolicVolumeBridge` | 15 | 3 | 1 | `lean/QOU/MathlibExt/ManifoldVolumeBridge.lean:174` |
| `UNINST` | `structure` | `QOU.Archimedean.TorusKnot` | 7 | 3 | 2 | `lean/QOU/Archimedean/TorusKnotGenusFourUnique.lean:23` |
| `UNINST` | `class` | `QOU.Archimedean.FiveTwoOhtsukiBridge.OhtsukiAsymptotic` | 6 | 2 | 1 | `lean/QOU/Archimedean/FiveTwoOhtsukiBridge.lean:901` |
| `UNINST` | `class` | `QOU.Archimedean.IntegerStabilityContext` | 5 | 4 | 5 | `lean/QOU/Archimedean/integer_stability.lean:33` |
| `UNINST` | `class` | `QOU.Kashaev.VolumeConjecture` | 5 | 3 | 3 | `lean/QOU/Kashaev.lean:57` |
| `UNINST` | `structure` | `QOU.Optimization.AngleStructure` | 4 | 4 | 0 | `lean/QOU/Optimization/AngleStructureFeasibility.lean:83` |
| `UNINST` | `structure` | `QOU.Archimedean.IsHypMinimizer` | 4 | 2 | 1 | `lean/QOU/Archimedean/HyperbolicGeodesic.lean:87` |
| `UNINST` | `class` | `QOU.Kashaev.VolumeConjecture` | 4 | 2 | 2 | `mass-theory/kashaev-volume-conjecture.lean:51` |
| `UNINST` | `structure` | `QOU.BraidKnot.KnotAssignment` | 4 | 1 | 2 | `lean/QOU/BraidKnot/ZeqNRhoCorrection.lean:44` |
| `UNINST` | `class` | `QOU.BraidsKnots.AtomicJSJDecomposition` | 4 | 1 | 0 | `lean/QOU/BraidsKnots/LinearJSJVolume.lean:71` |
| `UNINST` | `structure` | `QOU.Archimedean.TypedGarsideElement` | 3 | 5 | 4 | `lean/QOU/Archimedean/TypedGarsideElement.lean:32` |
| `UNINST` | `structure` | `QOU.Archimedean.QMomentum` | 3 | 2 | 2 | `lean/QOU/Archimedean/QMomentum.lean:46` |
| `UNINST` | `class` | `QOU.Archimedean.PeriodMapWeightReduction.PeriodMapWeight` | 3 | 1 | 0 | `lean/QOU/Archimedean/PeriodMapWeightReduction.lean:85` |
| `UNINST` | `class` | `QOU.Knot.FigureEightVolume.VdVWhiteheadLemma4` | 3 | 1 | 0 | `lean/QOU/Knot/WhiteheadLinkScaffold.lean:135` |
| `UNINST` | `structure` | `QOU.Archimedean.BreitWheelerPairProduction` | 2 | 4 | 4 | `lean/QOU/Archimedean/BreitWheelerPairProduction.lean:24` |
| `UNINST` | `class` | `QOU.Archimedean.BorelProperTimeMoment.BindingKernelSchwingerRepresentation` | 2 | 3 | 0 | `lean/QOU/Archimedean/BorelProperTimeMoment.lean:217` |
| `SHIM_UNIN` | `structure` | `QOU.Archimedean.VolumeTowerDecomposition` | 2 | 3 | 4 | `lean/QOU/Archimedean/HyperbolicVolumeTranscendence.lean:300` |
| `UNINST` | `structure` | `QOU.Archimedean.SpectralRing` | 2 | 2 | 3 | `lean/QOU/Archimedean/EmSpectralCompleteness.lean:37` |
| `UNINST` | `structure` | `QOU.Archimedean.CSEvaluationFaithful` | 2 | 2 | 2 | `lean/QOU/Archimedean/HyperbolicVolumeTranscendence.lean:401` |
| `UNINST` | `structure` | `QOU.Archimedean.TauS5EquivarianceReduction.GeneratorIntertwiner` | 2 | 2 | 1 | `lean/QOU/Archimedean/TauS5EquivarianceReduction.lean:91` |

---

## Standalone `axiom` / `opaque` Declarations in `M3_HYPERBOLIC_UNIFORMIZATION_3MANIFOLDS` (Sample up to 15)

- `opaque QOU.AlgebraicSubstrate.GBDepthPeriodCorrespondence.Hyperbolic3Manifold` (`mass-theory/gb-depth-period-correspondence.lean:130`)

## Active Lease (`qou-s028` Write-Ahead, 2026-11-28T23:31:27Z)
- **Holder:** ws3-l2-physics (`d24ec6e1`)
- **Worktree:** `/Users/litlfred/space_cats/qou-wt/ws3-l2-physics`
- **Branch:** `claude/drain-ct0m-hurwitz-84-triangle-groups-20261128`



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

Progress update (post-merge): Hurwitz 84(g-1) bound, Von Dyck triangle groups & g=4 Bring 120 optimality slice landed in PR #10247 (22d5bbba7ac); remaining M3 hyperbolic/Mostow/Ohtsuki carriers stay open.


## 2026-12-15 — hyperbolic library map (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Partly folded: P4/P5 deliver the Poincare polyhedron part (ideal tetrahedral gluings, cusp completeness, fundamental domain). Triangle groups, Mostow rigidity and Ohtsuki asymptotics are out of the library plan. Stays open.

## 2026-12-15 — P5 delivered (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Poincare-polyhedron part delivered: P4h #14921 (fundamental domain), P5 #14934 (instance). Triangle groups, Mostow rigidity and Ohtsuki asymptotics stay open.

## 2026-12-19 claim + result (thread "Write contact weight as a Turaev-Viro trace")
Claimed (backup qou-eao2). Re-ran the gap audit: AngleStructure (QOU/Observations/AngleStructureFeasibility.lean) is still uninhabited, and its sufficiency carrier `AngleStructureFeasibilityContext` has no consumers.
Finding: that carrier's field is FALSE as a general statement, so it cannot be Rivin's theorem. Counterexample, sorry-free and lean-direct exit 0 (axioms propext, Classical.choice, Quot.sound): V = Fin 2, E = Fin 5, star 0 = {0,1,2}, star 1 = all five. Hall expansion holds (3>2, 5>2, 5>4, by decide), yet vertex sums force A3 + A4 = 0, contradicting positivity. So `¬ Nonempty (AngleStructureFeasibilityContext (Fin 2) (Fin 5) R starCex pi hpi)` for every ordered ring R. The model lets an edge meet any number of vertices; Rivin's setting (each edge meets two vertices, and the cutset condition rather than Hall expansion) is not what the class states.
File: /mnt/project-files/handoff/ct0m-rivin-carrier-counterexample-2026-12-19.lean. Math PR waits on owner card.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

2026-12-22 claimed (thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE). The counterexample file named above is no longer in /mnt/project-files/handoff, so I wrote it again: /mnt/project-files/r5-f6a-work/RivinCarrierCounterexample.lean, compiled with no sorry (propext, Classical.choice, Quot.sound). not_feasibilityContext: with star 0 = {0,1,2}, star 1 = {0,1,2,3,4} the class AngleStructureFeasibilityContext has no instance over any ordered commutative ring, so its field cannot be Rivin's theorem as stated. Landing it, and restating the class, waits on an owner card.

2026-12-22: the edge-count expansion assumption is refuted in Lean and its class retired to fsh-guts (issue #17476).

## 2026-12-22 slice merged, claim released
PR #17502 is on main: the edge-count expansion assumption is refuted by a counterexample and its class is in fsh-guts.
Still open: the rest of the M3 plan (triangle groups, Mostow rigidity itself, Ohtsuki asymptotics).
