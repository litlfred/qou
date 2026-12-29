import QOU.Transcendental.MathlibExt.KhesinClosed.RingCrossing
import Mathlib.Analysis.Calculus.MeanValue

/-!
# The difference of two solutions of a second order equation

If `|y''| ≤ K (|y| + |y'|)` on a short interval around `0`, then `y` is there close to its first
order Taylor polynomial, with an error proportional to `|y(0)| + |y'(0)|` (`pair_growth`).

Archimedean step: T2 pair_growth
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open Set

/-- The first order Taylor polynomial, with an error proportional to the initial values. -/
theorem pair_growth {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {J : Set ℝ}
    (hJ : Convex ℝ J) (h0 : (0 : ℝ) ∈ J) {K δ : ℝ} (hK : 1 ≤ K) (hδ : 4 * K * δ ≤ 1)
    (hJδ : ∀ r ∈ J, |r| ≤ δ) {y y' y'' : ℝ → E}
    (h1 : ∀ r ∈ J, HasDerivWithinAt y (y' r) J r)
    (h2 : ∀ r ∈ J, HasDerivWithinAt y' (y'' r) J r)
    (h3 : ∀ r ∈ J, ‖y'' r‖ ≤ K * (‖y r‖ + ‖y' r‖)) {r : ℝ} (hr : r ∈ J) :
    ‖y' r - y' 0‖ ≤ 2 * K * |r| * (‖y 0‖ + ‖y' 0‖) ∧
      ‖y r - y 0 - r • y' 0‖ ≤ 2 * K * r ^ 2 * (‖y 0‖ + ‖y' 0‖) := by
  have hs : uIcc 0 r ⊆ J := hJ.ordConnected.uIcc_subset h0 hr
  have hc : ContinuousOn (fun s => ‖y s‖ + ‖y' s‖) (uIcc 0 r) := by
    refine ContinuousOn.add ?_ ?_ <;> refine ContinuousOn.norm fun s hs' => ?_
    · exact (h1 s (hs hs')).continuousWithinAt.mono hs
    · exact (h2 s (hs hs')).continuousWithinAt.mono hs
  obtain ⟨m, hm, hmax⟩ := isCompact_uIcc.exists_isMaxOn nonempty_uIcc hc
  set Y := ‖y m‖ + ‖y' m‖ with hY
  have hY' : ∀ s ∈ uIcc 0 r, ‖y s‖ + ‖y' s‖ ≤ Y := fun s hs' => hmax hs'
  have hY0 : 0 ≤ Y := by positivity
  have a1 : ∀ s ∈ uIcc 0 r, ‖y' s - y' 0‖ ≤ K * Y * |s| := fun s hs' => by
    have := (convex_uIcc 0 r).norm_image_sub_le_of_norm_hasDerivWithin_le (f := y') (f' := y'')
      (C := K * Y) (fun x hx => (h2 x (hs hx)).mono hs)
      (fun x hx => (h3 x (hs hx)).trans (by gcongr; exact hY' x hx)) left_mem_uIcc hs'
    simpa using this
  have a2 : ∀ s ∈ uIcc 0 r, ‖y s - y 0‖ ≤ Y * |s| := fun s hs' => by
    have := (convex_uIcc 0 r).norm_image_sub_le_of_norm_hasDerivWithin_le (f := y) (f' := y')
      (C := Y) (fun x hx => (h1 x (hs hx)).mono hs)
      (fun x hx => (le_add_of_nonneg_left (norm_nonneg _)).trans (hY' x hx)) left_mem_uIcc hs'
    simpa using this
  have a3 : Y ≤ 2 * (‖y 0‖ + ‖y' 0‖) := by
    have b1 := a1 m hm
    have b2 := a2 m hm
    have b3 := norm_le_norm_add_norm_sub' (y m) (y 0)
    have b4 := norm_le_norm_add_norm_sub' (y' m) (y' 0)
    have b5 := hJδ m (hs hm)
    have b6 : K * Y * |m| ≤ K * Y * δ := by gcongr
    have b7 : Y * |m| ≤ K * Y * δ := by
      have : Y * |m| ≤ K * (Y * |m|) := le_mul_of_one_le_left (by positivity) hK
      linarith [mul_assoc K Y |m|]
    have b8 : K * Y * δ ≤ Y / 4 := by nlinarith
    linarith
  have a4 : ∀ s ∈ uIcc 0 r, ‖y' s - y' 0‖ ≤ 2 * K * |r| * (‖y 0‖ + ‖y' 0‖) := fun s hs' => by
    have hsr : |s| ≤ |r| := by simpa using abs_sub_left_of_mem_uIcc hs'
    calc _ ≤ K * Y * |s| := a1 s hs'
      _ ≤ K * (2 * (‖y 0‖ + ‖y' 0‖)) * |r| := by gcongr
      _ = _ := by ring
  refine ⟨a4 r right_mem_uIcc, ?_⟩
  have := (convex_uIcc 0 r).norm_image_sub_le_of_norm_hasDerivWithin_le
    (f := fun s => y s - s • y' 0) (f' := fun s => y' s - y' 0)
    (C := 2 * K * |r| * (‖y 0‖ + ‖y' 0‖)) (fun x hx => by
      simpa using ((h1 x (hs hx)).mono hs).fun_sub ((hasDerivWithinAt_id x _).smul_const (y' 0)))
    a4 left_mem_uIcc right_mem_uIcc
  beta_reduce at this
  rw [zero_smul, sub_zero, sub_zero, Real.norm_eq_abs] at this
  rw [sub_right_comm]
  refine this.trans (le_of_eq ?_)
  rw [← sq_abs r]; ring

end MathlibExt.KhesinClosed
