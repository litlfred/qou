---
# qou-b84o
$schema: bean/1.0.0
title: 'GAP (D): Vol(5_2) is blocked on a missing DEFINITION of hyperbolic volume'
status: completed
type: task
priority: normal
tags:
    - parked
    - reorg-2026-10-04
created_at: 2026-08-31T04:01:44Z
updated_at: 2026-12-15T17:40:00Z
parent: qou-rtxm
---


## The gap is a DEFINITION, not a proof

`QOU/Archimedean/BlochWignerLobachevsky.FiveTwoTriangulation` is the last
non-analytic input to `FiveTwoOhtsukiBridge.volume_conjecture_five_two_cLiTwoExt`.
Its three fields are:

    shape_im_pos    : 0 < shape.im
    shape_root      : fiveTwoSaddleCubic shape = 0
    vol_eq_three_D  : vol = 3 * BlochWigner_lob shape

The first two are **already theorems** (`conj_inv_is_five_two_shape`), and as of
2026-08-31 the shape they need is proved to exist (`exists_isOhtsukiShape`). The
third *defines* `vol`. So the class is **satisfiable at a derived `vol`** — the
probe typechecks (recorded on the class docstring and in bean `qou-6x46`), and it
is deliberately not committed as an instance.

**That is the whole point.** There is no proposition left to prove here. What is
missing is a formal object for `vol` to *be*: "the hyperbolic volume of the `5₂`
knot complement". Until such an object exists, `vol` is a free real parameter and
the class only says how the corpus chooses to pin it.

## What that object would require, measured against Mathlib at rev `f897ebcf`

Checked 2026-08-31. Mathlib has **none** of:

* hyperbolic 3-space. `Mathlib/Analysis/Complex/UpperHalfPlane/` is the
  **2-dimensional** hyperbolic plane, built for modular forms — `Metric.lean`
  gives it the hyperbolic metric, and nothing extends to `ℍ³`;
* ideal tetrahedra, ideal triangulations, or their volume;
* a Riemannian volume form. `Mathlib/Geometry/Manifold/Riemannian/` has `Basic`
  and `PathELength` — metrics and path length — and no volume;
* knots as embedded circles, knot complements, or any 3-manifold theory;
* Mostow rigidity or anything of Thurston's (zero grep hits corpus-wide in
  Mathlib for `Mostow`, `Thurston`, `hyperbolic volume`, `ideal tetrahedron`).

So this is not "a hard theorem nobody has formalized". It is **an entire absent
subject area**, and the chain from `Riemannian metric` to `Vol(S³∖5₂)` is a
multi-year Mathlib project, not a QOU bean.

## What the corpus DOES have, so the bean is not overstated

The combinatorial/analytic half is substantially built, and none of it is
blocked by the above:

* `QOU/Knot/FlatTetrahedra.lean` — `SatisfiesEdgeEquations`, shape parameters
  `(z, 1/(1−z), 1 − 1/z)`;
* `QOU/Knot/GeneratedGluing.lean` + `GluingBridge.lean` (bean `qou-glhi`) — 312
  edge identities in cleared form, bridged to the product form;
* `QOU/Knot/AngleStructureUniqueness.lean` — Rivin Thm 1.4 uniqueness via strict
  concavity, over `QOU/Archimedean/IdealTetrahedronVolumeConcave.tetVol_strictConcaveOn`;
* `QOU/Knot/RivinConcavitySimplex.lean` — concavity for a whole triangulation
  (`strictConcaveOn_totalVol`), landed this session;
* `QOU/Knot/FigureEightVolume*.lean`, `BorromeanVolume.lean`,
  `FiveTwoVolumeConstant.lean` — the Λ-sum volumes as **defined** quantities.

All of that reasons about `BlochWigner_lob` and `tetVol` **as definitions**. It
can prove they are concave, that the critical point is unique, that the gluing
equations hold at the shape — everything except that the number so defined is a
Riemannian volume, because there is no Riemannian volume to compare it to.

## Consequence for how the residue should be described

