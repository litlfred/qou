import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpForm
import BraidKnotOctonion.MatrixTits
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# The exponential of an operator on a vector on which the series is finite

Let `V` be a finite-dimensional complex vector space, with any of the equivalent norms on `End V` (`finNormedRing`). If the
partial sums of `exp(x) f` are eventually constant (`ExpAt`), then `exp(x) f` is their value.

Archimedean step: T3 `exp_apply_of_expAt`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.SchurWeyl.MatrixFock QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

theorem exp_apply_of_expAt {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Module.End ℂ V} {f g : V}
    (h : ExpAt x f g) : expEnd x f = g := by
  obtain ⟨N, h⟩ := h
  rw [← sub_eq_zero, ← Module.forall_dual_apply_eq_zero_iff ℂ]
  intro φ
  let F : Module.End ℂ V →ₗ[ℂ] ℂ := φ ∘ₗ LinearMap.applyₗ f
  have h1 := (hasSum_exp_form F x).tendsto_sum_nat
  have h2 : (fun K => ∑ r ∈ Finset.range K, F ((r.factorial : ℂ)⁻¹ • x ^ r)) =ᶠ[Filter.atTop] fun _ => φ g := by
    filter_upwards [Filter.eventually_ge_atTop N] with K hK
    rw [← map_sum, ← h K hK, expSum_eq]
    refine congrArg F (Finset.sum_congr rfl fun r _ => congrArg (· • _) ?_)
    exact inv_eq_of_mul_eq_one_right (TruncExpLog.factorial_mul_dpOne r)
  have h3 := tendsto_nhds_unique h1 (tendsto_const_nhds.congr' h2.symm)
  rw [map_sub, sub_eq_zero]
  exact h3

end KZHolonomy
