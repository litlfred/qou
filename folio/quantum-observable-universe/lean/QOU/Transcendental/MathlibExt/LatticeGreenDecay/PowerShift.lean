import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.TiltAdd
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.TiltZero
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.TiltZeroLeft
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegralMFourier
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# `power_shift`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 power_shift
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open MeasureTheory UnitAddTorus

variable {ι : Type*} [Fintype ι]

variable [DecidableEq ι]

theorem power_shift (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (η : ι → ℝ) (n : ℕ) :
    ∀ v : ι → ℤ, tilt η v * ∫ x : UnitAddTorus ι, mFourier v x * (jump S w η x) ^ n
      = ∫ x : UnitAddTorus ι, mFourier v x * (jump S w 0 x) ^ n := by
  have expand : ∀ (θ : ι → ℝ) (n : ℕ) (v : ι → ℤ),
      ∫ x : UnitAddTorus ι, mFourier v x * (jump S w θ x) ^ (n + 1)
        = ∑ e ∈ S, ((w e : ℂ) * tilt θ e) *
            ∫ x : UnitAddTorus ι, mFourier (v + e) x * (jump S w θ x) ^ n := by
    intro θ n v
    simp_rw [← integral_const_mul]
    rw [← integral_finset_sum]
    · refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
      simp only [mFourier_add, pow_succ]
      conv_lhs => rw [show jump S w θ x = ∑ e ∈ S, ((w e : ℂ) * tilt θ e) * mFourier e x by
        simp [jump]]
      rw [Finset.mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun e _ => ?_
      simp only [jump, ContinuousMap.coe_sum, ContinuousMap.coe_smul, Finset.sum_apply,
        Pi.smul_apply, smul_eq_mul]
      ring
    · intro e _
      exact ((map_continuous (mFourier (v + e) * jump S w θ ^ n)).integrable_of_hasCompactSupport
        (HasCompactSupport.of_compactSpace _)).const_mul _
  induction n with
  | zero =>
    intro v
    simp only [pow_zero, mul_one, LatticeGreen.integral_mFourier]
    split_ifs with h
    · rw [h, tilt_zero, one_mul]
    · rw [mul_zero]
  | succ n ih =>
    intro v
    rw [expand, expand, Finset.mul_sum]
    refine Finset.sum_congr rfl fun e _ => ?_
    rw [← ih (v + e), tilt_add, tilt_zero_left]; ring

end LatticeGreenDecay
