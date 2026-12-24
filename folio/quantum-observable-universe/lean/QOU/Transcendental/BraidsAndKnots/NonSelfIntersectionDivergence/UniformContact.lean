import QOU.Transcendental.BraidsAndKnots.NonSelfIntersectionDivergence.ClosestPair

/-!
# Obstruction to self-intersection under uniform contact

Archimedean step: non_self_intersection_of_uniform_contact (the categorical mass diverges)
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots

open MeasureTheory Set Filter

/-- **Corollary (`cor:non-self-intersection`).**

Real `q > 0`, `q ≠ 1`, exclusion radius `h = |1 - q⁻¹|`. Along an approach of two
non-adjacent arcs, `mass d` is the categorical mass at closest separation `d`.

* (K), `hK`: `mass d` is the integral of the kernel `[2]_q / (r² - ħ_q²)` over a parameter
  square at the closest pair, plus the remainder `rest d` of the two-point integral.
* (B), `hB`: the remainder is bounded below.
* (C), `hlow` and `hupp`: on that square `d² ≤ r² ≤ d² + C (s² + t²)`, with `C` and the
  side `ρ` of the square independent of `d`.

Then `mass d → ∞` as `d` decreases to `h`. -/
-- Ref: [leitner2026] climax-volume-mass/non-self-intersection
theorem non_self_intersection_of_uniform_contact {q C ρ : ℝ} (hq0 : 0 < q) (hq1 : q ≠ 1)
    (hC : 0 < C) (hρ : 0 < ρ) (mass rest : ℝ → ℝ) (r2 : ℝ → ℝ × ℝ → ℝ)
    (hK : ∀ d, |1 - q⁻¹| < d → mass d =
      (∫ p in Icc 0 ρ ×ˢ Icc 0 ρ, (q + q⁻¹) / (r2 d p - (1 - q⁻¹) ^ 2)) + rest d)
    (hB : ∃ b : ℝ, ∀ d, |1 - q⁻¹| < d → b ≤ rest d)
    (hcont : ∀ d, |1 - q⁻¹| < d → ContinuousOn (r2 d) (Icc 0 ρ ×ˢ Icc 0 ρ))
    (hlow : ∀ d, |1 - q⁻¹| < d → ∀ p ∈ Icc 0 ρ ×ˢ Icc 0 ρ, d ^ 2 ≤ r2 d p)
    (hupp : ∀ d, |1 - q⁻¹| < d → ∀ p ∈ Icc 0 ρ ×ˢ Icc 0 ρ,
      r2 d p ≤ d ^ 2 + C * (p.1 ^ 2 + p.2 ^ 2)) :
    Tendsto mass (nhdsWithin |1 - q⁻¹| (Ioi |1 - q⁻¹|)) atTop := by
  obtain ⟨b, hb⟩ := hB
  have hh : 0 < |1 - q⁻¹| := abs_pos.2 (sub_ne_zero.2 fun h => hq1 (inv_eq_one.1 h.symm))
  have hpair := closest_pair_integral_tendsto_atTop (by positivity : 0 < q + q⁻¹) hC hρ hh
    r2 hcont hlow hupp
  refine tendsto_atTop_mono' _ ?_ (tendsto_atTop_add_const_right _ b hpair)
  filter_upwards [self_mem_nhdsWithin] with d hd
  rw [hK d hd, sq_abs]
  gcongr
  exact hb d hd

end QOU.BraidsAndKnots
