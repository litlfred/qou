import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelLe
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The exponent is critical at `2/3`

One step of the chain in `FigureEightResurgence.lean`.

`2 cosh 2r/sinh 3r = 1/sinh r − 1/sinh 3r`, and with `g(r) = 1/r² − 1/(r sinh r)` the integrand is
`g(s)/2 − g(s/3)/6`. The two parts have the same integral.

Archimedean step: T3 integral_critical
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `∫₀^∞ (s cosh(2s/3)/sinh s − 1) ds/s² = 0`: the point `2/3` is critical. -/
theorem integral_critical :
    IntegrableOn (fun s : ℝ => (s * Real.cosh (2 * s / 3) / Real.sinh s - 1) / s ^ 2) (Ioi 0) ∧
      ∫ s in Ioi (0 : ℝ), (s * Real.cosh (2 * s / 3) / Real.sinh s - 1) / s ^ 2 = 0 := by
  let g : ℝ → ℝ := fun r => (1 - r / Real.sinh r) / r ^ 2
  have ig : IntegrableOn g (Ioi 0) := by
    refine ((integrable_inv_one_add_sq.const_mul 2).integrableOn).mono' ?_
      ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun r hr => ?_))
    · exact (by fun_prop : Measurable g).aestronglyMeasurable
    · obtain ⟨h1, h2⟩ := kernel_le hr
      rw [Real.norm_of_nonneg h1]; exact h2
  have h3 : (0 : ℝ) < 3⁻¹ := by norm_num
  have ig3 : IntegrableOn (fun s => g (3⁻¹ * s)) (Ioi 0) := by
    have := (integrableOn_Ioi_comp_mul_left_iff g 0 h3).2 (by rwa [mul_zero])
    exact this
  have e : ∀ s ∈ Ioi (0 : ℝ), (s * Real.cosh (2 * s / 3) / Real.sinh s - 1) / s ^ 2 =
      1 / 2 * g s - 1 / 6 * g (3⁻¹ * s) := by
    intro s hs
    have hs0 : (0 : ℝ) < s := hs
    obtain ⟨r, rfl⟩ : ∃ r, s = 3 * r := ⟨s / 3, by ring⟩
    have hr : 0 < r := by linarith
    have S0 := (Real.sinh_pos_iff.2 hr).ne'
    have S3 := (Real.sinh_pos_iff.2 hs0).ne'
    have C1 := Real.cosh_sq r
    simp only [g]
    rw [show 3⁻¹ * (3 * r) = r by ring, show 2 * (3 * r) / 3 = 2 * r by ring]
    have k : Real.cosh (2 * r) / Real.sinh (3 * r) = 1 / 2 * (1 / Real.sinh r - 1 / Real.sinh (3 * r)) := by
      have h3 : Real.sinh (3 * r) = Real.sinh r * (2 * Real.cosh (2 * r) + 1) := by
        rw [Real.sinh_three_mul, Real.cosh_two_mul, C1]; ring
      have h4 : 2 * Real.cosh (2 * r) + 1 ≠ 0 := by have := Real.cosh_pos (2 * r); positivity
      rw [h3]
      field_simp
      ring
    rw [show 3 * r * Real.cosh (2 * r) / Real.sinh (3 * r) = 3 * r * (Real.cosh (2 * r) / Real.sinh (3 * r)) by ring, k]
    field_simp
    ring
  constructor
  · exact (integrableOn_congr_fun e measurableSet_Ioi).2 ((ig.const_mul _).sub (ig3.const_mul _))
  · rw [setIntegral_congr_fun measurableSet_Ioi e, integral_sub (ig.const_mul _) (ig3.const_mul _),
      integral_const_mul, integral_const_mul, integral_comp_mul_left_Ioi g 0 h3, mul_zero, smul_eq_mul]
    ring

end QOU.QCalculus.FigureEightResurgence
