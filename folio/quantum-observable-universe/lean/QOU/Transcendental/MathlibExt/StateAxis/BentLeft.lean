import QOU.Transcendental.MathlibExt.StateAxis.ArcMax
import QOU.Transcendental.MathlibExt.StateAxis.SlopeEq
import QOU.Transcendental.MathlibExt.StateAxis.SlopeTail
import QOU.Transcendental.MathlibExt.StateAxis.ReLogLe
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The upper half of the bent path

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 bent_left
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- **From the saddle `r = −1 + ic` down to `z₁ = −5/4 + i(c − 1/4)`, and from there to the upper left**, for the knot `5₂` at
`ζ = −1/b`: the exponent is at most its value at `r`, and it decays linearly. -/
theorem bent_left {c : ℝ} (c0 : 0.257 < c) (c1 : c < 0.2745) (crit : upperDer 2 (-1) (-1 + c * I) = 0) {s : ℝ} (hs : 0 ≤ s) :
    (s ≤ 1 / 4 → upper 2 (-1) (-1 + c * I + s * (-1 - I)) ≤ upper 2 (-1) (-1 + c * I)) ∧
    upper 2 (-1) (-1 + c * I + ((1 / 4 : ℝ) : ℂ) * (-1 - I) + s * (-1 + I)) ≤ upper 2 (-1) (-1 + c * I) - 1 / 20 * s := by
  have pi := Real.pi_pos
  have pi1 := Real.pi_gt_d2
  have V2 : (-1 - I) ^ 2 = 2 * I := by linear_combination I_sq
  have first : ∀ s : ℝ, 0 ≤ s → s ≤ 1 / 4 → upper 2 (-1) (-1 + c * I + s * (-1 - I)) ≤ upper 2 (-1) (-1 + c * I) :=
    fun s s0 s1 => by
      refine (arc_max 2 (-1) (V := -1 - I) (L := 1 / 4) (by rw [V2]; simp) (by rw [crit]; simp) (fun s s0 s1 => ?_) s0 s1).2
      have re : (-1 + c * I + s * (-1 - I)).re = -1 - s := by simp; ring
      have im : (-1 + c * I + s * (-1 - I)).im = c - s := by simp; ring
      rw [im, re, V2]
      refine ⟨by linarith, ?_⟩
      have : Real.sin (Real.pi * (-1 - s)) = Real.sin (Real.pi * s) := by
        rw [show Real.pi * (-1 - s) = -(Real.pi * s + Real.pi) by ring, Real.sin_neg, Real.sin_add_pi, neg_neg]
      rw [this]
      have p := Real.sin_nonneg_of_nonneg_of_le_pi (x := Real.pi * s) (by positivity) (by nlinarith)
      simp; linarith
  refine ⟨first s hs, ?_⟩
  obtain ⟨z₁, hz⟩ : ∃ z₁, z₁ = -1 + c * I + ((1 / 4 : ℝ) : ℂ) * (-1 - I) := ⟨_, rfl⟩
  have F := first (1 / 4) (by norm_num) le_rfl
  rw [← hz] at F ⊢
  have re : ∀ s : ℝ, (z₁ + s * (-1 + I)).re = -(5 / 4) - s := fun s => by rw [hz]; simp; ring
  have im : ∀ s : ℝ, (z₁ + s * (-1 + I)).im = c - 1 / 4 + s := fun s => by rw [hz]; simp; ring
  -- a bound for the size of `E`
  have ex : ∀ a : ℝ, 0 ≤ a → ∀ u ρ : ℝ, u ≤ -a → 1 ≤ ρ * (1 + a + a ^ 2 / 2 + a ^ 3 / 6) → Real.exp u ≤ ρ := by
    intro a ha u ρ hu h
    have s := Real.sum_le_exp_of_nonneg ha 4
    norm_num [Finset.sum_range_succ, Nat.factorial] at s
    have e : Real.exp u * Real.exp a ≤ 1 := by rw [← Real.exp_add]; exact Real.exp_le_one_iff.2 (by linarith)
    have r0 : 0 < ρ := by
      by_contra h'
      have : 0 < 1 + a + a ^ 2 / 2 + a ^ 3 / 6 := by positivity
      nlinarith
    have : 1 ≤ ρ * Real.exp a := h.trans (by gcongr)
    exact le_of_mul_le_mul_right (e.trans this) (Real.exp_pos a)
  have lg : ∀ E : ℂ, 0 ≤ E.im → ‖1 + E‖ ≤ 1.46 → 0 < ‖1 + E‖ → ((1 + I) * log (1 + E)).re ≤ 0.4 := fun E h1 h2 h3 => by
    have a : 0 ≤ arg (1 + E) := arg_nonneg_iff.2 (by simpa using h1)
    have l : Real.log ‖1 + E‖ ≤ 0.4 := by
      rw [Real.log_le_iff_le_exp h3]
      have := Real.quadratic_le_exp_of_nonneg (x := 0.4) (by norm_num)
      norm_num at this ⊢; linarith
    have : ((1 + I) * log (1 + E)).re = Real.log ‖1 + E‖ - arg (1 + E) := by
      rw [← log_re, ← log_im]; simp [add_mul]; ring
    linarith
  have slope : ∀ s : ℝ, 0 ≤ s → ((-1 + I) * upperDer 2 (-1) (z₁ + s * (-1 + I))).re ≤ -(1 / 20) := fun s s0 => by
    rw [slope_eq, re, im]
    obtain ⟨E, hE⟩ : ∃ E, E = exp (Real.pi * I * (z₁ + s * (-1 + I))) := ⟨_, rfl⟩
    rw [← hE]
    have eE : E = ((Real.exp (-(Real.pi * (c - 1 / 4 + s))) : ℝ) : ℂ) * exp (((Real.pi * (-(5 / 4) - s) : ℝ) : ℂ) * I) := by
      rw [hE, ofReal_exp, ← exp_add]
      congr 1
      rw [show z₁ + s * (-1 + I) = ((-(5 / 4) - s : ℝ) : ℂ) + ((c - 1 / 4 + s : ℝ) : ℂ) * I by
        rw [← re s, ← im s, re_add_im]]
      push_cast; linear_combination (Real.pi * (c - 1 / 4 + s) : ℂ) * I_sq
    have nE : ‖E‖ = Real.exp (-(Real.pi * (c - 1 / 4 + s))) := by
      rw [eE, norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
    have lt : ‖E‖ < 1 := by rw [nE, Real.exp_lt_one_iff]; nlinarith
    have pos : 0 < ‖1 + E‖ := norm_pos_iff.2 (slitPlane_ne_zero (mem_slitPlane_of_norm_lt_one lt))
    have key : ((1 + I) * log (1 + E)).re ≤ 0.4 := by
      have sg : s ≤ 3 / 4 → 0 ≤ E.im := fun h => by
        rw [eE, im_ofReal_mul, exp_ofReal_mul_I_im, show Real.pi * (-(5 / 4) - s) = -(Real.pi * (1 / 4 + s) + Real.pi) by ring,
          Real.sin_neg, Real.sin_add_pi, neg_neg]
        exact mul_nonneg (Real.exp_pos _).le (Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) (by nlinarith))
      rcases le_total s (1 / 4) with h | h
      · refine lg E (sg (by linarith)) ?_ pos
        have rE : E.re ≤ 0 := by
          rw [eE, re_ofReal_mul, exp_ofReal_mul_I_re, show Real.pi * (-(5 / 4) - s) = -(Real.pi * (1 / 4 + s) + Real.pi) by ring,
            Real.cos_neg, Real.cos_add_pi]
          have := Real.cos_nonneg_of_mem_Icc (x := Real.pi * (1 / 4 + s)) ⟨by nlinarith, by nlinarith⟩
          nlinarith [Real.exp_pos (-(Real.pi * (c - 1 / 4 + s)))]
        refine abs_le_of_sq_le_sq' ?_ (by norm_num) |>.2
        have : ‖E‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg E]
        rw [← normSq_eq_norm_sq, normSq_apply] at this ⊢
        simp only [add_re, add_im, one_re, one_im, zero_add]
        nlinarith
      · rcases le_total s (3 / 4) with h' | h'
        · refine lg E (sg h') ((norm_add_le _ _).trans ?_) pos
          rw [norm_one, nE]
          have := ex 0.8 (by norm_num) (-(Real.pi * (c - 1 / 4 + s))) 0.46 (by nlinarith) (by norm_num)
          linarith
        · have b := abs_le.1 ((re_log_le (E := E) (ρ := 0.13) (by
            rw [nE]; exact ex 2.3 (by norm_num) _ 0.13 (by nlinarith) (by norm_num)) (by norm_num)).trans
              (show _ ≤ (0.4 : ℝ) by norm_num))
          exact b.2
    push_cast
    nlinarith
  have g := (convex_Icc (0 : ℝ) s).image_sub_le_mul_sub_of_deriv_le
    (f := fun s : ℝ => upper 2 (-1) (z₁ + s * (-1 + I))) (C := -(1 / 20))
    (fun x hx => ((hasDerivAt_upper 2 (-1)).1 (by rw [im]; linarith [hx.1])).continuousAt.continuousWithinAt)
    (fun x hx => ((hasDerivAt_upper 2 (-1)).1
      (by rw [im]; linarith [(interior_subset hx).1])).differentiableAt.differentiableWithinAt)
    (fun x hx => by
      rw [((hasDerivAt_upper 2 (-1)).1 (by rw [im]; linarith [(interior_subset hx).1])).deriv]
      exact slope x (interior_subset hx).1)
    0 ⟨le_rfl, hs⟩ s ⟨hs, le_rfl⟩ hs
  simp only [ofReal_zero, zero_mul, add_zero] at g
  linarith

end Complex.StateAxis
