import QOU.Transcendental.Observations.DipoleWeakResolvent.ExpPolyTendsto

/-!
# DipoleWeakResolvent: `moment_bounded`

One archimedean statement of `QOU.Transcendental.Observations.DipoleWeakResolvent`.

Archimedean step: T2 moment_bounded
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleWeakResolvent

open MeasureTheory Set Polynomial Filter Topology
open QOU.Observations.CoulombDipoleResolvent
open QOU.Transcendental.Observations.CoulombFormDomain

/-- The moments of the kernel are bounded on `[0, ∞)`. -/
theorem moment_bounded {ν β κ t : ℝ} (hκ : 0 < κ) (ht : |t| < 1) (hβ : β < ν) (j : ℕ) :
    ∃ c, ∀ r, 0 ≤ r → |moment ν β κ t j r| ≤ c := by
  refine ⟨∫ s in (0:ℝ)..1, |wt ν β t s * lam κ t s ^ j|, fun r hr => ?_⟩
  have hi : IntervalIntegrable (fun s => |wt ν β t s * lam κ t s ^ j|) volume 0 1 := by
    simpa using (moment_integrable (κ := κ) ht hβ j 0).abs
  refine (intervalIntegral.abs_integral_le_integral_abs zero_le_one).trans ?_
  refine intervalIntegral.integral_mono_on zero_le_one (moment_integrable ht hβ j r).abs hi
    fun s hs => ?_
  have h1 := one_sub_pos ht hs
  have h2 := one_sub_pos (t := -t) (by rwa [abs_neg]) hs
  have h3 : 0 < lam κ t s := div_pos (mul_pos hκ (by linarith)) h1
  rw [abs_mul _ (Real.exp _), abs_of_pos (Real.exp_pos _)]
  exact mul_le_of_le_one_right (abs_nonneg _)
    (Real.exp_le_one_iff.2 (neg_nonpos.2 (mul_nonneg h3.le hr)))

end QOU.Transcendental.Observations.DipoleWeakResolvent
