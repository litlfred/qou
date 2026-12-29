import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LogIntegral.HasDerivAtClPair

/-!
# The integral of the logarithm of the factors: `cosF_lower`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `cosF_lower`
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory ClausenFunctionMathlibFiller
open BlochWignerLobachevsky (Cl_2_neg)

namespace MathlibExt.MurakamiYokota

/-- A lower bound near the zero of `cosF b` at `|b|`. -/
theorem cosF_lower {b y : ℝ} (hb0 : b ≠ 0) (hb : |b| ≤ 1 / 10) (hy : y ≤ 11 / 2) :
    ∃ c : ℝ, 0 < c ∧ ∀ x ∈ Icc 0 y, c * |x - (|b|)| ≤ |cosF b x| := by
  have hpi := Real.pi_gt_d2
  norm_num at hpi
  have hb1 : 0 < |b| := abs_pos.2 hb0
  -- `sin s ≥ (2/π) s` on `[0, π/2]`; on the rest use concavity
  have hsin : ∀ s : ℝ, 0 ≤ s → s ≤ 29 / 10 → s / 20 ≤ Real.sin s := fun s h1 h2 => by
    rcases le_total s (Real.pi / 2) with h | h
    · have := Real.mul_le_sin h1 h
      refine le_trans ?_ this
      rw [div_mul_eq_mul_div, le_div_iff₀ Real.pi_pos]
      nlinarith [Real.pi_lt_d2]
    · have := Real.mul_le_sin (x := Real.pi - s) (by linarith) (by linarith)
      rw [Real.sin_pi_sub] at this
      refine le_trans ?_ this
      have h3 : (24 / 100 : ℝ) ≤ Real.pi - s := by linarith
      rw [div_mul_eq_mul_div, le_div_iff₀ Real.pi_pos]
      nlinarith [Real.pi_lt_d2]
  refine ⟨|b| / 400, by positivity, fun x hx => ?_⟩
  have e : cosF b x = cosF |b| x := by rw [cosF, cosF, Real.cos_abs]
  rw [e, cosF_eq, abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 4)]
  set β := |b|
  have k1 : (x + β) / 2 / 20 ≤ |Real.sin ((x + β) / 2)| :=
    (hsin _ (by linarith [hx.1]) (by linarith [hx.2])).trans (le_abs_self _)
  have k2 : |x - β| / 2 / 20 ≤ |Real.sin ((x - β) / 2)| := by
    have h := hsin (|x - β| / 2) (by positivity) (by
      have : |x - β| ≤ 11 / 2 := abs_le.2 ⟨by linarith [hx.1], by linarith [hx.2]⟩
      linarith)
    refine h.trans ?_
    rcases abs_cases (x - β) with ⟨h1, -⟩ | ⟨h1, -⟩ <;> rw [h1]
    · exact le_abs_self _
    · rw [neg_div, Real.sin_neg]; exact neg_le_abs _
  have k3 : β / 40 ≤ |Real.sin ((x + β) / 2)| := by linarith [hx.1]
  have k4 := mul_le_mul k3 k2 (by positivity) (abs_nonneg _)
  nlinarith

end MathlibExt.MurakamiYokota
