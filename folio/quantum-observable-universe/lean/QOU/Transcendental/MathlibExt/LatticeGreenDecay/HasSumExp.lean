import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegralMFourier
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# `hasSum_exp`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 hasSum_exp
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open MeasureTheory UnitAddTorus

variable {ι : Type*} [Fintype ι]

variable [DecidableEq ι]

omit [DecidableEq ι] in
theorem hasSum_exp (f g : C(UnitAddTorus ι, ℂ)) (t : ℂ) :
    HasSum (fun n : ℕ => t ^ n / n.factorial * ∫ x : UnitAddTorus ι, g x * f x ^ n)
      (∫ x : UnitAddTorus ι, g x * Complex.exp (t * f x)) := by
  have hF : ∀ n : ℕ, Integrable fun x : UnitAddTorus ι =>
      t ^ n / n.factorial * (g x * f x ^ n) := fun n =>
    ((map_continuous (g * f ^ n)).integrable_of_hasCompactSupport
        (HasCompactSupport.of_compactSpace _)).const_mul _
  have hμ : (volume : Measure (UnitAddTorus ι)).real Set.univ = 1 := by
    rw [Measure.real, volume_pi, Measure.pi_univ]; simp
  have hs : Summable fun n : ℕ =>
      ∫ x : UnitAddTorus ι, ‖t ^ n / n.factorial * (g x * f x ^ n)‖ := by
    refine Summable.of_nonneg_of_le (fun n => integral_nonneg fun _ => norm_nonneg _)
      (fun n => ?_) ((Real.summable_pow_div_factorial (‖t‖ * ‖f‖)).mul_left ‖g‖)
    calc ∫ x : UnitAddTorus ι, ‖t ^ n / n.factorial * (g x * f x ^ n)‖
        ≤ ∫ _x : UnitAddTorus ι, ‖g‖ * ((‖t‖ * ‖f‖) ^ n / n.factorial) := by
          refine integral_mono (hF n).norm (integrable_const _) fun x => ?_
          simp only [norm_mul, norm_div, norm_pow, Complex.norm_natCast]
          have h1 := g.norm_coe_le_norm x
          have h2 := f.norm_coe_le_norm x
          calc ‖t‖ ^ n / n.factorial * (‖g x‖ * ‖f x‖ ^ n)
              ≤ ‖t‖ ^ n / n.factorial * (‖g‖ * ‖f‖ ^ n) := by gcongr
            _ = _ := by rw [mul_pow]; ring
      _ = _ := by rw [integral_const, hμ, one_smul]
  have h := hasSum_integral_of_summable_integral_norm hF hs
  simp only [integral_const_mul] at h
  convert h using 1
  refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
  have h1 := (NormedSpace.expSeries_div_hasSum_exp ℂ (t * f x)).mul_left (g x)
  rw [← Complex.exp_eq_exp_ℂ] at h1
  change g x * Complex.exp (t * f x) = _
  rw [← h1.tsum_eq]
  exact tsum_congr fun n => by rw [mul_pow]; ring

end LatticeGreenDecay
