import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.ExistsIsMaxOnPhase
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.SqSumSubTriSum
import QOU.Transcendental.MassTheory.BlochWignerPositive.HasDerivAtLob
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.LobAddPi
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# The critical point of the phase function

The phase function has exactly one critical point in the interior of its interval, and takes its
largest value there.

Archimedean step: T3 isMaxOn_of_crit
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real BlochWignerLobachevsky

/-- The four angles `π (x - T i)`. -/
noncomputable def aOf (θ : Fin 6 → ℝ) (x : ℝ) (i : Fin 4) : ℝ := π * (x - triSum θ i)

/-- The four angles `π (Q j - x)` and `π (2 - x)`. -/
noncomputable def bOf (θ : Fin 6 → ℝ) (x : ℝ) : Fin 4 → ℝ :=
  ![π * (sqSum θ 0 - x), π * (sqSum θ 1 - x), π * (sqSum θ 2 - x), π * (2 - x)]

/-- The right end of the interval for each of the four angles `bOf`. -/
noncomputable def qOf (θ : Fin 6 → ℝ) : Fin 4 → ℝ := ![sqSum θ 0, sqSum θ 1, sqSum θ 2, 2]

theorem bOf_eq (θ : Fin 6 → ℝ) (x : ℝ) (j : Fin 4) : bOf θ x j = π * (qOf θ j - x) := by
  fin_cases j <;> rfl

theorem qOf_sub_triSum {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) (i j : Fin 4) :
    0 < qOf θ j - triSum θ i ∧ qOf θ j - triSum θ i < 1 := by
  have h3 : triSum θ i < 2 := (h.2 i).2.1
  have h4 : 1 < triSum θ i := (h.2 i).1
  fin_cases j
  · exact sqSum_sub_triSum h i 0
  · exact sqSum_sub_triSum h i 1
  · exact sqSum_sub_triSum h i 2
  · exact ⟨show 0 < 2 - triSum θ i by linarith, show 2 - triSum θ i < 1 by linarith⟩

theorem sum_aOf_add_bOf (θ : Fin 6 → ℝ) (x : ℝ) : ∑ i, aOf θ x i + ∑ j, bOf θ x j = 2 * π := by
  simp only [aOf, bOf, triSum, sqSum, Fin.sum_univ_four, Fin.sum_univ_three, triple, square]
  simp
  ring

theorem split_iff {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) (x : ℝ) :
    Split (aOf θ x) (bOf θ x) ↔ (∀ i, triSum θ i < x) ∧ ∀ j, x < qOf θ j := by
  constructor
  · rintro ⟨h1, h2, -, -⟩
    exact ⟨fun i => by have := (mul_pos_iff_of_pos_left pi_pos).1 (h1 i); linarith,
      fun j => by have := h2 j; rw [bOf_eq] at this
                  have := (mul_pos_iff_of_pos_left pi_pos).1 this; linarith⟩
  · rintro ⟨h1, h2⟩
    refine ⟨fun i => mul_pos pi_pos (sub_pos.2 (h1 i)), fun j => ?_, fun i j => ?_,
      sum_aOf_add_bOf θ x⟩
    · rw [bOf_eq]; exact mul_pos pi_pos (sub_pos.2 (h2 j))
    · rw [bOf_eq, aOf]
      nlinarith [(qOf_sub_triSum h i j).2, pi_pos]

