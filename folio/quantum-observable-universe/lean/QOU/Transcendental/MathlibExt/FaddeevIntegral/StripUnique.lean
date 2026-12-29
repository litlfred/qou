/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# Two functions on the strip `0 < Re w < Re b + Re b⁻¹` with the same multipliers under the shifts by `b` and

Archimedean step: T3 `strip_unique`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- Two functions on the strip `0 < Re w < Re b + Re b⁻¹` with the same multipliers under the shifts by `b` and
`b⁻¹`, both tending to `1` as `Im w → ∞`, are equal (`Im b > 0`). -/
theorem strip_unique {b : ℂ} (hb : 0 < b.re) (hbi : 0 < b.im) {A B μ ν : ℂ → ℂ}
    (hA : ContinuousOn A {w | 0 < w.re ∧ w.re < b.re + b⁻¹.re})
    (hB : ContinuousOn B {w | 0 < w.re ∧ w.re < b.re + b⁻¹.re})
    (hμ : ∀ w : ℂ, 0 < w.re → w.re < b⁻¹.re → μ w ≠ 0)
    (A1 : ∀ w : ℂ, 0 < w.re → w.re < b⁻¹.re → A (w + b) = μ w * A w)
    (B1 : ∀ w : ℂ, 0 < w.re → w.re < b⁻¹.re → B (w + b) = μ w * B w)
    (A2 : ∀ w : ℂ, 0 < w.re → w.re < b.re → A (w + b⁻¹) = ν w * A w)
    (B2 : ∀ w : ℂ, 0 < w.re → w.re < b.re → B (w + b⁻¹) = ν w * B w)
    (lA : ∀ δ > 0, ∀ ε > 0, ∃ Y : ℝ, ∀ w : ℂ, δ ≤ w.re → w.re + δ ≤ b.re + b⁻¹.re → Y ≤ w.im → ‖A w - 1‖ < ε)
    (lB : ∀ δ > 0, ∀ ε > 0, ∃ Y : ℝ, ∀ w : ℂ, δ ≤ w.re → w.re + δ ≤ b.re + b⁻¹.re → Y ≤ w.im → ‖B w - 1‖ < ε)
    {w : ℂ} (h0 : 0 < w.re) (h1 : w.re < b.re + b⁻¹.re) : A w = B w := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hn := normSq_pos.2 hb0
  have hr2 : 0 < b⁻¹.re := by rw [inv_re]; positivity
  have hi2 : b⁻¹.im < 0 := by rw [inv_im]; exact div_neg_of_neg_of_pos (by linarith) hn
  obtain ⟨d, hd, hd1, hd2⟩ : ∃ d > 0, d ≤ b.im ∧ d ≤ -b⁻¹.im :=
    ⟨min b.im (-b⁻¹.im), lt_min hbi (by linarith), min_le_left _ _, min_le_right _ _⟩
  let N : Set ℝ := range fun p : ℤ × ℤ => p.1 * b.re + p.2 * b⁻¹.re
  -- one step
  have step : ∀ w : ℂ, 0 < w.re → w.re < b.re + b⁻¹.re → w.re ∉ N →
      ∃ w' c : ℂ, 0 < w'.re ∧ w'.re < b.re + b⁻¹.re ∧ w'.re ∉ N ∧ w.im + d ≤ w'.im ∧
        A w = c * A w' ∧ B w = c * B w' := by
    intro w h0 h1 hN
    rcases lt_trichotomy w.re b⁻¹.re with h | h | h
    · refine ⟨w + b, (μ w)⁻¹, by rw [add_re]; linarith, by rw [add_re]; linarith, ?_, by rw [add_im]; linarith, ?_, ?_⟩
      · rintro ⟨p, hp⟩
        refine hN ⟨(p.1 - 1, p.2), ?_⟩
        simp only [add_re] at hp ⊢; push_cast; linarith
      · rw [A1 w h0 h, inv_mul_cancel_left₀ (hμ w h0 h)]
      · rw [B1 w h0 h, inv_mul_cancel_left₀ (hμ w h0 h)]
    · exact absurd ⟨(0, 1), by simp [h]⟩ hN
    · have e0 : 0 < (w - b⁻¹).re := by rw [sub_re]; linarith
      have e1 : (w - b⁻¹).re < b.re := by rw [sub_re]; linarith
      refine ⟨w - b⁻¹, ν (w - b⁻¹), e0, by linarith, ?_, by rw [sub_im]; linarith, ?_, ?_⟩
      · rintro ⟨p, hp⟩
        refine hN ⟨(p.1, p.2 + 1), ?_⟩
        simp only [sub_re] at hp ⊢; push_cast; linarith
      · rw [← A2 _ e0 e1, sub_add_cancel]
      · rw [← B2 _ e0 e1, sub_add_cancel]
  have many : ∀ w : ℂ, 0 < w.re → w.re < b.re + b⁻¹.re → w.re ∉ N → ∀ n : ℕ,
      ∃ w' c : ℂ, 0 < w'.re ∧ w'.re < b.re + b⁻¹.re ∧ w'.re ∉ N ∧ w.im + n * d ≤ w'.im ∧
        A w = c * A w' ∧ B w = c * B w' := by
    intro w h0 h1 hN n
    induction n with
    | zero => exact ⟨w, 1, h0, h1, hN, by simp, by simp, by simp⟩
    | succ n ih =>
      obtain ⟨w', c, a1, a2, a3, a4, a5, a6⟩ := ih
      obtain ⟨w'', c', b1, b2, b3, b4, b5, b6⟩ := step w' a1 a2 a3
      exact ⟨w'', c * c', b1, b2, b3, by push_cast; linarith, by rw [a5, b5]; ring, by rw [a6, b6]; ring⟩
  -- land in a compact part of the strip
  obtain ⟨δ, hδ, hδ1, hδ2⟩ : ∃ δ > 0, 2 * δ ≤ b.re ∧ 2 * δ ≤ b⁻¹.re :=
    ⟨min b.re b⁻¹.re / 2, by have := lt_min hb hr2; linarith, by linarith [min_le_left b.re b⁻¹.re],
      by linarith [min_le_right b.re b⁻¹.re]⟩
  have land : ∀ w : ℂ, 0 < w.re → w.re < b.re + b⁻¹.re → w.re ∉ N → ∀ n : ℕ,
      ∃ w' c : ℂ, δ ≤ w'.re ∧ w'.re + δ ≤ b.re + b⁻¹.re ∧ w.im + n * d ≤ w'.im ∧
        A w = c * A w' ∧ B w = c * B w' := by
    intro w h0 h1 hN n
    obtain ⟨v, c, a1, a2, a3, a4, a5, a6⟩ := many w h0 h1 hN n
    by_cases g1 : v.re < δ
    · have g2 : v.re < b⁻¹.re := by linarith
      refine ⟨v + b, c * (μ v)⁻¹, by rw [add_re]; linarith, by rw [add_re]; linarith, by rw [add_im]; linarith, ?_, ?_⟩
      · rw [A1 v a1 g2, a5]; field_simp [hμ v a1 g2]
      · rw [B1 v a1 g2, a6]; field_simp [hμ v a1 g2]
    push_neg at g1
    by_cases g2 : b.re + b⁻¹.re < v.re + δ
    · have e0 : 0 < (v - b⁻¹).re := by rw [sub_re]; linarith
      have e1 : (v - b⁻¹).re < b.re := by rw [sub_re]; linarith
      refine ⟨v - b⁻¹, c * ν (v - b⁻¹), by rw [sub_re]; linarith, by rw [sub_re]; linarith,
        by rw [sub_im]; linarith, ?_, ?_⟩
      · rw [mul_assoc, ← A2 _ e0 e1, sub_add_cancel, a5]
      · rw [mul_assoc, ← B2 _ e0 e1, sub_add_cancel, a6]
    push_neg at g2
    exact ⟨v, c, g1, g2, a4, a5, a6⟩
  -- the generic case
  have gen : ∀ w : ℂ, 0 < w.re → w.re < b.re + b⁻¹.re → w.re ∉ N → A w = B w := by
    intro w h0 h1 hN
    choose u c c1 c2 c3 c4 c5 using land w h0 h1 hN
    have hY : ∀ Y : ℝ, ∀ᶠ n : ℕ in atTop, Y ≤ (u n).im := fun Y => by
      have : Tendsto (fun n : ℕ => w.im + n * d) atTop atTop :=
        tendsto_atTop_add_const_left _ _ (tendsto_natCast_atTop_atTop.atTop_mul_const hd)
      exact (this.eventually_ge_atTop Y).mono fun n hn => hn.trans (c3 n)
    have tA : Tendsto (fun n => A (u n)) atTop (𝓝 1) := by
      rw [Metric.tendsto_atTop']
      intro ε hε
      obtain ⟨Y, hYY⟩ := lA δ hδ ε hε
      obtain ⟨n0, hn0⟩ := eventually_atTop.1 (hY Y)
      exact ⟨n0, fun n hn => by rw [dist_eq_norm]; exact hYY _ (c1 n) (c2 n) (hn0 n (le_of_lt hn))⟩
    have tB : Tendsto (fun n => B (u n)) atTop (𝓝 1) := by
      rw [Metric.tendsto_atTop']
      intro ε hε
      obtain ⟨Y, hYY⟩ := lB δ hδ ε hε
      obtain ⟨n0, hn0⟩ := eventually_atTop.1 (hY Y)
      exact ⟨n0, fun n hn => by rw [dist_eq_norm]; exact hYY _ (c1 n) (c2 n) (hn0 n (le_of_lt hn))⟩
    have tc : Tendsto c atTop (𝓝 (A w)) := by
      have h2 : Tendsto (fun n => A w / A (u n)) atTop (𝓝 (A w)) := by
        simpa only [div_one] using! (tendsto_const_nhds (x := A w)).div tA one_ne_zero
      refine h2.congr' ((tA.eventually_ne one_ne_zero).mono fun n hn => ?_)
      rw [div_eq_iff hn]; exact c4 n
    have h3 : Tendsto (fun n => c n * B (u n)) atTop (𝓝 (A w)) := by simpa using tc.mul tB
    exact tendsto_nhds_unique (h3.congr fun n => (c5 n).symm) tendsto_const_nhds
  -- the general case by density
  let S : Set ℂ := {w | 0 < w.re ∧ w.re < b.re + b⁻¹.re}
  have hSo : IsOpen S := (isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_re continuous_const)
  have hD : Dense (re ⁻¹' Nᶜ) :=
    ((Set.countable_range _).dense_compl ℝ).preimage isOpenMap_re
  have hcl : w ∈ closure (S ∩ re ⁻¹' Nᶜ) := hD.open_subset_closure_inter hSo ⟨h0, h1⟩
  haveI : (𝓝[S ∩ re ⁻¹' Nᶜ] w).NeBot := mem_closure_iff_nhdsWithin_neBot.1 hcl
  have t1 := ((hA w ⟨h0, h1⟩).mono (inter_subset_left (t := re ⁻¹' Nᶜ))).tendsto
  have t2 := ((hB w ⟨h0, h1⟩).mono (inter_subset_left (t := re ⁻¹' Nᶜ))).tendsto
  exact tendsto_nhds_unique (t1.congr' (eventually_of_mem self_mem_nhdsWithin fun v hv => gen v hv.1.1 hv.1.2 hv.2)) t2

end Complex.Faddeev
