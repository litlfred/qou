import QOU.Transcendental.MathlibExt.HalfPlaneGrowth.BorelCaratheodory
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# The logarithm grows like `log |t|`

Apply the Borel–Carathéodory bound on discs centred far to the right.

Step of `QOU.Transcendental.MathlibExt.HalfPlaneGrowth`; bean qou-pddf.

Archimedean step: T2 norm_log_le
-/

set_option autoImplicit false

namespace HalfPlaneGrowth

open Filter Topology Set Complex Metric

/-- The logarithm of a function of polynomial growth grows at most like `log |t|`. -/
theorem norm_log_le {Z L : ℂ → ℂ} {r σ₁ : ℝ} (hr : r ≤ σ₁)
    (hL : DifferentiableOn ℂ L {s | r < s.re}) (hexp : ∀ s : ℂ, r < s.re → exp (L s) = Z s)
    (hb : ∀ s : ℂ, σ₁ < s.re → ‖L s‖ ≤ 1)
    (hZ : ∀ σ, r < σ → ∃ C A : ℝ, ∀ s : ℂ, σ ≤ s.re → ‖Z s‖ ≤ C * (1 + |s.im|) ^ A)
    {σ : ℝ} (hσ : r < σ) :
    ∃ K : ℝ, 1 ≤ K ∧ ∀ s : ℂ, σ ≤ s.re → ‖L s‖ ≤ K * (1 + Real.log (1 + |s.im|)) := by
  obtain ⟨C, A, hC⟩ := hZ ((r + σ) / 2) (by linarith)
  have hl : ∀ t : ℝ, 0 ≤ Real.log (1 + |t|) := fun t => Real.log_nonneg (by linarith [abs_nonneg t])
  rcases le_or_gt σ (σ₁ + 1) with hσ₁ | hσ₁
  swap
  · exact ⟨1, le_rfl, fun s hs => (hb s (by linarith)).trans (by linarith [hl s.im])⟩
  set R := σ₁ + 1 - (r + σ) / 2
  set ρ := σ₁ + 1 - σ
  have hRρ : 0 < R - ρ := by simp only [R, ρ]; linarith
  have hR : 0 < R := by simp only [R]; linarith
  set K₀ := 1 + Real.log (max C 1) + max A 0 * (1 + R)
  have hK₀ : 1 ≤ K₀ := by
    have := Real.log_nonneg (le_max_right C 1)
    have : 0 ≤ max A 0 * (1 + R) := by positivity
    simp only [K₀]; linarith
  refine ⟨max 1 (4 * K₀ * R / (R - ρ)), le_max_left _ _, fun s hs => ?_⟩
  rcases lt_or_ge σ₁ s.re with h | h
  · refine (hb s h).trans ?_
    have := le_max_left 1 (4 * K₀ * R / (R - ρ))
    nlinarith [hl s.im]
  have key := borel_caratheodory (f := L) (c := ((σ₁ + 1 : ℝ) : ℂ) + s.im * I) (z := s) (R := R)
    (ρ := ρ) (A := K₀ * (1 + Real.log (1 + |s.im|))) ?_ ?_ ?_ (by linarith) ?_
  · refine key.trans (le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_right (le_max_right _ _)
      (by linarith [hl s.im])))
    ring
  · refine hL.mono fun w hw => ?_
    have := (abs_le.1 (abs_re_le_norm (w - _))).1.trans' (neg_le_neg (mem_ball_iff_norm.1 hw).le)
    simp [R] at this ⊢; linarith
  · intro w hw
    have hw' := (mem_ball_iff_norm.1 hw).le
    have a1 := (abs_le.1 (abs_re_le_norm (w - _))).1.trans' (neg_le_neg hw')
    have a2 := (abs_im_le_norm (w - _)).trans hw'
    have hre : (r + σ) / 2 ≤ w.re := by simp [R] at a1; linarith
    have him : |w.im| ≤ |s.im| + R := by
      have : |w.im - s.im| ≤ R := by simpa using a2
      have := abs_sub_abs_le_abs_sub w.im s.im; linarith
    have hn : ‖Z w‖ = Real.exp (L w).re := by rw [← hexp w (by linarith), norm_exp]
    have h1 : Real.exp (L w).re ≤ max C 1 * (1 + |s.im| + R) ^ max A 0 := by
      rw [← hn]
      refine (hC w hre).trans ?_
      have : (1 : ℝ) ≤ 1 + |w.im| := by linarith [abs_nonneg w.im]
      calc C * (1 + |w.im|) ^ A ≤ max C 1 * (1 + |w.im|) ^ max A 0 := by
            exact mul_le_mul (le_max_left _ _)
              (Real.rpow_le_rpow_of_exponent_le this (le_max_left _ _)) (by positivity)
              (by positivity)
        _ ≤ _ := by gcongr ?_ * ?_ ^ _; linarith
    have hs1 : 0 < 1 + |s.im| := by positivity
    have h2 := Real.log_le_log (Real.exp_pos _) h1
    rw [Real.log_exp, Real.log_mul (by positivity) (by positivity), Real.log_rpow (by positivity)]
      at h2
    have h3 : Real.log (1 + |s.im| + R) ≤ Real.log (1 + |s.im|) + R := by
      have e : 1 + |s.im| + R = (1 + |s.im|) * (1 + R / (1 + |s.im|)) := by field_simp
      rw [e, Real.log_mul (by positivity) (by positivity)]
      have := Real.log_le_sub_one_of_pos (x := 1 + R / (1 + |s.im|)) (by positivity)
      have h4 : R / (1 + |s.im|) ≤ R := div_le_self hR.le (by linarith [abs_nonneg s.im])
      linarith
    refine h2.trans ?_
    have hm : 0 ≤ max A 0 := le_max_right _ _
    have hM := Real.log_nonneg (le_max_right C 1)
    have h5 := mul_le_mul_of_nonneg_left h3 hm
    have h6 := hl s.im
    simp only [K₀]
    nlinarith [mul_nonneg hm h6, mul_nonneg hM h6, mul_nonneg (mul_nonneg hm hR.le) h6]
  · refine (hb _ (by simp)).trans ?_
    nlinarith [hl s.im]
  · have e : s - (((σ₁ + 1 : ℝ) : ℂ) + s.im * I) = ((s.re - (σ₁ + 1) : ℝ) : ℂ) := by
      apply Complex.ext <;> simp
    rw [dist_eq_norm, e, norm_real, Real.norm_eq_abs, abs_sub_comm, abs_of_nonneg (by linarith)]
    simp only [ρ]; linarith

end HalfPlaneGrowth