Do **not** say "(A) and (D) are the two remaining axioms" as if symmetric:

* **(A) `OhtsukiAsymptotic`** — a genuine unproved *theorem* (Ohtsuki 2016,
  published). No instance is constructible. Decomposable; see bean `qou-vlow`.
* **(D) `FiveTwoTriangulation`** — no unproved proposition at all. An instance
  *is* constructible; what is missing is a *referent* for `vol`. Not
  decomposable, and not worth attacking from inside this corpus.

**Recommendation: park (D) permanently** and stop counting it as work. The honest
statement of the corpus's `5₂` result is: *conditional on Ohtsuki's Theorem 1.1,
the growth rate of the Kashaev invariant converges to `3·D(y₊)`* — with
`3·D(y₊) = Vol(5₂)` a numerical identification (50 dps, residual `4.9e-50`) that
Lean cannot state.

## 2026-11-17 — `5₂` Ideal Triangulation Cross-Ratio & Shape Cubic Algebra (`litlfred/qou#8237`)
- Formalized `ideal_tet_cross_ratio_product_cleared`, `five_two_symmetric_triangulation_vol_eq_three_D`, and `five_two_shape_cubic_reduction` over generic `CommRingOps R` in `folio/quantum-observable-universe/lean/QOU/Foundations/BarConditionHyperbolicSphericalMetric.lean` (wired into `QOU.lean`, `0` `sorry`, `0` warnings, `0` vacuity advisories, commit `62b14488de4f16d02964a9976964f16ed12bcdcd`, PR [https://github.com/litlfred/qou/pull/8237](https://github.com/litlfred/qou/pull/8237)).
- Kept `status: in-progress` per no-unilateral-closure policy.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-07 — triage (thread "Build the Lean and Mathlib foundations", milestone qou-rtxm)
Applied the recorded recommendation (coordinator relay, 2026-12-07 16:33Z; reversible bookkeeping, no content change). Parked: Lean has no definition of hyperbolic volume (see above). The honest statement stays conditional on Ohtsuki Thm 1.1, with 3·D(y₊) = Vol(5₂) a labelled numerical identification. Status draft + tag parked; qou-5gai tracks the volume infra.


## 2026-12-07 — hypvol lane (milestone qou-rtxm): the volume of H³/Γ is now DEFINED (PR #13013, issue #13008)

Branch `claude/rtxm-hypvol-20261207`, draft PR https://github.com/litlfred/qou/pull/13013. All new declarations `#print axioms` = `[propext, Classical.choice, Quot.sound]`; no `sorry`, no new axiom; pinned in `scripts/lean-axiom-guard.py`.

* `QOU/Core/MobiusDivisionRing.lean` (ring-first): `mob g w = (aw+b)(cw+d)⁻¹` over any ring, composition law `mob_mul`, Bruhat decomposition.
* `QOU/Core/RileyParabolicRepresentation.lean` (ring-first): Riley 4₁ relation at ω²+ω+1=0, 5₂ relation at u³−u²+2u−1=0; 4₁ face pairings of T₁=(∞,−ω,0,1), T₂=(∞,−1,0,ω) and both edge cycles (length 6, identity).
* `QOU/Transcendental/MassTheory/HyperbolicMobiusAction.lean`: Poincaré extension of SL(2,ℂ) to H³ via quaternions; `poincareExt_mul`, `hypVolume_poincareExt_image` (every element of SL(2,ℂ) preserves `hypVolume`).
* `QOU/Transcendental/MassTheory/HyperbolicManifoldVolume.lean`: `quotientVolume Γ := covolume Γ ℝ³ hypVolume` for Γ ≤ SL(2,ℂ) countable; well defined (`hypVolume_eq_of_isFundamentalDomain`, `quotientVolume_eq`); placed ideal tetrahedra give Σ Λ-sums / Σ D(zᵢ) (`quotientVolume_eq_sum_lob`, `quotientVolume_eq_sum_D`); non-vacuity via the parabolic slab (`isFundamentalDomain_slab`).
* `QOU/Transcendental/MassTheory/KnotComplementVolume.lean`: Riley holonomies `rileyHolonomy₄₁`, `rileyHolonomy₅₂` from the presented knot groups; `quotientVolume_figureEight : quotientVolume rileyGroup₄₁ = ofReal VOL_4_1` under class `FigureEightFundamentalDomain`; `quotientVolume_fiveTwo` and `fiveTwoTriangulation_quotientVolume` (FiveTwoTriangulation y₁ vol with vol := the volume of H³/rileyGroup₅₂) under class `FiveTwoFundamentalDomain`. Both classes are Prop-valued, carry no volume, have NO instance.

Still named (not proved): Poincaré polyhedron theorem for the 4₁ domain (and AE-disjointness of T₁,T₂, elementary), the 5₂ fundamental domain, Riley faithfulness, Mostow rigidity.

* Update 18:40Z: T₁, T₂ disjointness is now PROVED (`figureEightT₁_disjoint_T₂`); the 4₁ named hypothesis `FigureEightFundamentalDomain` carries only `isFundamentalDomain`. Head a1c4e90b76d3f76c67c91c377b871c18e6d14978.

## 2026-12-07 — hypvol2 lane (milestone qou-rtxm): explicit 4₁ / 5₂ triangulations; one shared named Poincaré theorem (draft PR #13126, issue #13125, stacked on #13013)

Branch `claude/rtxm-hypvol2-20261207`, head e527b53f21b1c1b555d53b4612da5796c1508061. All 268 new theorems/instances `#print axioms` ⊆ `[propext, Classical.choice, Quot.sound]`; no `sorry`, no new axiom; 39 pins in `scripts/lean-axiom-guard.py`. KG check PASS.

* `QOU/Core/IdealGluingCombinatorics.lean`, `QOU/Core/RileyIdealTriangulations.lean` (ring-first): 4₁ over ℤ[ω] (2 tets), 5₂ over ℤ[u], u³−u²+2u−1=0 (3 tets of shape 1−u, vertices in ℤ[u]); pairings as words in X^{±1}, Y^{±1}; face-to-face (`figFace`, `ftFace`), cusp potential (`figCusp`, `ftCusp`), edge periods 7,6,7,6,5,5 (5₂) / 6,6,6,6 (4₁) all decided.
* `QOU/Transcendental/MassTheory/IdealPoincarePolyhedron.lean`: the ONE named class `IdealPoincarePolyhedron` (Poincaré, ideal tetrahedral form; Maskit 1971, Epstein–Petronio 1994, Ratcliffe §11.2), hypotheses `PlacedIdealGluing.Conditions`.
* `QOU/Transcendental/MassTheory/KnotComplementPoincare.lean`: `D41_conditions`, `D52_conditions` fully proved (angle sums 2π incl. `fiveTwo_two_alpha_three_beta`, holonomy 1 in SL(2,ℂ), cusp, connectivity, consistency); `D41_pairGroup`, `D52_pairGroup` (pairings generate Riley's image); instances `figureEightFundamentalDomain_of_poincare`, `fiveTwoFundamentalDomain_of_poincare` (root u₀ = 1 − y₁). Round-1 classes kept.

Still named: only `IdealPoincarePolyhedron` (needs the developing map / completeness → covering for H³; not in Mathlib or the corpus). Goal 3 (a special case proved) not reached. Narrative change proposed in the PR body only.

## 2026-12-15 — P5 delivered (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Vol(5_2) is now an unconditional theorem: `quotientVolume_fiveTwo_proved : quotientVolume (rileyGroup₅₂ hu₀) = ofReal VOL_5_2` (PR #14934, with P4h #14921). The defined object is `quotientVolume` (#13013). Close at merge.

## 2026-12-15 — completed (P4h #14921, P5 #14934 merged; main f4fe6a9e6e)
`IdealPoincarePolyhedron` has an instance; `quotientVolume_figureEight_proved` and `quotientVolume_fiveTwo_proved` are unconditional. Closed by the library thread because close-merged-pr-beans cannot run here (gh pr view needs GraphQL).
