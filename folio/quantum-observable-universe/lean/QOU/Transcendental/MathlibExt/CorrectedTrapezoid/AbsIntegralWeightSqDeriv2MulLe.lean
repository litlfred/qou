import QOU.Transcendental.MathlibExt.CorrectedTrapezoid
import QOU.Transcendental.MathlibExt.TrapezoidRule

/-!
# `CorrectedTrapezoid`, step 8 of 9: `abs_integral_weight_sq_deriv2_mul_le`

Split from `QOU.Transcendental.MathlibExt.CorrectedTrapezoid` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 abs_integral_weight_sq_deriv2_mul_le
-/

namespace MathlibExt
open Real MeasureTheory intervalIntegral

/-- **`|∫_a^b w″·g″| ≤ 2(b−a)³·D`** when `|g″ − g″(a)| ≤ D` on the cell.

The point is that `D` is an OSCILLATION, not a supremum: `∫ w″ = 0` lets `g″` be
replaced by `g″ − g″(a)` for free. -/
theorem abs_integral_weight_sq_deriv2_mul_le {g₂ : ℝ → ℝ} {a b D : ℝ} (hab : a ≤ b)
    (hc2 : ContinuousOn g₂ (Set.uIcc a b))
    (hD : ∀ x ∈ Set.uIcc a b, |g₂ x - g₂ a| ≤ D) :
    |∫ x in a..b,
        (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) * g₂ x|
      ≤ 2 * (b - a) ^ 3 * D := by
  have hWc : ContinuousOn (fun x : ℝ =>
      12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2)
      (Set.uIcc a b) := by fun_prop
  have hWint := hWc.intervalIntegrable (μ := volume)
  have hWg2 := (hWc.fun_mul hc2).intervalIntegrable (μ := volume)
  -- replace `g₂` by `g₂ − g₂ a`, free because `∫ w″ = 0`
  have hshift : (∫ x in a..b,
        (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) * g₂ x)
      = ∫ x in a..b,
          (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2)
            * (g₂ x - g₂ a) := by
    have hpt : ∀ x : ℝ,
        (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) * (g₂ x - g₂ a)
          = (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) * g₂ x
            - g₂ a * (12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) := by
      intro x; ring
    simp_rw [hpt]
    rw [integral_sub hWg2 (hWint.const_mul _),
      intervalIntegral.integral_const_mul, integral_weight_sq_deriv2]
    ring
  rw [hshift]
  have hDnn : 0 ≤ D := le_trans (abs_nonneg _)
    (hD a (by rw [Set.uIcc_of_le hab]; exact ⟨le_rfl, hab⟩))
  have hpt : ∀ x ∈ Set.uIcc a b,
      |(12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2) * (g₂ x - g₂ a)|
        ≤ 2 * (b - a) ^ 2 * D := by
    intro x hx
    rw [abs_mul]
    have h1 := abs_weight_sq_deriv2_le hab (by rwa [Set.uIcc_of_le hab] at hx)
    have h2 := hD x hx
    have hw0 : (0 : ℝ) ≤ 2 * (b - a) ^ 2 := by positivity
    exact mul_le_mul h1 h2 (abs_nonneg _) hw0
  calc |∫ x in a..b, _ * (g₂ x - g₂ a)|
      ≤ ∫ x in a..b,
          |(12 * (x - a) ^ 2 - 12 * (b - a) * (x - a) + 2 * (b - a) ^ 2)
            * (g₂ x - g₂ a)| := abs_integral_le_integral_abs hab
    _ ≤ ∫ _x in a..b, 2 * (b - a) ^ 2 * D := by
        refine integral_mono_on hab
          (((hWc.mul (hc2.sub continuousOn_const)).abs).intervalIntegrable
            (μ := volume))
          ((continuousOn_const :
            ContinuousOn (fun _ : ℝ => 2 * (b - a) ^ 2 * D)
              (Set.uIcc a b)).intervalIntegrable (μ := volume)) ?_
        intro x hx
        exact hpt x (by rw [Set.uIcc_of_le hab]; exact hx)
    _ = 2 * (b - a) ^ 3 * D := by
        rw [intervalIntegral.integral_const, smul_eq_mul]
        ring
end MathlibExt
