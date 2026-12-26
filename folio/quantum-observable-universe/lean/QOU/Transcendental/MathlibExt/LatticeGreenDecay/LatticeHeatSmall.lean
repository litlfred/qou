import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.LatticeHeatShift
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.NormTilt
import QOU.Transcendental.MathlibExt.LatticeGreen.SymbolPos
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegrableGreen
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.ExpDecay

/-!
# `latticeHeat_small`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 latticeHeat_small
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- For bounded times the heat kernel decays exponentially, at every shift with `|η| ≤ 1`. -/
theorem latticeHeat_small {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e)
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) :
    ∃ C, 0 < C ∧ ∀ t : ℝ, 0 < t → t ≤ 1 → ∀ η : ι → ℝ, sq η ≤ 1 → ∀ v : ι → ℤ,
      ‖latticeHeat S w t v‖ ≤ C * exp (-(2 * π * dot v η)) := by
  set A := ∑ e ∈ S, w e * exp (2 * π * √(sq fun i => (e i : ℝ)))
  have hA : 0 ≤ A := Finset.sum_nonneg fun e he => mul_nonneg (hw e he) (exp_pos _).le
  have hW : 0 ≤ ∑ e ∈ S, w e := Finset.sum_nonneg hw
  refine ⟨exp A, exp_pos _, fun t ht ht1 η hη v => ?_⟩
  have hμ : (volume : Measure (UnitAddTorus ι)).real univ = 1 := by
    rw [Measure.real, volume_pi, Measure.pi_univ]; simp
  have hj : ∀ x, ‖jump S w η x‖ ≤ A := fun x => by
    have : jump S w η x = ∑ e ∈ S, (w e : ℂ) * tilt η e * mFourier e x := by simp [jump]
    rw [this]
    refine norm_sum_le_of_le _ fun e he => ?_
    rw [norm_mul, norm_mul, norm_tilt, Complex.norm_real, Real.norm_of_nonneg (hw e he)]
    have h1 : ‖mFourier e x‖ ≤ 1 := ((mFourier e).norm_coe_le_norm x).trans mFourier_norm.le
    have h2 : |dot e η| ≤ √(sq fun i => (e i : ℝ)) := by
      refine Real.abs_le_sqrt ((dot_sq_le e η).trans ?_)
      exact mul_le_of_le_one_right (sq_nonneg' _) hη
    have h3 : -(2 * π * dot e η) ≤ 2 * π * √(sq fun i => (e i : ℝ)) := by
      have := neg_le_of_abs_le h2
      nlinarith [pi_pos]
    calc _ ≤ w e * exp (-(2 * π * dot e η)) * 1 := by
          have := hw e he
          gcongr
      _ ≤ _ := by
          rw [mul_one]; exact mul_le_mul_of_nonneg_left (exp_le_exp.2 h3) (hw e he)
  rw [latticeHeat_shift hS t v η, norm_mul, norm_tilt, mul_comm]
  gcongr
  refine (norm_integral_le_of_norm_le_const (C := exp A)
    (Filter.Eventually.of_forall fun x => ?_)).trans_eq (by rw [hμ, mul_one])
  rw [norm_mul, Complex.norm_exp]
  have h1 : ‖mFourier v x‖ ≤ 1 := ((mFourier v).norm_coe_le_norm x).trans mFourier_norm.le
  have h2 : (-(t * (((∑ e ∈ S, w e : ℝ) : ℂ) - jump S w η x))).re ≤ A := by
    rw [Complex.neg_re, Complex.re_ofReal_mul, Complex.sub_re, Complex.ofReal_re]
    have h3 := (Complex.re_le_norm (jump S w η x)).trans (hj x)
    nlinarith
  calc _ ≤ 1 * exp A := by gcongr
    _ = _ := one_mul _

end LatticeGreenDecay
