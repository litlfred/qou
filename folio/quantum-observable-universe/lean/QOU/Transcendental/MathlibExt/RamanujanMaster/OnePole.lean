/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.RamanujanMaster.LineIntegral
import QOU.Transcendental.MathlibExt.RamanujanMaster.StripBound
import QOU.Transcendental.MathlibExt.VerticalLineShift
import MathlibExt.ShiftedIntegerProducts

/-!
# Crossing one pole

Moving the line from `Re s = c - k` to `c - k - 1` crosses the pole at `-k`, whose residue is the `k`-th term of
the series.

Archimedean step: T3 `Admissible.step`
-/

set_option autoImplicit false

namespace Complex.RamanujanMaster

open MeasureTheory Set Filter Topology

variable {φ : ℂ → ℂ} {A P C δ : ℝ}

/-- One pole: moving the line from `c - k` to `c - (k+1)`. -/
theorem Admissible.step (H : Admissible φ A P C δ) {x : ℝ} (hx : 0 < x) {c : ℝ} (hc0 : 0 < c)
    (hc1 : c < 1) (hcδ : c < δ) (k : ℕ) :
    (∫ y : ℝ, R φ x k k ((c - k : ℝ) + y * I)) - (∫ y : ℝ, R φ x (k + 1) (k + 1) ((c - (k + 1 : ℕ) : ℝ) + y * I))
      = 2 * Real.pi * (φ k * (-(x : ℂ)) ^ k / (k.factorial : ℂ)) := by
  have hk : (0 : ℝ) ≤ k := k.cast_nonneg
  -- dividing by `s + k` puts the pole back; away from it the two forms of the integrand agree
  have g_div : ∀ s : ℂ, R φ x (k + 1) k s / (s + k) = R φ x (k + 1) (k + 1) s := by
    intro s
    unfold R
    rw [Finset.prod_range_succ, div_mul_eq_div_div]
    ring
  have E_succ : ∀ {s : ℂ}, s + k ≠ 0 → R φ x (k + 1) (k + 1) s = R φ x k k s := by
    intro s hs
    unfold R
    rw [Finset.prod_range_succ, show s + ((k + 1 : ℕ) : ℂ) = (s + k) + 1 by push_cast; ring,
      Gamma_add_one _ hs]
    field_simp
  have g_neg : R φ x (k + 1) k (-(k : ℂ)) = φ k * (-(x : ℂ)) ^ k / (k.factorial : ℂ) := by
    unfold R
    rw [Finset.prod_range_neg_add, show -(k : ℂ) + ((k + 1 : ℕ) : ℂ) = 1 by push_cast; ring, Gamma_one, neg_neg,
      cpow_natCast, neg_pow (x : ℂ) k]
    have h1 : ((-1 : ℂ) ^ k) * (-1) ^ k = 1 := by rw [← mul_pow]; simp
    have h2 : (k.factorial : ℂ) ≠ 0 := by exact_mod_cast k.factorial_ne_zero
    have h3 : ((-1 : ℂ) ^ k) ≠ 0 := by intro h; rw [h] at h1; simp at h1
    field_simp
    linear_combination (-(φ k * (x:ℂ) ^ k)) * h1
  have hne : ∀ m n : ℕ, c - (m : ℝ) + n ≠ 0 := by
    intro m n h
    have h' : c = (m : ℝ) - n := by linarith
    have h1 : (0 : ℝ) < ((m : ℤ) - n : ℤ) := by push_cast; linarith
    have h2 : (((m : ℤ) - n : ℤ) : ℝ) < (1 : ℤ) := by push_cast; linarith
    have h1' := Int.cast_pos.1 h1
    have h2' := Int.cast_lt.1 h2
    omega
  have hlinek := (H.line_integrable hx (n := k) (σ := c - k) (by linarith) (by linarith)
    (fun j _ => hne k j)).1
  have hlinek1 := (H.line_integrable hx (n := k + 1) (σ := c - (k + 1 : ℕ))
    (by linarith) (by push_cast; linarith) (fun j _ => hne (k + 1) j)).1
  have hup : ∀ y : ℝ, R φ x (k + 1) k ((c - k : ℝ) + y * I) / ((c - k : ℝ) + y * I - ((-k : ℝ) : ℂ))
      = R φ x k k ((c - k : ℝ) + y * I) := by
    intro y
    rw [ofReal_neg, ofReal_natCast, sub_neg_eq_add, g_div, E_succ]
    intro h
    exact hne k k (by simpa using congrArg re h)
  have hdn : ∀ y : ℝ, R φ x (k + 1) k ((c - (k + 1 : ℕ) : ℝ) + y * I)
      / ((c - (k + 1 : ℕ) : ℝ) + y * I - ((-k : ℝ) : ℂ))
      = R φ x (k + 1) (k + 1) ((c - (k + 1 : ℕ) : ℝ) + y * I) := by
    intro y
    rw [ofReal_neg, ofReal_natCast, sub_neg_eq_add, g_div]
  obtain ⟨K, hK⟩ := H.strip_bound hx (k + 1) (a := c - (k + 1 : ℕ)) (b := c - k)
    (by linarith) (by linarith)
  have hη : 0 < angle A - A := H.basic.2.2.2.1
  have hBlim : Tendsto (fun T : ℝ => K * Real.exp (-((angle A - A) * T))) atTop (𝓝 0) := by
    have := (Real.tendsto_exp_neg_atTop_nhds_zero.comp
      (tendsto_id.const_mul_atTop hη)).const_mul K
    simpa using this
  have key := integral_vertical_sub_eq_residue (h := R φ x (k + 1) k) (a := c - (k + 1 : ℕ)) (b := c - k)
    (p := -(k : ℝ)) (U := {s : ℂ | -((k : ℝ) + 1) < s.re} ∩ {s : ℂ | s.re < min δ (1 - k)})
    (B := fun T => K * Real.exp (-((angle A - A) * T)))
    (by push_cast; linarith) (by linarith)
    ((isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_re continuous_const))
    (fun s h1 h2 => ⟨by push_cast at h1; simp only [mem_setOf_eq]; linarith,
      show s.re < min δ (1 - k) from lt_min (by linarith) (by linarith)⟩)
    (fun s hs => by
      have h1 : -((k : ℝ) + 1) < s.re := hs.1
      have h2 : s.re < min δ (1 - k) := hs.2
      refine (H.differentiableAt_R hx (m := k + 1) (k := k) (by push_cast; linarith)
        (h2.trans_le (min_le_left _ _)) fun j hj h => ?_).differentiableWithinAt
      have h3 : s.re + j = 0 := by simpa using congrArg re h
      have h4 : (j : ℝ) + 1 ≤ k := by exact_mod_cast hj
      have h5 := h2.trans_le (min_le_right _ _)
      linarith)
    hBlim
    (fun s h1 h2 h3 => by
      rw [ofReal_neg, ofReal_natCast, sub_neg_eq_add, g_div]
      exact hK s h1 h2 (Or.inr h3))
    (hlinek1.congr (ae_of_all _ fun y => (hdn y).symm))
    (hlinek.congr (ae_of_all _ fun y => (hup y).symm))
  rw [integral_congr_ae (ae_of_all _ hup), integral_congr_ae (ae_of_all _ hdn), ofReal_neg,
    ofReal_natCast, g_neg] at key
  exact key

end Complex.RamanujanMaster
