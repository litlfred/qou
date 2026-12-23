import QOU.Transcendental.MathlibExt.LatticeGreen.SymbolPos
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegrableGreen
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Compare
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.ExpDecay

/-!
# The Green function is the time integral of the heat kernel

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 green_eq_time_integral
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem latticeHeat_re (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (t : ℝ) (v : ι → ℤ) :
    (latticeHeat S w t v).re
      = ∫ x : UnitAddTorus ι, (mFourier v x).re * exp (-(t * LatticeGreen.symbol S w x)) := by
  have hc : Continuous (LatticeGreen.symbol S w) := by unfold LatticeGreen.symbol; fun_prop
  have hi : Integrable fun x : UnitAddTorus ι =>
      mFourier v x * Complex.exp (-(t * LatticeGreen.symbol S w x)) :=
    integrable_cont ⟨fun x => mFourier v x * Complex.exp (-(t * LatticeGreen.symbol S w x)),
      by fun_prop⟩
  have := integral_re hi
  simp only [RCLike.re_eq_complex_re] at this
  rw [latticeHeat, ← this]
  refine integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)
  simp only
  rw [← Complex.ofReal_mul, ← Complex.ofReal_neg, ← Complex.ofReal_exp, Complex.re_mul_ofReal]

theorem exp_time {s : ℝ} (hs : 0 < s) : IntegrableOn (fun t => exp (-(t * s))) (Ioi 0) ∧
    ∫ t in Ioi (0 : ℝ), exp (-(t * s)) = s⁻¹ := by
  have e : (fun t : ℝ => exp (-(t * s))) = fun t => exp (-s * t) := by
    funext t; congr 1; ring
  rw [e]
  refine ⟨integrableOn_exp_mul_Ioi (neg_neg_of_pos hs) 0, ?_⟩
  rw [integral_exp_mul_Ioi (neg_neg_of_pos hs) 0]
  simp [neg_div_neg_eq]

/-- Tonelli for `g(x) e^{-t s(x)}`, with `|g| ≤ 1` and `s⁻¹` integrable. -/
theorem swap_time {X : Type*} [TopologicalSpace X] [MeasurableSpace X] [OpensMeasurableSpace X]
    [SecondCountableTopology X] {μ : Measure X} [SFinite μ] {g s : X → ℝ} (hg : Continuous g)
    (hg1 : ∀ x, |g x| ≤ 1) (hs : Continuous s) (hpos : ∀ᵐ x ∂μ, 0 < s x)
    (hinv : Integrable (fun x => (s x)⁻¹) μ) :
    IntegrableOn (fun t => ∫ x, g x * exp (-(t * s x)) ∂μ) (Ioi 0) ∧
      ∫ x, g x * (s x)⁻¹ ∂μ = ∫ t in Ioi (0 : ℝ), ∫ x, g x * exp (-(t * s x)) ∂μ := by
  have hf : Continuous (Function.uncurry fun (x : X) (t : ℝ) => g x * exp (-(t * s x))) := by
    simp only [Function.uncurry_def]; fun_prop
  have hprod : Integrable (Function.uncurry fun (x : X) (t : ℝ) => g x * exp (-(t * s x)))
      (μ.prod (volume.restrict (Ioi 0))) := by
    rw [integrable_prod_iff hf.aestronglyMeasurable]
    constructor
    · filter_upwards [hpos] with x hx
      exact (exp_time hx).1.const_mul (g x)
    · refine hinv.mono' (hf.norm.aestronglyMeasurable.integral_prod_right') ?_
      filter_upwards [hpos] with x hx
      have h2 : ∫ t in Ioi (0 : ℝ),
          ‖Function.uncurry (fun (x : X) (t : ℝ) => g x * exp (-(t * s x))) (x, t)‖
            = |g x| * (s x)⁻¹ := by
        rw [← (exp_time hx).2, ← integral_const_mul]
        refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
        simp only [Function.uncurry_def, norm_mul, Real.norm_eq_abs, abs_exp]
      rw [h2, Real.norm_of_nonneg (by positivity)]
      exact mul_le_of_le_one_left (by positivity) (hg1 x)
  refine ⟨hprod.integral_prod_right, ?_⟩
  rw [← integral_integral_swap hprod]
  refine integral_congr_ae ?_
  filter_upwards [hpos] with x hx
  rw [integral_const_mul, (exp_time hx).2]

/-- **The Green function is the time integral of the heat kernel**, which converges in dimension at
least three. -/
theorem green_eq_time_integral (hι : 3 ≤ Fintype.card ι) {S : Finset (ι → ℤ)}
    {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e) {a : ι → ι → ℤ} (ha : LinearIndependent ℤ a)
    (haS : ∀ i, a i ∈ S ∧ 0 < w (a i)) (v : ι → ℤ) :
    IntegrableOn (fun t => (latticeHeat S w t v).re) (Ioi 0) ∧
      LatticeGreen.green S w v = ∫ t in Ioi (0 : ℝ), (latticeHeat S w t v).re := by
  obtain ⟨hpos, hinv⟩ := LatticeGreen.ae_symbol_pos_and_integrable hι hw ha haS
  have hc : Continuous (LatticeGreen.symbol S w) := by unfold LatticeGreen.symbol; fun_prop
  simp only [latticeHeat_re]
  exact swap_time (by fun_prop) (fun x => (Complex.abs_re_le_norm _).trans
    (((mFourier v).norm_coe_le_norm x).trans mFourier_norm.le)) hc hpos hinv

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
