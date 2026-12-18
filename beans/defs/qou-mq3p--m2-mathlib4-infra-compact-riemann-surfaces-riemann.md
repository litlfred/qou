---
# qou-mq3p
$schema: bean/1.0.0
title: 'M2 [Mathlib4 Infra]: Compact Riemann Surfaces, Riemann–Roch, Hodge Decomposition & Complex Contour/Hadamard'
status: todo
type: feature
priority: high
tags:
    - lean
    - mathlib-gap
    - riemann-surfaces
    - complex-analysis
created_at: 2026-11-19T08:19:49Z
updated_at: 2026-12-01T16:05:50Z
parent: qou-dxbw
---

## Scope & Audit Metrics (`M2_RIEMANN_SURFACES_HODGE_CONTOUR`)

- **Source Witness:** `computations/audits/lean-axiom-field-and-mathlib-gap-audit.witness.json`
- **Mathlib4 Target Surface:** Compact Riemann surfaces, divisors & linear systems, Riemann–Roch & Serre duality, Hodge decomposition H^{1,0} + H^{0,1}, analytic Gauss–Bonnet 4*pi*(g-1), Weierstrass p-function, windingNumber / Cauchy residue / argument principle, and Hadamard entire-function factorization
- **Cross-Linked Existing Beans:** `qou-bmyx`, `qou-dgtf`, `qou-kp89`, `qou-n4pv`, `qou-nuxb`, `qou-wdgz`, `qou-z4jb`, `qou-c8p8`, `qou-rtxm`
- **Uninstantiated / Toy Carriers:** **16** (`7` uninstantiated `class`es, `9` uninstantiated `structure`s, `0` `TOY_ONLY_INSTANCE`) across `15` `.lean` files
- **Total `Prop` Fields:** `20`  |  **Downstream Theorem/Def Consumers:** `13`
- **Standalone `axiom` / `opaque` Declarations in Cluster:** `2` `axiom`, `5` `opaque`

---

## Concrete Mathlib4 / QOU Build Plan

1. **Winding Number, Argument Principle & Residue Theorem (`QOU/Mathlib/EllipticDivisorDegree.lean`, `ParallelogramContour.lean`):** Build piecewise-$C^1$ contour `windingNumber` and isolated-pole Cauchy residue theorem in Lean 4 to instantiate `HasArgumentPrinciple` and discharge `IsElliptic` divisor-degree zero.
2. **Compact Riemann Surface Divisors, Riemann–Roch & Riemann–Hurwitz:** Define compact 1D complex orbifolds/curves, meromorphic divisors $\mathrm{Div}(X)$, $\ell(D) - \ell(K - D) = \deg D + 1 - g$, and branched-cover Riemann–Hurwitz (`BringsRiemannHurwitzContext`, `SWPeriodResidue`).
3. **Hodge Decomposition $H^{1,0} \oplus H^{0,1}$, Analytic Gauss–Bonnet $4\pi(g-1)$ & Hadamard Factorization:** Instantiate `HodgeInvolution` on harmonic 1-forms, connect curvature integral $\int_\Sigma K\,dA = 2\pi\chi(\Sigma) = 4\pi(1-g)$, and wire Mathlib's Jensen/Nevanlinna API (`qou-bp5n`) toward `HasHadamardFactorization`.

---

## Top Priority Uninstantiated / Toy Carriers (Ranked by Consumer Count)

| Status | Kind | Carrier (`class` / `structure`) | Consumers | Prop Flds | Data Flds | Location (`folio/quantum-observable-universe/...`) |
|---|---|---|---:|---:|---:|---|
| `UNINST` | `structure` | `QOU.Brings.SWPeriodResidue` | 3 | 1 | 4 | `brings-surface/sw-period-residue-sum.lean:61` |
| `UNINST` | `structure` | `QOU.HodgeInvolution` | 2 | 1 | 1 | `lean/QOU/QuantumObservableUniverse/Structures.lean:102` |
| `UNINST` | `structure` | `QOU.HodgeInvolution` | 2 | 1 | 1 | `quantum-universes/categorical-hodge-star.lean:53` |
| `UNINST` | `class` | `QOU.ArchimedeanUniverse.BringsRiemannHurwitzContext` | 1 | 4 | 4 | `lean/QOU/ArchimedeanUniverse/brings_riemann_hurwitz.lean:40` |
| `UNINST` | `class` | `QOU.AlgebraicSubstrate.MacroscopicStabilityEquivalence` | 1 | 2 | 0 | `stochastic-mechanics/macroscopic-stability-equivalence.lean:143` |
| `UNINST` | `class` | `QOU.BraidKnot.AdelicCriticalLinePersistence` | 1 | 1 | 0 | `lean/QOU/BraidKnot/AdelicCriticalLinePersistence.lean:66` |
| `UNINST` | `class` | `QOU.Mathlib.EllipticDivisorDegree.HasArgumentPrinciple` | 1 | 1 | 0 | `lean/QOU/Mathlib/EllipticDivisorDegree.lean:217` |
| `UNINST` | `class` | `QOU.Mathlib.HadamardFactorization.HasHadamardFactorization` | 1 | 1 | 0 | `lean/QOU/Mathlib/HadamardFactorization.lean:321` |
| `UNINST` | `structure` | `QOU.CatHodgeInvolution` | 1 | 1 | 1 | `quantum-universes/categorical-hodge-star.lean:38` |
| `UNINST` | `structure` | `QOU.AlgebraicSubstrate.ClassicalRiemannZeta` | 0 | 2 | 1 | `stochastic-mechanics/classical-riemann-zeta.lean:33` |
| `SHIM_UNIN` | `class` | `QOU.BraidKnot.ClassicalRiemannHypothesis` | 0 | 1 | 0 | `lean/QOU/BraidKnot/ClassicalRiemannHypothesis.lean:36` |
| `UNINST` | `structure` | `QOU.QHarmonicForm` | 0 | 1 | 1 | `lean/QOU/QuantumObservableUniverse/Particles.lean:35` |
| `UNINST` | `structure` | `QOU.Torsion.DimensionOneReduction` | 0 | 1 | 1 | `lean/QOU/Torsion/TopologicalMass.lean:194` |
| `UNINST` | `structure` | `QOU.QHarmonicForm` | 0 | 1 | 1 | `quantum-observable-universes/fermion-boson-decomposition.lean:57` |
| `UNINST` | `structure` | `QOU.QHarmonicForm'` | 0 | 1 | 1 | `quantum-observable-universes/q-harmonic-form.lean:28` |
| `UNINST` | `class` | `QOU.EllipticStabilityLocus.EllipticStabilityLocus` | 0 | 0 | 2 | `predicted-spectra/elliptic-stability-locus.lean:41` |

