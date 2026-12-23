import QOU.Transcendental.MathlibExt.LatticeGreen.IntegralMFourier
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# Shifting the frequency into the complex domain

The heat kernel of a lattice walk is the integral over the torus of `e^{t a(x)} m_v(x)`, with
`a = ∑ w e m_e`.  Replacing the real frequency `k` by `k + i η` multiplies `m_e` by
`e^{-2π e·η}` and does not change the integral.  Term by term in the exponential series this is
the orthogonality of the characters, so no contour is moved.

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 heat_shift
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open MeasureTheory UnitAddTorus

variable {ι : Type*} [Fintype ι]

/-- The factor `e^{-2π e·η}`. -/
noncomputable def tilt (η : ι → ℝ) (e : ι → ℤ) : ℂ := Complex.exp (-(2 * Real.pi * dot e η : ℝ))

theorem tilt_add (η : ι → ℝ) (e f : ι → ℤ) : tilt η (e + f) = tilt η e * tilt η f := by
  rw [tilt, tilt, tilt, ← Complex.exp_add, dot_add]; congr 1; push_cast; ring

theorem tilt_zero_left (e : ι → ℤ) : tilt 0 e = 1 := by simp [tilt]

theorem tilt_zero (η : ι → ℝ) : tilt η 0 = 1 := by simp [tilt]

/-- The jump part of the symbol at the shifted frequency. -/
noncomputable def jump (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (η : ι → ℝ) :
    C(UnitAddTorus ι, ℂ) := ∑ e ∈ S, ((w e : ℂ) * tilt η e) • mFourier e

theorem integrable_cont (f : C(UnitAddTorus ι, ℂ)) : Integrable (f : UnitAddTorus ι → ℂ) :=
  (map_continuous f).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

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
      exact (integrable_cont (mFourier (v + e) * jump S w θ ^ n)).const_mul _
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

omit [DecidableEq ι] in
theorem hasSum_exp (f g : C(UnitAddTorus ι, ℂ)) (t : ℂ) :
    HasSum (fun n : ℕ => t ^ n / n.factorial * ∫ x : UnitAddTorus ι, g x * f x ^ n)
      (∫ x : UnitAddTorus ι, g x * Complex.exp (t * f x)) := by
  have hF : ∀ n : ℕ, Integrable fun x : UnitAddTorus ι =>
      t ^ n / n.factorial * (g x * f x ^ n) := fun n =>
    (integrable_cont (g * f ^ n)).const_mul _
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

/-- **The shift does not change the heat kernel.** -/
theorem heat_shift (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (η : ι → ℝ) (t : ℂ) (v : ι → ℤ) :
    tilt η v * ∫ x : UnitAddTorus ι, mFourier v x * Complex.exp (t * jump S w η x)
      = ∫ x : UnitAddTorus ι, mFourier v x * Complex.exp (t * jump S w 0 x) := by
  refine ((hasSum_exp (jump S w η) (mFourier v) t).mul_left (tilt η v)).unique ?_
  convert hasSum_exp (jump S w 0) (mFourier v) t using 2 with n
  rw [← power_shift S w η n v]; ring

end LatticeGreenDecay
