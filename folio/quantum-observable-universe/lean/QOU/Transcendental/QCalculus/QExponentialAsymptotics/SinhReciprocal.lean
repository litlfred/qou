import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# `QExponentialAsymptotics`, step 1 of 5: `abs_inv_sub_inv_sinh_le`

`0 ≤ 1/t - 1/sinh t ≤ t/2` for `t > 0`. The upper bound is `sinh t ≤ t cosh t`, which gives
`1/t - 1/sinh t ≤ (cosh t - 1)/sinh t = tanh (t/2)`.

Archimedean step: T3 abs_inv_sub_inv_sinh_le
-/

namespace QOU.QCalculus.QExponentialAsymptotics

/-- `|1/t - 1/sinh t| ≤ t/2` for `t > 0`. -/
theorem abs_inv_sub_inv_sinh_le {t : ℝ} (ht : 0 < t) :
    |t⁻¹ - (Real.sinh t)⁻¹| ≤ t / 2 := by
  -- `sinh s ≤ s cosh s` for `s ≥ 0`
  have hsc : ∀ s : ℝ, 0 ≤ s → Real.sinh s ≤ s * Real.cosh s := by
    have hd : ∀ s : ℝ, HasDerivAt (fun u => u * Real.cosh u - Real.sinh u) (s * Real.sinh s) s := by
      intro s
      have h := ((hasDerivAt_id s).mul (Real.hasDerivAt_cosh s)).sub (Real.hasDerivAt_sinh s)
      refine h.congr_deriv ?_
      simp
    have hm : MonotoneOn (fun u => u * Real.cosh u - Real.sinh u) (Set.Ici (0 : ℝ)) := by
      refine monotoneOn_of_deriv_nonneg (convex_Ici 0)
        (fun s _ => (hd s).continuousAt.continuousWithinAt)
        (fun s _ => (hd s).differentiableAt.differentiableWithinAt) fun s hs => ?_
      rw [interior_Ici, Set.mem_Ioi] at hs
      rw [(hd s).deriv]
      exact mul_nonneg hs.le (Real.sinh_nonneg_iff.mpr hs.le)
    intro s hs
    have := hm (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hs) hs
    simp only [zero_mul, Real.sinh_zero, sub_zero] at this
    linarith
  have hS : 0 < Real.sinh t := Real.sinh_pos_iff.mpr ht
  have h1 : t ≤ Real.sinh t := Real.self_le_sinh_iff.mpr ht.le
  have h2 := hsc t ht.le
  have h3 := hsc (t / 2) (by positivity)
  have hc : 0 < Real.cosh (t / 2) := Real.cosh_pos _
  have hs : 0 < Real.sinh (t / 2) := Real.sinh_pos_iff.mpr (by positivity)
  have e1 : Real.sinh t = 2 * Real.sinh (t / 2) * Real.cosh (t / 2) := by
    rw [← Real.sinh_two_mul]; congr 1; ring
  have e2 : Real.cosh t = 1 + 2 * Real.sinh (t / 2) ^ 2 := by
    have := Real.cosh_two_mul (t / 2)
    rw [show 2 * (t / 2) = t by ring] at this
    rw [this, Real.cosh_sq']; ring
  have e3 : t⁻¹ - (Real.sinh t)⁻¹ = (Real.sinh t - t) / (t * Real.sinh t) := by
    field_simp
  rw [e3, abs_of_nonneg (div_nonneg (by linarith) (by positivity)), div_le_iff₀ (by positivity)]
  -- `sinh t - t ≤ t (cosh t - 1) = 2 t sinh² (t/2) ≤ (t/2) t sinh t`
  have h4 : t * (2 * Real.sinh (t / 2) ^ 2) ≤ t / 2 * (t * Real.sinh t) := by
    rw [e1]
    have := mul_le_mul_of_nonneg_left h3 (by positivity : 0 ≤ 2 * t * Real.sinh (t / 2))
    nlinarith [this]
  rw [e2] at h2
  linarith

end QOU.QCalculus.QExponentialAsymptotics