---

## Standalone `axiom` / `opaque` Declarations in `M2_RIEMANN_SURFACES_HODGE_CONTOUR` (Sample up to 15)

- `opaque QOU.Archimedean.coeffEmbed` (`lean/QOU/Archimedean/WeierstrassProjection.lean:42`)
- `opaque QOU.Archimedean.weierstrassProjection` (`lean/QOU/Archimedean/WeierstrassProjection.lean:49`)
- `opaque QOU.Archimedean.weierstrassProjectionDeriv` (`lean/QOU/Archimedean/WeierstrassProjection.lean:57`)
- `axiom QOU.Archimedean.weierstrass_diff_eq_axiom` (`lean/QOU/Archimedean/WeierstrassProjection.lean:87`)
- `axiom parallelogramIntegral_inv_sub_eq_two_pi_i` (`lean/QOU/Mathlib/ParallelogramContour.lean:173`)
- `opaque QOU.EllipticStabilityLocus.WeierstrassFormHolds` (`predicted-spectra/elliptic-stability-locus.lean:33`)
- `opaque QOU.EllipticStabilityLocus.IntegerPointIdentificationHolds` (`predicted-spectra/elliptic-stability-locus.lean:38`)

## 2026-11-21 — W9: chart step, PR #8750

`QOU/RiemannSurface/ChartStep.lean`, sorry-free: point stabilisers of a finite holomorphic action (holomorphic in a chart at p) are cyclic, granted local effectiveness.

Open: the identity theorem on a connected Riemann surface (GAP `qou-4xht`, for Antigravity).


## 2026-11-22 — wave-2 sibling bring-riemann-gerbes (session_01Qmmkt7Jw9nSDCzSdsd8hLX)

The M2 chart step is now hypothesis-free for the stabiliser statement: branch `claude/riemann-identity-theorem-2026-11-22` (on top of PR #8750) proves the identity theorem on a connected Riemann surface (GAP qou-4xht) and `IdentityTheorem.isCyclic_stabilizer`: point stabilisers of a finite faithful holomorphic action are cyclic, from `MDifferentiable` alone, sorry-free, standard axioms. So `hcyc` of the genus-4 chain follows from holomorphy + faithfulness. Still open for χ = −6: the equivariant triangulation (qou-yslf / qou-m3tr step 3) and G2/G3 (qou-khmu, qou-w8es). The 6 is still not derived; this bean stays open.

## 2026-11-22 applicability review (wave-2 sibling bring-riemann-gerbes, session_01Qmmkt7Jw9nSDCzSdsd8hLX)

APPLIES. Premises checked against owner-rulings.md on origin/main (all rows to 2026-11-22: photon with fixed constant 1, γγ linking neutrality, derived quark charges, potential-energy sign, m_p = m_n at q = 1, gluon open, electron σ₀σ₁σ₀ with T(2,n) as backup, S₅ two-test rule, T(A) tangent algebra) and git log on the Lean/content paths since the last update. Pure Mathlib infrastructure; no physics premise. The chart/identity-theorem part is covered by #8750 + #9133; Riemann–Roch, Hodge and contour items untouched.



## 2026-11-23 — WS4 Consolidation Update (PR #9189)
- Consolidated `QOU/RiemannSurface/ChartStep.lean` + `QOU/RiemannSurface/IdentityTheorem.lean` (`#8750` + `#9133`, 14 theorems, 0 `sorryAx`) into Ready PR https://github.com/litlfred/qou/pull/9189 (`b5d39499b04`).

Progress update (post-merge): Constructive Algebra Package D (Slices 2 & 3: P1 Riemann-Roch, global residue-sum-zero, cellular Hodge & Dolbeault decomposition, and 8/8 inhabited RR/Hodge carriers) landed in PR #10737 (2c2ed8f53cbc); remaining M2 contour/Weierstrass/Hadamard slices stay open.

2026-12-15 (thread "Build Riemann-surface and Bring Lean layer", session_01Qmmkt6KbKDCAexMvPyNHc9): step 2 tranche: one-point Riemann–Roch on hyperelliptic curves y² = f, deg f = 2g+1, in MathlibExt/HyperellipticOnePointRiemannRoch.lean (PR #14757, issue #14755): dim L(n∞), ℓ(m∞) − ℓ((2g−2−m)∞) = m+1−g for all m, the ell fields of WeierstrassTheory, gaps 1,3,…,2g−1 and weight g(g−1)/2 at ∞, pole orders add. Not done: L(n∞) is defined by its standard basis, not derived from a function field. General compact-surface Riemann–Roch, Hodge, contour items still open.
