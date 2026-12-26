import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpForm
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Analysis.SpecialFunctions.Exponential

/-!
# The exponential of an operator on an eigenvector

If `x v = c v`, then `exp(x) v = e^c v`.

Archimedean step: T3 `exp_eigen`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

theorem exp_eigen {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Module.End ℂ V} {v : V} {c : ℂ}
    (h : x v = c • v) : expEnd x v = Complex.exp c • v := by
  rw [← sub_eq_zero, ← Module.forall_dual_apply_eq_zero_iff ℂ]
  intro φ
  have hp : ∀ r : ℕ, (x ^ r) v = c ^ r • v := fun r => by
    induction r with
    | zero => rw [pow_zero, pow_zero, one_smul]; rfl
    | succ r ih => rw [pow_succ', Module.End.mul_apply, ih, map_smul, h, smul_smul, pow_succ]
  have h1 := hasSum_exp_form (φ ∘ₗ LinearMap.applyₗ v : Module.End ℂ V →ₗ[ℂ] ℂ) x
  have h2 := (NormedSpace.exp_series_hasSum_exp' (𝕂 := ℂ) c).mul_right (φ v)
  rw [map_sub, sub_eq_zero, map_smul, smul_eq_mul, Complex.exp_eq_exp_ℂ]
  have e : ∀ r : ℕ, (φ ∘ₗ LinearMap.applyₗ v : Module.End ℂ V →ₗ[ℂ] ℂ) ((r.factorial : ℂ)⁻¹ • x ^ r) = (r.factorial : ℂ)⁻¹ • c ^ r * φ v :=
    fun r => by
      change φ (((r.factorial : ℂ)⁻¹ • x ^ r) v) = _
      rw [LinearMap.smul_apply, hp, map_smul, map_smul, smul_eq_mul, smul_eq_mul, smul_eq_mul, mul_assoc]
  exact h1.unique (by simpa only [e] using h2)

end KZHolonomy