/-- The ratio of the two products of sines increases. -/
theorem prod_sin_lt {a b : Fin 4 → ℝ} (h : Split a b) {δ : ℝ} (hδ : 0 < δ) (hb : ∀ j, δ < b j) :
    (∏ i, sin (a i)) * ∏ i, sin (b i - δ) < (∏ i, sin (a i + δ)) * ∏ i, sin (b i) := by
  rw [← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
  have hl : ∀ i, b i < π := fun i => by linarith [h.1 0, h.2.2.1 0 i]
  refine Finset.prod_lt_prod_of_nonempty (fun i _ => mul_pos (h.sin_a i)
    (sin_pos_of_pos_of_lt_pi (by linarith [hb i]) (by linarith [hl i]))) (fun i _ => ?_)
    Finset.univ_nonempty
  have h1 := mul_pos (sin_pos_of_pos_of_lt_pi hδ ((hb i).trans (hl i))) (h.sin_ab i i)
  have h2 := sin_sq_add_cos_sq δ
  have : sin (a i + δ) * sin (b i) - sin (a i) * sin (b i - δ) = sin δ * sin (a i + b i) := by
    rw [sin_add, sin_sub, sin_add]; ring
  linarith

/-- At a point before a critical point the first product is smaller. -/
theorem prod_lt_of_lt {θ : Fin 6 → ℝ} {x y : ℝ} (hx : Split (aOf θ x) (bOf θ x))
    (hy : Split (aOf θ y) (bOf θ y)) (hxy : x < y) :
    (∏ i, sin (aOf θ x i)) * ∏ j, sin (bOf θ y j) <
      (∏ i, sin (aOf θ y i)) * ∏ j, sin (bOf θ x j) := by
  have hj : ∀ j, bOf θ x j - π * (y - x) = bOf θ y j := fun j => by rw [bOf_eq, bOf_eq]; ring
  have hi : ∀ i, aOf θ x i + π * (y - x) = aOf θ y i := fun i => by rw [aOf, aOf]; ring
  have := prod_sin_lt hx (mul_pos pi_pos (sub_pos.2 hxy))
    (fun j => by have := hy.2.1 j; rw [← hj] at this; linarith)
  simpa only [hj, hi] using this

theorem Split.prod_a {a b : Fin 4 → ℝ} (h : Split a b) : 0 < ∏ i, sin (a i) :=
  Finset.prod_pos fun i _ => h.sin_a i

theorem Split.prod_b {a b : Fin 4 → ℝ} (h : Split a b) : 0 < ∏ i, sin (b i) :=
  Finset.prod_pos fun i _ => h.sin_b i

/-- **There is a critical point.** -/
theorem exists_crit {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) :
    ∃ x, Split (aOf θ x) (bOf θ x) ∧ Crit (aOf θ x) (bOf θ x) := by
  obtain ⟨i, hi⟩ := Finite.exists_max (triSum θ)
  obtain ⟨j, hj⟩ := Finite.exists_min (qOf θ)
  have hij := qOf_sub_triSum h i j
  have hpos : ∀ t : ℝ, 0 < t → t < 1 → 0 < sin (π * t) := fun t h0 h1 =>
    sin_pos_of_pos_of_lt_pi (mul_pos pi_pos h0) (by nlinarith [pi_pos])
  have hc : ContinuousOn (fun x => ∏ i, sin (aOf θ x i) - ∏ j, sin (bOf θ x j))
      (Set.Icc (triSum θ i) (qOf θ j)) := by
    simp only [bOf_eq, aOf]; fun_prop
  have h0 : ∏ k, sin (aOf θ (triSum θ i) k) - ∏ k, sin (bOf θ (triSum θ i) k) < 0 := by
    rw [Finset.prod_eq_zero (Finset.mem_univ i) (by simp [aOf]), zero_sub, neg_neg_iff_pos]
    exact Finset.prod_pos fun k _ => by
      rw [bOf_eq]; exact hpos _ (qOf_sub_triSum h i k).1 (qOf_sub_triSum h i k).2
  have h1 : 0 < ∏ k, sin (aOf θ (qOf θ j) k) - ∏ k, sin (bOf θ (qOf θ j) k) := by
    rw [Finset.prod_eq_zero (f := fun k => sin (bOf θ (qOf θ j) k)) (Finset.mem_univ j)
      (by simp [bOf_eq]), sub_zero]
    exact Finset.prod_pos fun k _ => hpos _ (qOf_sub_triSum h k j).1 (qOf_sub_triSum h k j).2
  obtain ⟨x, hx, hx0⟩ := intermediate_value_Ioo (by linarith) hc ⟨h0, h1⟩
  exact ⟨x, (split_iff h x).2 ⟨fun k => (hi k).trans_lt hx.1, fun k => hx.2.trans_le (hj k)⟩,
    sub_eq_zero.1 hx0⟩

theorem phase_eq (θ : Fin 6 → ℝ) (x : ℝ) :
    phase θ x = ∑ i, Lob (aOf θ x i) + ∑ j, Lob (bOf θ x j) := by
  have h : Lob (π * (2 - x)) = -Lob (π * x) := by
    rw [show π * (2 - x) = -(π * x) + π + π by ring, IdealTetrahedronConcavity.Lob_add_pi,
      IdealTetrahedronConcavity.Lob_add_pi, Lob_neg]
  rw [phase, Fin.sum_univ_four (fun j => Lob (bOf θ x j)), Fin.sum_univ_three]
  simp only [aOf]
  rw [show bOf θ x 0 = π * (sqSum θ 0 - x) from rfl, show bOf θ x 1 = π * (sqSum θ 1 - x) from rfl,
    show bOf θ x 2 = π * (sqSum θ 2 - x) from rfl, show bOf θ x 3 = π * (2 - x) from rfl, h]
  ring

theorem hasDerivAt_phase {θ : Fin 6 → ℝ} {x : ℝ} (hx : Split (aOf θ x) (bOf θ x)) :
    HasDerivAt (phase θ) (π * (log (∏ j, sin (bOf θ x j)) - log (∏ i, sin (aOf θ x i)))) x := by
  have ha : ∀ i, HasDerivAt (fun y => Lob (aOf θ y i))
      (-log (2 * sin (aOf θ x i)) * (π * 1)) x := fun i =>
    HasDerivAt.comp (h₂ := Lob) x (QOU.Archimedean.BlochWignerPositive.hasDerivAt_Lob (hx.1 i)
      (by linarith [hx.2.1 0, hx.2.2.1 i 0])) (((hasDerivAt_id x).sub_const _).const_mul π)
  have hb : ∀ i, HasDerivAt (fun y => Lob (bOf θ y i))
      (-log (2 * sin (bOf θ x i)) * (π * -1)) x := fun i =>
    HasDerivAt.comp (h₂ := Lob) x (QOU.Archimedean.BlochWignerPositive.hasDerivAt_Lob (hx.2.1 i)
      (by linarith [hx.1 0, hx.2.2.1 0 i])) (by
        simp only [bOf_eq]; exact ((hasDerivAt_id x).const_sub _).const_mul π)
  have key := (HasDerivAt.fun_sum fun i (_ : i ∈ Finset.univ) => ha i).add
    (HasDerivAt.fun_sum fun i (_ : i ∈ Finset.univ) => hb i)
  rw [show phase θ = fun y => ∑ i, Lob (aOf θ y i) + ∑ j, Lob (bOf θ y j) from
    funext (phase_eq θ)]
  refine key.congr_deriv ?_
  rw [log_prod (hf := fun i _ => (hx.sin_a i).ne'), log_prod (hf := fun i _ => (hx.sin_b i).ne')]
  simp only [log_mul two_ne_zero (hx.sin_a _).ne', log_mul two_ne_zero (hx.sin_b _).ne',
    Fin.sum_univ_four]
  ring

/-- **The phase function is largest at a critical point.** -/
theorem isMaxOn_of_crit {θ : Fin 6 → ℝ} (h : IsHyperbolicType θ) {x : ℝ}
    (hx : Split (aOf θ x) (bOf θ x)) (hc : Crit (aOf θ x) (bOf θ x)) :
    x ∈ racahInterval θ ∧ IsMaxOn (phase θ) (racahInterval θ) x := by
  obtain ⟨h1, h2⟩ := (split_iff h x).1 hx
  have hsplit : ∀ y z, y ∈ racahInterval θ → z ∈ racahInterval θ → ∀ t, y < t → t < z →
      Split (aOf θ t) (bOf θ t) := by
    intro y z hy hz t hyt htz
    refine (split_iff h t).2 ⟨fun i => (hy.1 i).trans_lt hyt, fun j => ?_⟩
    fin_cases j
    · exact htz.trans_le (hz.2.1 0)
    · exact htz.trans_le (hz.2.1 1)
    · exact htz.trans_le (hz.2.1 2)
    · exact htz.trans_le hz.2.2
  have hmem : x ∈ racahInterval θ := ⟨fun i => (h1 i).le, fun j => by
    fin_cases j
    · exact (h2 0).le
    · exact (h2 1).le
    · exact (h2 2).le, (h2 3).le⟩
  refine ⟨hmem, fun y hy => ?_⟩
  have hcont := (continuous_phase θ).continuousOn (s := Set.Icc x y)
  have hcont' := (continuous_phase θ).continuousOn (s := Set.Icc y x)
  rcases lt_trichotomy x y with hxy | rfl | hxy
  · refine antitoneOn_of_deriv_nonpos (convex_Icc x y) hcont ?_ ?_ (Set.left_mem_Icc.2 hxy.le)
      (Set.right_mem_Icc.2 hxy.le) hxy.le
    · intro t ht
      rw [interior_Icc] at ht
      exact (hasDerivAt_phase (hsplit x y hmem hy t ht.1 ht.2)).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      have hs := hsplit x y hmem hy t ht.1 ht.2
      rw [(hasDerivAt_phase hs).deriv]
      have := prod_lt_of_lt hx hs ht.1
      rw [show ∏ i, sin (aOf θ x i) = ∏ j, sin (bOf θ x j) from hc, mul_comm] at this
      exact mul_nonpos_of_nonneg_of_nonpos pi_pos.le (sub_nonpos.2
        (log_le_log hs.prod_b (lt_of_mul_lt_mul_right this hx.prod_b.le).le))
  · exact le_refl (phase θ x)
  · refine monotoneOn_of_deriv_nonneg (convex_Icc y x) hcont' ?_ ?_ (Set.left_mem_Icc.2 hxy.le)
      (Set.right_mem_Icc.2 hxy.le) hxy.le
    · intro t ht
      rw [interior_Icc] at ht
      exact (hasDerivAt_phase (hsplit y x hy hmem t ht.1 ht.2)).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      have hs := hsplit y x hy hmem t ht.1 ht.2
      rw [(hasDerivAt_phase hs).deriv]
      have := prod_lt_of_lt hs hx ht.2
      rw [show ∏ i, sin (aOf θ x i) = ∏ j, sin (bOf θ x j) from hc,
        mul_comm (∏ j, sin (bOf θ x j))] at this
      exact mul_nonneg pi_pos.le (sub_nonneg.2
        (log_le_log hs.prod_a (lt_of_mul_lt_mul_right this hx.prod_b.le).le))

end QOU.HyperbolicVolume.TruncatedTetrahedron
