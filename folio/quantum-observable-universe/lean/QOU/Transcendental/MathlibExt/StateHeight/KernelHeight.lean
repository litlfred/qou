import QOU.Transcendental.MathlibExt.StateHeight.IntegralHeight
import QOU.Transcendental.MathlibExt.StateHeight.NormSinhRatioLe
import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelEqExp
import QOU.Transcendental.QCalculus.FigureEightResurgence.OneSubDivSinh
import QOU.Transcendental.MathlibExt.StateHeight.NormStateKernelLe

/-!
# The dilogarithm kernel near zero

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 kernel_height
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open QOU.QCalculus.FigureEightResurgence (nrm expo kernel_eq_exp one_sub_div_sinh) in
/-- **The normalised dilogarithm kernel is `e^{height(z)/b² + O(b²)}`**, where `z = 2bw − 1 − b²`, uniformly for `|Re z| ≤ 1 − μ` and
bounded `z`. -/
theorem kernel_height {μ R : ℝ} (μ0 : 0 < μ) (hR : 0 ≤ R) : ∃ C : ℝ, ∀ b : ℝ, 0 < b → ∀ z w : ℂ, |z.re| ≤ 1 - μ → ‖z‖ ≤ R →
    2 * b * w = 1 + b ^ 2 + z → ∃ ε : ℂ, ‖ε‖ ≤ C * b ^ 2 ∧
      nrm b * Complex.Faddeev.stateKernel b 0 w = exp (height z / b ^ 2 + ε) := by
  obtain ⟨ig, hs⟩ := norm_sinh_ratio_le μ0
  refine ⟨R / 2 * ∫ s in Ioi (0 : ℝ), (1 + 2 * s) * Real.exp (-(μ * s)), fun b hb z w hz hn hw => ?_⟩
  have hz1 : |z.re| < 1 := by linarith
  obtain ⟨i1, v1⟩ := integral_height hz1
  have bc : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have b2 : 0 < b ^ 2 := by positivity
  have wr : 2 * b * w.re = 1 + b ^ 2 + z.re := by
    have := congrArg re hw
    rw [show (2 * b * w : ℂ) = ((2 * b : ℝ) : ℂ) * w by push_cast; ring, re_ofReal_mul, add_re,
      show (1 + b ^ 2 : ℂ) = ((1 + b ^ 2 : ℝ) : ℂ) by push_cast; ring, ofReal_re] at this
    exact this
  have az := abs_lt.1 hz1
  have w0 : 0 < w.re := by
    have : 0 < 2 * b * w.re := by rw [wr]; nlinarith
    exact (mul_pos_iff_of_pos_left (by positivity)).1 this
  have w1 : w.re < b + b⁻¹ := by
    have : 2 * b * w.re < 2 * b * (b + b⁻¹) := by
      rw [wr, show 2 * b * (b + b⁻¹) = 2 * b ^ 2 + 2 by field_simp]; nlinarith
    exact lt_of_mul_lt_mul_left this (by positivity)
  -- the remainder
  obtain ⟨g, hg⟩ : ∃ g : ℝ → ℂ, ∀ s, g s = sinh (z * s) / Real.sinh s * (((1 - b ^ 2 * s / Real.sinh (b ^ 2 * s)) / (b ^ 2 * s ^ 2) : ℝ) : ℂ) :=
    ⟨_, fun _ => rfl⟩
  have pt : ∀ s ∈ Ioi (0 : ℝ), -expo (b ^ 2) (2 * b * w - 1 - b ^ 2) s =
      1 / b ^ 2 * ((z - sinh (z * s) / Real.sinh s) / s ^ 2) + g s := fun s hs => by
    have s0 : (s : ℂ) ≠ 0 := by exact_mod_cast (ne_of_gt hs)
    have S : (Real.sinh s : ℂ) ≠ 0 := by exact_mod_cast (Real.sinh_pos_iff.2 hs).ne'
    have T : (Real.sinh (b ^ 2 * s) : ℂ) ≠ 0 := by exact_mod_cast (Real.sinh_pos_iff.2 (mul_pos b2 hs)).ne'
    rw [hg, expo, show (2 * b * w - 1 - b ^ 2 : ℂ) = z by rw [hw]; ring]
    push_cast at S T ⊢
    field_simp; ring
  have bd : ∀ s ∈ Ioi (0 : ℝ), ‖g s‖ ≤ b ^ 2 * (R / 2 * ((1 + 2 * s) * Real.exp (-(μ * s)))) := fun s hs0 => by
    have s0 : 0 < s := hs0
    have r0 : 0 < b ^ 2 * s := mul_pos b2 s0
    obtain ⟨h1, h2⟩ := one_sub_div_sinh r0
    have e : ‖(((1 - b ^ 2 * s / Real.sinh (b ^ 2 * s)) / (b ^ 2 * s ^ 2) : ℝ) : ℂ)‖ ≤ b ^ 2 / 2 := by
      rw [norm_real, Real.norm_of_nonneg (by positivity), div_le_iff₀ (by positivity)]
      refine h2.trans (le_of_eq ?_); ring
    rw [hg, norm_mul]
    have h3 := hs z hz s s0
    have p : 0 ≤ (1 + 2 * s) * Real.exp (-(μ * s)) := by positivity
    calc _ ≤ ‖z‖ * ((1 + 2 * s) * Real.exp (-(μ * s))) * (b ^ 2 / 2) := by gcongr
      _ ≤ R * ((1 + 2 * s) * Real.exp (-(μ * s))) * (b ^ 2 / 2) := by gcongr
      _ = _ := by ring
  have ex := kernel_eq_exp hb w0 w1
  have gi : g = fun s : ℝ => g s := rfl
  have mg : AEStronglyMeasurable g (volume.restrict (Ioi 0)) := by
    have : Measurable g := by rw [funext hg]; fun_prop
    exact this.aestronglyMeasurable
  have ii : IntegrableOn (fun s => b ^ 2 * (R / 2 * ((1 + 2 * s) * Real.exp (-(μ * s))))) (Ioi 0) := (ig.const_mul _).const_mul _
  have i2 : IntegrableOn g (Ioi 0) := ii.mono' mg ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall bd))
  refine ⟨∫ s in Ioi (0 : ℝ), g s, ?_, ?_⟩
  · refine (norm_integral_le_of_norm_le ii ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall bd))).trans (le_of_eq ?_)
    rw [integral_const_mul, integral_const_mul]; ring
  · rw [ex, ← integral_neg, setIntegral_congr_fun measurableSet_Ioi pt, integral_add (i1.const_mul _) i2, integral_const_mul, v1]
    congr 1; ring

end Complex.StateHeight
