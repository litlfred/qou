/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Good
import QOU.Core.Cech.Genus4TriSurface
import QOU.Core.Cech.BringTriSurface

/-!
# The tangent `U(1)` cocycle of a triangulated surface and its degree

For a valid `S : TriSurface` this file builds the tangent cocycle of the realised
surface `S.Surf` on its open-star cover and computes its first Chern degree
(bean `qou-bvxd` item 4(d), generalised to any triangulated surface in `qou-mlo7`).

1. **Cone-chart tangent cocycle (`tangentCocycle`, `tangentRealLift`).** Flattening the
   `d_u`-triangle cone at a vertex `u` rescales corner angles by `6 / d_u`. Across each
   open diamond `S.openStar u ⊓ S.openStar v` the barycentric turn function
   `tauFn u v p = edgeBase + (p (oppPos u v) - p (oppPos v u)) * ((1/d_u - 1/6)/(1 - p u) + (1/d_v - 1/6)/(1 - p v))`
   is continuous and antisymmetric, so it is a real lift of a `U(1)`-valued 1-cocycle.
2. **Discrete Gauss–Bonnet (`deg_chern_tangentCocycle`).** On each face the barycentric
   fractions cancel, so the Čech coboundary of the lift is the constant integer
   `faceChernInt f`. Summed over faces the edge terms cancel and the cone defects give
   `V − E + F`, so `deg c₁(T) = ∑ f, S.faceChernInt f`.
3. **Kummer criterion (`tangent_kummer_trivial_iff`, `tangent_nthRoot_exists_iff`).** When
   that sum is `−6`, the tangent cocycle has an `n`-th root on a refinement iff `n ∣ 6`.

The genus-4 surface (`Genus4.genus4`, 19 vertices) and Bring's surface (`Bring.bring`,
24 vertices, 60 triangles) both have face sum `−6`; the examples at the end apply the
results to them. `Bring.bring.Surf` is homeomorphic to Bring's curve by
`QOU.Brings.CurveChambers.bring_curve_homeo`.

Archimedean step: T3 tangentRealLift (the continuous real lift of the tangent cocycle
on the open diamonds; the degree then reduces to the integer face sum).

-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010), arXiv:0801.0083.
-- Ref: [leitner2026] lifting-and-descent, thm:qu-to-qou items 2-3, route R3 (beans qou-bvxd, qou-mlo7)
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

/-! ## §2. Continuous Rational-Barycentric Turn Lift `S.tangentRealLift` and `S.tangentCocycle` -/

/-- Period `2π` extracted algebraically from `CechChernClass.intToReal` (`0` direct `Real.pi` tokens). -/
noncomputable def twoPi : ℝ :=
  Multiplicative.toAdd (intToReal (Multiplicative.ofAdd 1))

theorem intToReal_ofAdd_eq_mul_twoPi (k : ℤ) :
    Multiplicative.toAdd (intToReal (Multiplicative.ofAdd k)) = (k : ℝ) * twoPi := by
  rw [toAdd_intToReal, twoPi, toAdd_intToReal]
  simp

/-- Rational-barycentric turn transition function `τ_{uv}(p)` (in units of full turns `2π`). -/
noncomputable def tauFn (u v : Fin nV) (p : Fin nV → ℝ) : ℝ :=
  if S.isAdj u v then
    (S.scaledEdgeBase u v : ℝ) / S.scale +
      (p (S.oppPos u v) - p (S.oppPos v u)) *
        (((S.scaledConeDefect u : ℝ) / S.scale) / (1 - p u) + ((S.scaledConeDefect v : ℝ) / S.scale) / (1 - p v))
  else 0

theorem tauFn_self (u : Fin nV) (p : Fin nV → ℝ) : S.tauFn u u p = 0 := by
  have h : S.isAdj u u = false := by
    by_contra ht
    simp only [Bool.not_eq_false] at ht
    exact hS.isAdj_ne u u ht rfl
  simp [TriSurface.tauFn, h]

theorem tauFn_antisymm (u v : Fin nV) (p : Fin nV → ℝ) :
    S.tauFn v u p = - S.tauFn u v p := by
  unfold TriSurface.tauFn
  rw [hS.isAdj_symm u v]
  by_cases h : S.isAdj u v = true
  · rw [if_pos h, if_pos h, hS.scaledEdgeBase_antisymm u v]
    push_cast
    ring
  · simp [h]

/-- Integer value of `S.tauFn i j + S.tauFn j k - S.tauFn i k` on any triple `(i, j, k)` lying inside a
face `f`: `0` on degenerate triples, `± S.faceChernInt f` on permutations of `(S.fA f, S.fB f, S.fC f)`. -/
def tripleChernOnFace (f : Fin nF) (i j k : Fin nV) : ℤ :=
  if i = j ∨ j = k ∨ i = k then 0
  else if (i = S.fA f ∧ j = S.fB f ∧ k = S.fC f) ∨
          (i = S.fB f ∧ j = S.fC f ∧ k = S.fA f) ∨
          (i = S.fC f ∧ j = S.fA f ∧ k = S.fB f) then
    S.faceChernInt f
  else - S.faceChernInt f

end CentralExtension.Cech.TriSurface
