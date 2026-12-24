/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.IntegrandAnalytic
import QOU.Transcendental.MathlibExt.FaddeevContour.IntegrandTail
import QOU.Transcendental.MathlibExt.SeparatedContour.ParallelShift

/-!
# The state integral, and its independence of the line

The line is vertical at real part `x`, with every right pole on its right and no left pole on it. The residues at the
left poles on its right are added.

Archimedean step: T3 `stateIntegral_eq`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

variable {ι : Type*} [Fintype ι] {b z : ℂ} {A B : ι → ℂ} {x x' : ℝ}

/-- The line at real part `x` is admissible. -/
def Offset (b : ℂ) (A B : ι → ℂ) (x : ℝ) : Prop :=
  (∀ i, x + (A i).re < (b + b⁻¹).re) ∧ ∀ w ∈ leftPoles b B, w.re ≠ x

omit [Fintype ι] in
theorem countable_leftPoles [Finite ι] (b : ℂ) (B : ι → ℂ) : (leftPoles b B).Countable :=
  (countable_range (leftPole b B)).mono fun _ h => mem_leftPoles.1 h

theorem exists_offset (b : ℂ) (A B : ι → ℂ) (R : ℝ) : ∃ x < R, Offset b A B x := by
  have h1 : ((leftPoles b B).image re).Countable := (countable_leftPoles b B).image _
  obtain ⟨R', hR'⟩ : ∃ R' : ℝ, ∀ i, R' + (A i).re < (b + b⁻¹).re := by
    refine ⟨-(∑ i, |(A i).re|) + (b + b⁻¹).re - 1, fun i => ?_⟩
    have := Finset.single_le_sum (f := fun i => |(A i).re|) (fun j _ => abs_nonneg _) (Finset.mem_univ i)
    have := le_abs_self (A i).re
    simp only at *
    linarith
  obtain ⟨x, hx, hx'⟩ := (h1.dense_compl ℝ).exists_mem_open isOpen_Iio (nonempty_Iio (a := min R R'))
  have k := lt_min_iff.1 (mem_Iio.1 hx')
  exact ⟨x, k.1, fun i => by linarith [hR' i, k.2], fun w hw h => hx ⟨w, hw, h⟩⟩

omit [Fintype ι] in
theorem not_mem_rightPoles (hb : 0 < b.re) (h : ∀ i, x + (A i).re < (b + b⁻¹).re) {w : ℂ} (hw : w.re ≤ x) :
    w ∉ rightPoles b A := by
  rintro ⟨i, hi⟩
  refine not_pole_of_re_pos hb ?_ hi
  have := h i
  rw [sub_re, add_re w]; linarith

/-- **The state integral.** -/
noncomputable def stateIntegral (b z : ℂ) (A B : ι → ℂ) : ℂ :=
  SeparatedContour.separatedIntegral (integrand b z A B) (leftPoles b B) ((exists_offset b A B 0).choose : ℝ) I

theorem side_I (x : ℝ) (u : ℂ) : SeparatedContour.side x I u = x - u.re := by
  rw [SeparatedContour.side, div_I]; simp

theorem re_div_I (x : ℝ) (u : ℂ) : ((u - x) / I).re = u.im := by rw [div_I]; simp

omit [Fintype ι] in
theorem finite_leftPoles_gt [Finite ι] (hb : 0 < b.re) (B : ι → ℂ) (x : ℝ) : {w | w ∈ leftPoles b B ∧ x < w.re}.Finite := by
  cases nonempty_fintype ι
  obtain ⟨K, hK⟩ := cone_bound hb (-x + ∑ i, |(B i).re|)
  have hK' := hK.self_of_nhds.2
  refine ((Finset.univ ×ˢ Finset.range K ×ˢ Finset.range K : Finset (ι × ℕ × ℕ)).finite_toSet.image (leftPole b B)).subset ?_
  rintro w ⟨hw, hx⟩
  obtain ⟨⟨j, m, n⟩, rfl⟩ := mem_leftPoles.1 hw
  have h1 := Finset.single_le_sum (f := fun i => |(B i).re|) (fun j _ => abs_nonneg _) (Finset.mem_univ j)
  have h2 := neg_abs_le (B j).re
  simp only [leftPole, neg_re, add_re (B j), re_cone] at hx h1
  obtain ⟨u, v⟩ := hK' m n (by linarith)
  exact ⟨(j, m, n), by simp [u, v], rfl⟩

theorem exp_neg_le_div {δ t : ℝ} (hδ : 0 < δ) (ht : 1 ≤ |t|) : Real.exp (-(δ * |t|)) ≤ (2 / δ ^ 2) / t ^ 2 := by
  have h1 := Real.quadratic_le_exp_of_nonneg (x := δ * |t|) (by positivity)
  have ht0 : 0 < t ^ 2 := by rw [← sq_abs]; positivity
  rw [Real.exp_neg, div_div, inv_le_comm₀ (Real.exp_pos _) (by positivity), inv_div]
  have : (δ * |t|) ^ 2 = δ ^ 2 * t ^ 2 := by rw [mul_pow, sq_abs]
  have : 0 ≤ δ * |t| := by positivity
  linarith

/-- **Any admissible line gives the same value.** -/
theorem stateIntegral_eq (hb : 0 < b.re) (h0 : z.re < 0) (h1 : (∑ j, B j - ∑ i, A i).re < z.re) (hx : Offset b A B x) :
    stateIntegral b z A B = SeparatedContour.separatedIntegral (integrand b z A B) (leftPoles b B) x I := by
  have key : ∀ x x' : ℝ, x < x' → Offset b A B x → Offset b A B x' →
      SeparatedContour.separatedIntegral (integrand b z A B) (leftPoles b B) x I =
        SeparatedContour.separatedIntegral (integrand b z A B) (leftPoles b B) x' I := by
    intro x x' hlt hx hx'
    obtain ⟨C, hC, δ, hδ, Y, hT⟩ := integrand_tail (l := pure ()) (b := fun _ => b) (z := fun _ => z) (A := fun _ => A)
      (B := fun _ => B) hb (tendsto_pure_nhds _ _) (tendsto_pure_nhds _ _) (tendsto_pure_nhds _ _) (tendsto_pure_nhds _ _)
      h0 h1 x x'
    rw [eventually_pure] at hT
    have h := SeparatedContour.separatedIntegral_shift (f := integrand b z A B) (L := leftPoles b B) (m := x') (D := I)
      (x := 0) (y := x' - x) (K := C * (2 / δ ^ 2)) (T := max Y 1) I_ne_zero (sub_pos.2 hlt)
      (by simpa only [side_I, sub_lt_sub_iff_left] using finite_leftPoles_gt hb B x)
      (fun p hp => by rw [side_I]; exact sub_ne_zero.2 (hx'.2 p hp).symm)
      (fun p hp => by rw [side_I]; intro h; exact hx.2 p hp (by linarith))
      (fun p _ => meromorphicAt_integrand hb p)
      (fun u hu0 _ hu => analyticAt_integrand_left hb hu
        (not_mem_rightPoles hb hx'.1 (by rw [side_I] at hu0; linarith)))
      (fun u hu0 hu1 hu => by
        rw [re_div_I] at hu ⊢
        rw [side_I] at hu0 hu1
        refine (hT u (by linarith) (by linarith) ((le_max_left _ _).trans hu)).trans ?_
        rw [mul_div_assoc]
        exact mul_le_mul_of_nonneg_left (exp_neg_le_div hδ ((le_max_right _ _).trans hu)) hC.le)
    rw [← h]
    congr 1
    push_cast
    linear_combination (x - x' : ℂ) * I_mul_I
  have hx' := (exists_offset b A B 0).choose_spec.2
  rw [stateIntegral]
  rcases lt_trichotomy (exists_offset b A B 0).choose x with h | h | h
  · exact key _ _ h hx' hx
  · rw [h]
  · exact (key _ _ h hx hx').symm

end Complex.Faddeev
