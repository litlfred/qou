import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LogIntegral.IntervalIntegrableLogCosF

/-!
# The integral of the logarithm of the factors: `integral_log_cosF`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `integral_log_cosF`
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory ClausenFunctionMathlibFiller
open BlochWignerLobachevsky (Cl_2_neg)

namespace MathlibExt.MurakamiYokota

/-- **The integral of `log |2 cos b - 2 cos x|`**, by the Clausen function. -/
theorem integral_log_cosF {b y : ℝ} (hb0 : b ≠ 0) (hb : |b| ≤ 1 / 10) (h0 : 0 ≤ y)
    (hy : y ≤ 11 / 2) :
    ∫ x in (0 : ℝ)..y, Real.log |cosF b x| = -Cl_2 (y + b) - Cl_2 (y - b) := by
  have hpi := Real.pi_gt_d2
  norm_num at hpi
  obtain ⟨b1, b2⟩ := abs_le.1 hb
  have h := integral_eq_of_hasDerivAt_off_countable
    (fun x => -Cl_2 (x + b) - Cl_2 (x - b)) (fun x => Real.log |cosF b x|) (a := 0) (b := y)
    (s := {b, -b}) (by simp)
    (by
      have := QOU.Knot.continuous_Cl_2
      exact Continuous.continuousOn (by fun_prop))
    (fun x hx => by
      obtain ⟨⟨x1, x2⟩, x3⟩ := hx
      rw [min_eq_left h0] at x1
      rw [max_eq_right h0] at x2
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at x3
      refine hasDerivAt_clPair (fun h => x3.2 (by linarith)) (fun h => x3.1 (by linarith)) ?_ ?_ <;>
        rw [abs_lt] <;> constructor <;> linarith)
    (intervalIntegrable_log_cosF hb0 hb h0 hy)
  rw [h]
  dsimp only
  rw [zero_add, zero_sub, Cl_2_neg]
  ring

end MathlibExt.MurakamiYokota
