import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# SimplexGluing: moving two points of an interval together

* `exists_merge_model`: a map `F r` of the interval `[-1, 1]` to itself, for `0 ≤ r ≤ 1`, that multiplies the part
  `|u| ≤ 1/2` by `r` and stretches the two other parts. So the points `± 1/2` go to `± r / 2`. The inverse is `G r`;
  for `r = 0` the part `|u| ≤ 1/2` is mapped to one point.

Archimedean step: T3 `exists_merge_model`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

/-- **Moving two points of an interval together.** -/
theorem exists_merge_model : ∃ F G : ℝ × ℝ → ℝ, Continuous F ∧
    ContinuousOn G {y | 0 ≤ y.1 ∧ y.1 ≤ 1 ∧ (y.1 = 0 → y.2 ≠ 0)} ∧ ∀ r, 0 ≤ r → r ≤ 1 →
      (∀ u, |u| ≤ 1 → (r = 0 → 1 / 2 < |u|) →
        |F (r, u)| ≤ 1 ∧ G (r, F (r, u)) = u ∧ (r = 0 → F (r, u) ≠ 0) ∧
          (F (r, u) = r / 2 ↔ u = 1 / 2) ∧ (F (r, u) = -(r / 2) ↔ u = -(1 / 2))) ∧
      (∀ t, |t| ≤ 1 → (r = 0 → t ≠ 0) →
        |G (r, t)| ≤ 1 ∧ F (r, G (r, t)) = t ∧ (r = 0 → 1 / 2 < |G (r, t)|)) ∧
      (∀ u, |u| ≤ 1 / 2 → F (r, u) = r * u) ∧ (∀ u, 1 / 2 ≤ u → F (r, u) = r / 2 + (u - 1 / 2) * (2 - r)) ∧
      (∀ u, F (r, -u) = -F (r, u)) ∧ (∀ u, |u| = 1 → F (r, u) = u ∧ G (r, u) = u) ∧
      ∀ u, F (1, u) = u := by
  let f : ℝ → ℝ → ℝ := fun r u => r * u + 2 * (1 - r) * (max (u - 1 / 2) 0 - max (-u - 1 / 2) 0)
  let g : ℝ → ℝ → ℝ := fun r t => t / max r (2 * |t|) + (max (t - r / 2) 0 - max (-t - r / 2) 0) / (2 - r)
  have fneg : ∀ r u, f r (-u) = -f r u := fun r u => by
    simp only [f]; rw [neg_neg]; ring
  have gneg : ∀ r t, g r (-t) = -g r t := fun r t => by
    simp only [g]; rw [neg_neg, abs_neg]; ring
  have fin : ∀ r u, |u| ≤ 1 / 2 → f r u = r * u := fun r u h => by
    obtain ⟨h1, h2⟩ := abs_le.1 h
    simp only [f]
    rw [max_eq_right (by linarith), max_eq_right (by linarith)]; ring
  have fout : ∀ r u, 1 / 2 ≤ u → f r u = r / 2 + (u - 1 / 2) * (2 - r) := fun r u h => by
    simp only [f]
    rw [max_eq_left (by linarith), max_eq_right (by linarith)]; ring
  have gin : ∀ r t, |t| ≤ r / 2 → g r t = t / r := fun r t h => by
    obtain ⟨h1, h2⟩ := abs_le.1 h
    simp only [g]
    rw [max_eq_left (a := r) (by linarith), max_eq_right (by linarith), max_eq_right (by linarith), sub_zero,
      zero_div, add_zero]
  have gout : ∀ r t, 0 < t → 0 ≤ r → r / 2 ≤ t → g r t = 1 / 2 + (t - r / 2) / (2 - r) := fun r t ht hr h => by
    simp only [g]
    rw [abs_of_pos ht, max_eq_right (a := r) (by linarith), max_eq_left (by linarith), max_eq_right (by linarith),
      sub_zero]
    congr 1
    field_simp
  have fend : ∀ r u, |u| = 1 → f r u = u := fun r u h => by
    rcases eq_or_eq_neg_of_abs_eq h with rfl | rfl
    · rw [fout _ _ (by norm_num)]; ring
    · rw [fneg, fout _ _ (by norm_num)]; ring
  have gf : ∀ r u, 0 ≤ r → r ≤ 1 → |u| ≤ 1 → (r = 0 → 1 / 2 < |u|) →
      |f r u| ≤ 1 ∧ g r (f r u) = u ∧ (r = 0 → f r u ≠ 0) := by
    intro r u hr hr1 hu h
    wlog h0 : 0 ≤ u generalizing u with H
    · have := H (-u) (by rwa [abs_neg]) (by rwa [abs_neg]) (by linarith)
      rw [fneg, gneg, abs_neg, neg_inj, neg_ne_zero] at this
      exact this
    rw [abs_of_nonneg h0] at hu h
    rcases le_total u (1 / 2) with h1 | h1
    · have hr0 : 0 < r := hr.lt_of_ne fun e => absurd (h e.symm) (not_lt.2 h1)
      have p : 0 ≤ r * u := mul_nonneg hr h0
      rw [fin _ _ (by rwa [abs_of_nonneg h0]), abs_of_nonneg p, gin _ _ (by rw [abs_of_nonneg p]; nlinarith)]
      exact ⟨by nlinarith, mul_div_cancel_left₀ _ hr0.ne', fun e => absurd e hr0.ne'⟩
    · have p : 0 ≤ (u - 1 / 2) * (2 - r) := mul_nonneg (by linarith) (by linarith)
      have q : 0 < r / 2 + (u - 1 / 2) * (2 - r) := by
        rcases hr.eq_or_lt with e | e
        · rw [← e]; linarith [h e.symm]
        · linarith
      rw [fout _ _ h1, abs_of_pos q, gout _ _ q hr (by linarith)]
      refine ⟨by nlinarith, ?_, fun _ => q.ne'⟩
      rw [add_sub_cancel_left, mul_div_cancel_right₀ _ (by linarith : (0 : ℝ) < 2 - r).ne']; ring
  have fg : ∀ r t, 0 ≤ r → r ≤ 1 → |t| ≤ 1 → (r = 0 → t ≠ 0) →
      |g r t| ≤ 1 ∧ f r (g r t) = t ∧ (r = 0 → 1 / 2 < |g r t|) := by
    intro r t hr hr1 ht h
    wlog h0 : 0 ≤ t generalizing t with H
    · have := H (-t) (by rwa [abs_neg]) (fun e => neg_ne_zero.2 (h e)) (by linarith)
      rw [gneg, fneg, abs_neg, neg_inj] at this
      exact this
    rw [abs_of_nonneg h0] at ht
    rcases le_total t (r / 2) with h1 | h1
    · have hr0 : 0 < r := hr.lt_of_ne fun e => h e.symm (le_antisymm (by linarith) h0)
      have p : 0 ≤ t / r := div_nonneg h0 hr
      have q : t / r ≤ 1 / 2 := by rw [div_le_iff₀ hr0]; linarith
      rw [gin _ _ (by rwa [abs_of_nonneg h0]), abs_of_nonneg p, fin _ _ (by rwa [abs_of_nonneg p])]
      exact ⟨by linarith, mul_div_cancel₀ _ hr0.ne', fun e => absurd e hr0.ne'⟩
    · have ht0 : 0 < t := by
        rcases hr.eq_or_lt with e | e
        · exact h0.lt_of_ne fun e' => h e.symm e'.symm
        · linarith
      have d : 0 < 2 - r := by linarith
      have p : 0 ≤ (t - r / 2) / (2 - r) := div_nonneg (by linarith) d.le
      have q : (t - r / 2) / (2 - r) ≤ 1 / 2 := by rw [div_le_iff₀ d]; linarith
      rw [gout _ _ ht0 hr h1, abs_of_nonneg (by linarith), fout _ _ (by linarith)]
      refine ⟨by linarith, ?_, fun e => ?_⟩
      · rw [add_sub_cancel_left, div_mul_cancel₀ _ d.ne']; ring
      · have : 0 < (t - r / 2) / (2 - r) := div_pos (by rw [e]; linarith) d
        linarith
  have half : ∀ r u, 0 ≤ r → r ≤ 1 → |u| ≤ 1 → (r = 0 → 1 / 2 < |u|) → (f r u = r / 2 ↔ u = 1 / 2) := by
    intro r u hr hr1 hu h
    have e : f r (1 / 2) = r / 2 := by rw [fout _ _ le_rfl]; ring
    refine ⟨fun h' => ?_, fun h' => by rw [h', e]⟩
    rcases hr.eq_or_lt with h0 | h0
    · exact absurd (by rw [h', ← h0, zero_div]) ((gf r u hr hr1 hu h).2.2 h0.symm)
    · have h2 : |(1 / 2 : ℝ)| = 1 / 2 := abs_of_pos (by norm_num)
      have e1 := (gf r u hr hr1 hu h).2.1
      have e2 := (gf r (1 / 2) hr hr1 (by rw [h2]; norm_num) fun e => absurd e h0.ne').2.1
      rw [h', ← e, e2] at e1
      exact e1.symm
  refine ⟨fun y => f y.1 y.2, fun y => g y.1 y.2, by fun_prop, ?_, fun r hr hr1 => ⟨fun u hu h => ?_,
    fun t ht h => fg r t hr hr1 ht h, fin r, fout r, fneg r, fun u h => ⟨fend r u h, ?_⟩, fun u => ?_⟩⟩
  · refine (continuous_snd.continuousOn.div (by fun_prop) ?_).add (ContinuousOn.div (by fun_prop) (by fun_prop) ?_)
    · rintro ⟨r, t⟩ ⟨h0, h1, h2⟩
      dsimp only at h0 h1 h2 ⊢
      rcases h0.eq_or_lt with e | e
      · exact (lt_max_of_lt_right (by linarith [abs_pos.2 (h2 e.symm)])).ne'
      · exact (lt_max_of_lt_left e).ne'
    · rintro ⟨r, t⟩ ⟨h0, h1, h2⟩
      dsimp only at h0 h1 ⊢
      linarith
  · obtain ⟨a, b, c⟩ := gf r u hr hr1 hu h
    refine ⟨a, b, c, half r u hr hr1 hu h, ?_⟩
    have := half r (-u) hr hr1 (by rwa [abs_neg]) (by rwa [abs_neg])
    rw [fneg, neg_eq_iff_eq_neg, neg_eq_iff_eq_neg] at this
    exact this
  · have := (gf r u hr hr1 h.le fun _ => by rw [h]; norm_num).2.1
    rwa [fend r u h] at this
  · simp only [f]; ring

end QOU.Core.SimplexGluing
