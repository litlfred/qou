import Mathlib.Analysis.Calculus.Deriv.MeanValue
import QOU.Transcendental.MassTheory.FiveTwoVolume.PhaseDeriv
import QOU.Transcendental.MassTheory.FiveTwoVolume.SaddleExists

/-!
# The real part of the phase on the horizontal line through the critical point

Archimedean step: T3 re_phase_lt
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Set QOU.MathlibExt

/-- **The critical point is the only maximum of `Re Ψ` on its line over `[-1/2, 1]`.** The derivative `2πη + 3 log |1 - X|` increases with `|1 - X|`,
that is with the distance of `t` from the nearest integer. The values over `[-1/2, 0]` are those over `[1/2, 1]` lowered by `2πη`. -/
theorem re_phase_lt {t₀ η : ℝ} (h1 : 1 / 2 < t₀) (h2 : t₀ < 1) (hη : 0 < η)
    (hs : Real.pi * I * (1 - 2 * (t₀ + η * I)) + 3 * log (1 - cexp (2 * Real.pi * I * (t₀ + η * I))) = 0) {t : ℝ} (ht : t ∈ Icc (-(1 / 2)) 1)
    (hne : t ≠ t₀) : (phase (t + η * I)).re < (phase (t₀ + η * I)).re ∧ (phase (1 + η * I)).re = Real.pi * η := by
  have hπ := Real.pi_pos
  let f : ℝ → ℝ := fun t => (phase (t + η * I)).re
  let ρ : ℝ := Real.exp (-(2 * Real.pi * η))
  have hρ0 : 0 < ρ := Real.exp_pos _
  have hρ1 : ρ < 1 := Real.exp_lt_one_iff.2 (by nlinarith [mul_pos hπ hη])
  have hX : ∀ t : ℝ, cexp (2 * Real.pi * I * (t + η * I)) = ⟨ρ * Real.cos (2 * Real.pi * t), ρ * Real.sin (2 * Real.pi * t)⟩ := fun t => by
    have e : 2 * Real.pi * I * (t + η * I) = ((-(2 * Real.pi * η) : ℝ) : ℂ) + ((2 * Real.pi * t : ℝ) : ℂ) * I := by
      push_cast; linear_combination 2 * Real.pi * η * I_mul_I
    have a : (2 * Real.pi * I * (t + η * I)).re = -(2 * Real.pi * η) := by rw [e, add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero]
    have b : (2 * Real.pi * I * (t + η * I)).im = 2 * Real.pi * t := by rw [e, add_im, ofReal_im, im_ofReal_mul, I_im, mul_one, zero_add]
    apply Complex.ext
    · rw [exp_re, a, b]
    · rw [exp_im, a, b]
  let v : ℝ → ℝ := fun t => 1 + ρ ^ 2 - 2 * ρ * Real.cos (2 * Real.pi * t)
  have hv : ∀ t : ℝ, normSq (1 - cexp (2 * Real.pi * I * (t + η * I))) = v t := fun t => by
    rw [hX, normSq_apply]; simp only [sub_re, sub_im, one_re, one_im, v]
    linear_combination ρ ^ 2 * Real.sin_sq_add_cos_sq (2 * Real.pi * t)
  have v0 : ∀ t, 0 < v t := fun t => by
    have := Real.cos_le_one (2 * Real.pi * t)
    have h3 : 0 < (1 - ρ) ^ 2 := by have : 0 < 1 - ρ := by linarith
                                    positivity
    simp only [v]; nlinarith
  have hre : ∀ t : ℝ, (Real.pi * I * (1 - 2 * (t + η * I)) + 3 * log (1 - cexp (2 * Real.pi * I * (t + η * I)))).re =
      2 * Real.pi * η + 3 / 2 * Real.log (v t) := fun t => by
    have a : (Real.pi * I * (1 - 2 * (t + η * I)) : ℂ).re = 2 * Real.pi * η := by simp; ring
    have b : (3 * log (1 - cexp (2 * Real.pi * I * (t + η * I)))).re = 3 / 2 * Real.log (v t) := by
      rw [← hv t, normSq_eq_norm_sq, Real.log_pow, ← ofReal_ofNat, re_ofReal_mul, log_re]; push_cast; ring
    rw [add_re, a, b]
  have hd : ∀ t : ℝ, HasDerivAt f (2 * Real.pi * η + 3 / 2 * Real.log (v t)) t := fun t => by
    have h := hasDerivAt_phase (τ := t + η * I) (by simpa using hη)
    have h3 : HasDerivAt (fun t : ℝ => (t : ℂ) + η * I) 1 t := (ofRealCLM.hasDerivAt (x := t)).add_const _
    have h4 := reCLM.hasFDerivAt.comp_hasDerivAt t (h.comp_of_eq t h3 rfl)
    refine h4.congr_deriv ?_
    rw [mul_one, reCLM_apply, hre]
  have hv0 : 2 * Real.pi * η + 3 / 2 * Real.log (v t₀) = 0 := by rw [← hre, hs, zero_re]
  have fc : Continuous f := continuous_iff_continuousAt.2 fun t => (hd t).continuousAt
  -- the comparison of the cosines
  have hcos : ∀ t : ℝ, Real.cos (2 * Real.pi * t) = -Real.cos |2 * Real.pi * t - Real.pi| := fun t => by rw [Real.cos_abs, Real.cos_sub_pi, neg_neg]
  have h0' : |2 * Real.pi * t₀ - Real.pi| = 2 * Real.pi * t₀ - Real.pi := abs_of_pos (by nlinarith)
  have hpos : ∀ t, 1 - t₀ < t → t < t₀ → 0 < 2 * Real.pi * η + 3 / 2 * Real.log (v t) := fun t a b => by
    have h3 : |2 * Real.pi * t - Real.pi| < |2 * Real.pi * t₀ - Real.pi| := by rw [h0', abs_lt]; constructor <;> nlinarith
    have h4 := Real.strictAntiOn_cos ⟨abs_nonneg _, h3.le.trans (by rw [h0']; nlinarith)⟩ ⟨abs_nonneg _, by rw [h0']; nlinarith⟩ h3
    have h5 : v t₀ < v t := by simp only [v]; rw [hcos t, hcos t₀]; nlinarith
    linarith [Real.log_lt_log (v0 t₀) h5]
  have hneg : ∀ t, 0 ≤ t → t ≤ 1 → t < 1 - t₀ ∨ t₀ < t → 2 * Real.pi * η + 3 / 2 * Real.log (v t) < 0 := fun t a b c => by
    have h3 : |2 * Real.pi * t₀ - Real.pi| < |2 * Real.pi * t - Real.pi| := by
      rw [h0']
      rcases c with c | c
      · rw [abs_of_neg (by nlinarith)]; nlinarith
      · rw [abs_of_pos (by nlinarith)]; nlinarith
    have h4 := Real.strictAntiOn_cos ⟨abs_nonneg _, by rw [h0']; nlinarith⟩ ⟨abs_nonneg _, abs_le.2 ⟨by nlinarith, by nlinarith⟩⟩ h3
    have h5 : v t < v t₀ := by simp only [v]; rw [hcos t, hcos t₀]; nlinarith
    linarith [Real.log_lt_log (v0 t) h5]
  have m1 : StrictMonoOn f (Icc (1 - t₀) t₀) := strictMonoOn_of_deriv_pos (convex_Icc _ _) fc.continuousOn fun t h => by
    rw [interior_Icc] at h; rw [(hd t).deriv]; exact hpos t h.1 h.2
  have m2 : StrictAntiOn f (Icc 0 (1 - t₀)) := strictAntiOn_of_deriv_neg (convex_Icc _ _) fc.continuousOn fun t h => by
    rw [interior_Icc] at h; rw [(hd t).deriv]; exact hneg t h.1.le (by linarith [h.2]) (Or.inl h.2)
  have m3 : StrictAntiOn f (Icc t₀ 1) := strictAntiOn_of_deriv_neg (convex_Icc _ _) fc.continuousOn fun t h => by
    rw [interior_Icc] at h; rw [(hd t).deriv]; exact hneg t (by linarith [h.1]) h.2.le (Or.inr h.1)
  -- the values at the ends
  have hper : ∀ t : ℝ, f (t + 1) = f t + 2 * Real.pi * η := fun t => by
    have e : cexp (2 * Real.pi * I * (((t + 1 : ℝ) : ℂ) + η * I)) = cexp (2 * Real.pi * I * (t + η * I)) := by
      rw [show 2 * Real.pi * I * (((t + 1 : ℝ) : ℂ) + η * I) = 2 * Real.pi * I * (t + η * I) + 2 * Real.pi * I by push_cast; ring, exp_add,
        exp_two_pi_mul_I, mul_one]
    have e2 : phase (((t + 1 : ℝ) : ℂ) + η * I) = phase (t + η * I) + -(2 * Real.pi * I * (t + η * I)) := by
      rw [phase, phase, e]; push_cast; ring
    have e3 : (-(2 * Real.pi * I * (t + η * I)) : ℂ).re = 2 * Real.pi * η := by simp
    simp only [f]
    rw [e2, add_re, e3]
  have f0 : f 0 = -(Real.pi * η) := by
    have e : cexp (2 * Real.pi * I * (((0 : ℝ) : ℂ) + η * I)) = (ρ : ℂ) := by
      rw [hX]; apply Complex.ext <;> simp
    have e2 : cLiTwo (ρ : ℂ) = ((∑' k : ℕ, ρ ^ (k + 1) / ((k : ℝ) + 1) ^ 2 : ℝ) : ℂ) := by
      rw [cLiTwo, ofReal_tsum]; push_cast; rfl
    simp only [f]
    rw [phase, e, e2]
    have e3 : (3 / (2 * Real.pi * I) : ℂ) = ((-(3 / (2 * Real.pi)) : ℝ) : ℂ) * I := by
      have : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast hπ.ne'
      push_cast; field_simp; rw [I_sq]; ring
    rw [e3, sub_re, sub_re, mul_assoc (((-(3 / (2 * Real.pi)) : ℝ) : ℂ)), re_ofReal_mul, mul_comm I, re_ofReal_mul, I_re]
    simp [sq]
  have f1 : f 1 = Real.pi * η := by have := hper 0; rw [zero_add, f0] at this; linarith
  have hp : 0 < Real.pi * η := mul_pos hπ hη
  have f1' : f 1 < f t₀ := m3 ⟨le_rfl, h2.le⟩ ⟨h2.le, le_rfl⟩ h2
  -- `[0, 1]`
  have g1 : ∀ t ∈ Icc (0 : ℝ) 1, t ≠ t₀ → f t < f t₀ := fun t ht hne => by
    rcases le_or_gt t (1 - t₀) with a | a
    · have : f t ≤ f 0 := m2.antitoneOn ⟨le_rfl, by linarith⟩ ⟨ht.1, a⟩ ht.1
      linarith
    · rcases lt_or_gt_of_ne hne with b | b
      · exact m1 ⟨a.le, b.le⟩ ⟨by linarith, le_rfl⟩ b
      · exact m3 ⟨le_rfl, h2.le⟩ ⟨b.le, ht.2⟩ b
  refine ⟨?_, by simpa [f] using f1⟩
  change f t < f t₀
  rcases le_or_gt 0 t with a | a
  · exact g1 t ⟨a, ht.2⟩ hne
  · have h3 := hper t
    have h4 : f (t + 1) ≤ f t₀ := by
      by_cases h5 : t + 1 = t₀
      · rw [h5]
      · exact (g1 _ ⟨by linarith [ht.1], by linarith⟩ h5).le
    nlinarith

end QOU.Mass.FiveTwoVolume
