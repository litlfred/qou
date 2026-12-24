import QOU.Transcendental.MathlibExt.QEulerSeries.IsUnitPochInf
import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfShift

/-!
# When an infinite `q`-Pochhammer symbol is a unit

Split off factors until `‖w qᴺ‖ < 1`.

Archimedean step: T3 isUnit_pochInf_of_factors
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- `(w; q)_∞` is a unit when each factor `1 - w qⁱ` is. -/
theorem isUnit_pochInf_of_factors {q : A} (hq : ‖q‖ < 1) {w : A}
    (h : ∀ i : ℕ, IsUnit (1 - w * q ^ i)) : IsUnit (pochInf q w) := by
  have key : ∀ N : ℕ, ∀ w : A, (∀ i : ℕ, IsUnit (1 - w * q ^ i)) → ‖w * q ^ N‖ < 1 →
      IsUnit (pochInf q w) := by
    intro N
    induction N with
    | zero => intro w _ hw; exact (isUnit_pochInf hq (by simpa using hw)).1
    | succ N ih =>
      intro w hw hN
      rw [pochInf_shift hq]
      refine IsUnit.mul (by simpa using hw 0) (ih (w * q) (fun i => ?_) ?_)
      · have := hw (i + 1); rwa [pow_succ', ← mul_assoc] at this
      · rwa [mul_assoc, ← pow_succ']
  have : Tendsto (fun N : ℕ => ‖w * q ^ N‖) atTop (𝓝 0) := by
    simpa using ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).const_mul w).norm
  obtain ⟨N, hN⟩ := (this.eventually (gt_mem_nhds one_pos)).exists
  exact key N w h hN

end QOU.SpecialFunctions.QBorelLaplace
