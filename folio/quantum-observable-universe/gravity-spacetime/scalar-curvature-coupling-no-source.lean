import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Tactic.LinearCombination

/-!
# A scalar function coupled to the curvature supplies no fibre source

Lean sibling of `prop:scalar-curvature-coupling-no-source`.

At a point of the Fefferman space let `G` be the Einstein tensor, `g` the metric
and `K` the null fibre generator.  Subtracting `F · R` from the gravitational Lagrangian
contributes `F G - ∇²F + (□F) g` to the source.  Collect everything except
`F G` in `T`, the two derivative terms included; `T(K, K) = 0` holds for fields pulled back from the
three-manifold whose Lagrangian contains the metric only algebraically.  The geometric
input is `g(K, K) = 0`, `T(K, K) = 0` and that `G(K, K)` is a unit (it is a
positive number for a Fefferman metric).  The file proves that the field
equation then says exactly two things: `F = κ⁻¹` at the point, and `Λ g = T`,
an equation with no Einstein tensor in it.  That `F` is then constant on the
manifold, so that the derivative terms leave `T`, is not part of this file.

Ref: [graham1987]
-/

namespace QOU.GravitySpacetime.ScalarCurvatureCoupling

variable {A V : Type*} [CommRing A] [AddCommGroup V] [Module A V]

/-- **No fibre source from `F · R`.**  With `κ'` the inverse coupling, the field
equation `κ' G + Λ g = F G + T` holds iff `F = κ'` and `Λ g = T`. -/
-- Ref: [graham1987]
theorem fieldEquation_iff (G g T : V →ₗ[A] V →ₗ[A] A) (K : V) (κ' Λ F : A)
    (hg : g K K = 0) (hT : T K K = 0) (hG : IsUnit (G K K)) :
    κ' • G + Λ • g = F • G + T ↔ F = κ' ∧ Λ • g = T := by
  constructor
  · intro h
    have hK := congrArg (fun S : V →ₗ[A] V →ₗ[A] A => S K K) h
    simp only [LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, hg, hT,
      mul_zero, add_zero] at hK
    have hF : F = κ' := (hG.mul_left_injective hK).symm
    subst hF
    refine ⟨rfl, LinearMap.ext₂ fun u v => ?_⟩
    have huv := congrArg (fun S : V →ₗ[A] V →ₗ[A] A => S u v) h
    simp only [LinearMap.add_apply] at huv ⊢
    linear_combination huv
  · rintro ⟨rfl, h⟩
    rw [h]

end QOU.GravitySpacetime.ScalarCurvatureCoupling
