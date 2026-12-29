import QOU.Transcendental.QCalculus.FigureEightResurgence.VolRBounds
import QOU.Transcendental.QCalculus.FigureEightResurgence.SerKExp
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateAxis
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateCrude
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateZeroLe
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateNegLe
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateAnalytic
import QOU.Transcendental.QCalculus.FigureEightResurgence.CsqSpec
import QOU.Transcendental.MathlibExt.CuspGrowth

/-!
# Growth at the cusp

One step of the chain in `FigureEightResurgence.lean`.

The bounds on the real axis, on the imaginary axis and the crude bound go into the maximum principle at a
cusp.

Archimedean step: T3 quadrant_bound
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The two sums in the closed first quadrant are bounded near `0`** after multiplication by `σ²`. -/
theorem quadrant_bound {G : ℂ → ℂ → ℂ} (hG : IsState G) : ∃ C : ℝ, ∀ σ : ℂ, σ ≠ 0 → 0 ≤ σ.re → 0 ≤ σ.im →
    ‖σ‖ ≤ 1 / 4 → ‖σ ^ 2 * (J0 G (csq σ) * exp (volR / σ))‖ ≤ C ∧
      ‖σ ^ 2 * ((J0 G (csq σ) + Jm G (csq σ)) * exp (-(volR / σ)))‖ ≤ C := by
  obtain ⟨v0, -⟩ := volR_bounds
  obtain ⟨C₁, C₁0, h₁⟩ := serK_exp
  obtain ⟨C₂, C₂0, h₂⟩ := state_axis hG
  obtain ⟨P, hP⟩ : ∃ P, P = 300 * Real.exp Real.pi + 4 * Real.exp (4 * Real.pi) := ⟨_, rfl⟩
  have P0 : 0 < P := by rw [hP]; positivity
  -- the exponential factor
  have nre : ∀ σ : ℂ, ‖exp (volR / σ)‖ = Real.exp (volR * (σ.re / normSq σ)) := fun σ => by
    rw [norm_exp, div_eq_mul_inv, re_ofReal_mul, inv_re]
  have nrm' : ∀ σ : ℂ, ‖exp (-(volR / σ))‖ = Real.exp (-(volR * (σ.re / normSq σ))) := fun σ => by
    rw [norm_exp, neg_re, div_eq_mul_inv, re_ofReal_mul, inv_re]
  have one_t : ∀ t : ℝ, 0 < t → t / normSq (t : ℂ) = 1 / t := fun t ht => by
    rw [normSq_ofReal]; field_simp
  -- differentiability
  have dif : ∀ (H : ℂ → ℂ), (∀ b : ℂ, 0 < b.re → AnalyticAt ℂ H b) → ∀ (c : ℂ) (σ : ℂ), σ ≠ 0 → 0 ≤ σ.re →
      DifferentiableAt ℂ (fun σ => σ ^ 2 * (H (csq σ) * exp (c / σ))) σ := by
    intro H hH c σ s0 sr
    obtain ⟨-, -, p, -, -, an, -⟩ := csq_spec s0 sr
    have h1 : DifferentiableAt ℂ (fun σ => H (csq σ)) σ := ((hH _ p).fun_comp an).differentiableAt
    have h2 : DifferentiableAt ℂ (fun σ : ℂ => c / σ) σ := (differentiableAt_const _).div differentiableAt_id s0
    exact (differentiableAt_id.pow 2).mul (h1.mul h2.cexp)
  -- real axis
  have ra : ∀ t : ℝ, 0 < t → t ≤ 1 → ‖J0 G (csq t)‖ ≤ 60 * Real.exp (-(volR / t)) ∧
      ‖Jm G (csq t)‖ * t ≤ P * Real.exp (volR / t) := by
    intro t t0 t1
    have tc : (t : ℂ) ≠ 0 := by exact_mod_cast t0.ne'
    obtain ⟨-, -, -, -, -, -, -, -, u⟩ := csq_spec tc (by simpa using t0.le)
    have s0 : 0 < √t := Real.sqrt_pos.2 t0
    have s2 : √t ^ 2 = t := Real.sq_sqrt t0.le
    have s1 : √t ≤ 1 := Real.sqrt_le_one.2 t1
    rw [u (√t : ℝ) (by simpa using s0) (by exact_mod_cast s2)]
    have k0 := state_zero_le hG s0 s1
    have k1 := state_neg_le hG s0 s1
    rw [s2] at k0 k1
    refine ⟨k0, ?_⟩
    rw [← hP] at k1
    calc _ ≤ P * ((√t)⁻¹ * Real.exp (volR / t)) * t := by gcongr; exact k1
      _ = P * Real.exp (volR / t) * ((√t)⁻¹ * t) := by ring
      _ ≤ P * Real.exp (volR / t) * 1 := by
          gcongr
          rw [inv_mul_le_iff₀ s0, mul_one]; nlinarith
      _ = _ := mul_one _
  -- imaginary axis
  have ia : ∀ t : ℝ, 0 < t → t ≤ 1 → ‖J0 G (csq (t * I))‖ ≤ C₂ / t ^ 2 ∧ ‖Jm G (csq (t * I))‖ ≤ C₂ / t ^ 2 := by
    intro t t0 t1
    have tc : (t * I : ℂ) ≠ 0 := mul_ne_zero (by exact_mod_cast t0.ne') I_ne_zero
    obtain ⟨-, sq', p, -, q, -⟩ := csq_spec tc (by simp)
    exact h₂ t _ t0 t1 p (q (by simpa using t0)) sq'
  have nI : ∀ t : ℝ, (t * I : ℂ).re = 0 := fun t => by simp
  have n2 : ∀ t : ℝ, 0 < t → ‖(t : ℂ) ^ 2‖ = t ^ 2 ∧ ‖(t * I : ℂ) ^ 2‖ = t ^ 2 := fun t ht => by
    rw [norm_pow, norm_pow, norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg ht.le]; exact ⟨rfl, rfl⟩
  -- interior
  have int : ∀ σ : ℂ, 0 ≤ σ.re → 0 < σ.im → ‖σ‖ ≤ 1 → ‖σ ^ 2‖ ≤ 1 ∧ ‖J0 G (csq σ)‖ ≤ Real.exp (C₁ / σ.im) ∧
      ‖Jm G (csq σ)‖ ≤ Real.exp (C₁ / σ.im) ∧ volR * (σ.re / normSq σ) ≤ volR / σ.im := by
    intro σ sr si sn
    have s0 : σ ≠ 0 := fun h => by rw [h] at si; simp at si
    obtain ⟨-, sq', p, -, q, -, r, -⟩ := csq_spec s0 sr
    obtain ⟨k0, k1⟩ := state_crude hG p (q si) (r sn)
    rw [sq'] at k0 k1
    have b := h₁ σ.im si ((im_le_norm σ).trans sn)
    refine ⟨by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) sn, k0.trans b, k1.trans b, ?_⟩
    rw [div_eq_mul_one_div volR]
    refine mul_le_mul_of_nonneg_left ?_ v0.le
    rw [div_le_div_iff₀ (normSq_pos.2 s0) si, normSq_apply]
    nlinarith [sq_nonneg (σ.re - σ.im), mul_nonneg sr si.le]
  have A := Complex.CuspGrowth.norm_le_of_axes (R := 1) (C := C₁ + volR) (M := 60 + C₂)
    (f := fun σ => σ ^ 2 * (J0 G (csq σ) * exp (volR / σ))) one_pos (by positivity)
    (fun σ s0 sr _ _ => dif _ (fun b hb => (state_analytic hG hb).1) _ σ s0 sr) (fun t t0 t1 => ?_)
    (fun t t0 t1 => ?_) (fun σ sr si sn => ?_)
  have B := Complex.CuspGrowth.norm_le_of_axes (R := 1) (C := C₁ + 1) (M := 60 + P + 2 * C₂)
    (f := fun σ => σ ^ 2 * ((J0 G (csq σ) + Jm G (csq σ)) * exp (-(volR / σ)))) one_pos (by positivity)
    (fun σ s0 sr _ _ => by
      have := dif (fun b => J0 G b + Jm G b)
        (fun b hb => (state_analytic hG hb).1.add (state_analytic hG hb).2.1) (-volR) σ s0 sr
      simpa only [neg_div] using this) (fun t t0 t1 => ?_)
    (fun t t0 t1 => ?_) (fun σ sr si sn => ?_)
  · obtain ⟨M₁, hM₁⟩ := A
    obtain ⟨M₂, hM₂⟩ := B
    exact ⟨max M₁ M₂, fun σ s0 sr si sn => ⟨(hM₁ σ s0 sr si sn).trans (le_max_left _ _),
      (hM₂ σ s0 sr si sn).trans (le_max_right _ _)⟩⟩
  · obtain ⟨k0, k1⟩ := ra t t0 t1
    rw [norm_mul, norm_mul, (n2 t t0).1, nrm', ofReal_re, one_t t t0, mul_one_div]
    have w : 1 ≤ Real.exp (volR / t) := Real.one_le_exp (by positivity)
    have ee : Real.exp (volR / t) * Real.exp (-(volR / t)) = 1 := by rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
    have w2 := Real.exp_pos (-(volR / t))
    calc _ ≤ t * ((60 * Real.exp (-(volR / t)) + ‖Jm G (csq t)‖) * t * Real.exp (-(volR / t))) := by
          have := norm_add_le (J0 G (csq t)) (Jm G (csq t))
          have h : ‖J0 G (csq t) + Jm G (csq t)‖ ≤ 60 * Real.exp (-(volR / t)) + ‖Jm G (csq t)‖ := by linarith
          calc _ ≤ t ^ 2 * ((60 * Real.exp (-(volR / t)) + ‖Jm G (csq t)‖) * Real.exp (-(volR / t))) := by gcongr
            _ = _ := by ring
      _ ≤ 1 * ((60 * Real.exp (volR / t) * 1 + P * Real.exp (volR / t)) * Real.exp (-(volR / t))) := by
          gcongr
          rw [add_mul]
          gcongr
          have : 0 ≤ volR / t := by positivity
          linarith
      _ = (60 + P) * (Real.exp (volR / t) * Real.exp (-(volR / t))) := by ring
      _ ≤ _ := by rw [ee]; linarith
  · obtain ⟨k0, k1⟩ := ia t t0 t1
    rw [norm_mul, norm_mul, (n2 t t0).2, nrm', nI, zero_div, mul_zero, neg_zero, Real.exp_zero, mul_one]
    calc _ ≤ t ^ 2 * (C₂ / t ^ 2 + C₂ / t ^ 2) := by gcongr; exact (norm_add_le _ _).trans (add_le_add k0 k1)
      _ = 2 * C₂ := by field_simp; ring
      _ ≤ _ := by linarith
  · obtain ⟨s2, k0, k1, k2⟩ := int σ sr si sn
    have y1 : 1 ≤ 1 / σ.im := by rw [one_le_div si]; exact (im_le_norm σ).trans sn
    rw [norm_mul, norm_mul, nrm']
    have z : 0 ≤ volR * (σ.re / normSq σ) := mul_nonneg v0.le (div_nonneg sr (normSq_nonneg _))
    calc _ ≤ 1 * ((Real.exp (C₁ / σ.im) + Real.exp (C₁ / σ.im)) * 1) := by
          gcongr
          · exact (norm_add_le _ _).trans (add_le_add k0 k1)
          · exact Real.exp_le_one_iff.2 (by linarith)
      _ = 2 * Real.exp (C₁ / σ.im) := by ring
      _ ≤ Real.exp (1 / σ.im) * Real.exp (C₁ / σ.im) := by gcongr; linarith [Real.add_one_le_exp (1 / σ.im)]
      _ = _ := by rw [← Real.exp_add]; ring_nf
  · obtain ⟨k0, -⟩ := ra t t0 t1
    rw [norm_mul, norm_mul, (n2 t t0).1, nre, ofReal_re, one_t t t0, mul_one_div]
    calc _ ≤ 1 * (60 * Real.exp (-(volR / t)) * Real.exp (volR / t)) := by
          gcongr; exact pow_le_one₀ t0.le t1
      _ = 60 := by rw [mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero]; ring
      _ ≤ _ := by linarith
  · obtain ⟨k0, -⟩ := ia t t0 t1
    rw [norm_mul, norm_mul, (n2 t t0).2, nre, nI, zero_div, mul_zero, Real.exp_zero, mul_one]
    calc _ ≤ t ^ 2 * (C₂ / t ^ 2) := by gcongr
      _ = C₂ := by field_simp
      _ ≤ _ := by linarith
  · obtain ⟨s2, k0, k1, k2⟩ := int σ sr si sn
    rw [norm_mul, norm_mul, nre]
    calc _ ≤ 1 * (Real.exp (C₁ / σ.im) * Real.exp (volR / σ.im)) := by gcongr
      _ = _ := by rw [one_mul, ← Real.exp_add]; ring_nf

end QOU.QCalculus.FigureEightResurgence
