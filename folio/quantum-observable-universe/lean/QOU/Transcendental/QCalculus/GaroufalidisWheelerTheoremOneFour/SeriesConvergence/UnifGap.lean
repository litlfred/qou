/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesConvergence.QhSeriesConvergesTo

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `unif_gap`

Convergence of the `q`-hypergeometric series.

Archimedean step: T3 `unif_gap`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

theorem unif_gap {w : SeriesParam ι} (h : SeriesOK w) : ∃ ε > 0, ∀ᶠ w' in 𝓝 w, ∀ i, ∀ l : ℕ, ε ≤ ‖1 - w'.2.2.1 i * w'.2.2.2 ^ l‖ := by
  obtain ⟨-, hq, hb⟩ := h
  have key : ∀ i, ∃ ε > 0, ∀ᶠ w' in 𝓝 w, ∀ l : ℕ, ε ≤ ‖1 - w'.2.2.1 i * w'.2.2.2 ^ l‖ := fun i => by
    obtain ⟨ρ, h1, h2⟩ := exists_between hq
    have hρ := (norm_nonneg _).trans h1.le
    have ht : Tendsto (fun l : ℕ => (‖w.2.2.1 i‖ + 1) * ρ ^ l) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hρ h2).const_mul (‖w.2.2.1 i‖ + 1)
    obtain ⟨L, hL⟩ := eventually_atTop.1 (ht.eventually (gt_mem_nhds (by norm_num : (0:ℝ) < 1 / 2)))
    obtain ⟨ε, hε, hε'⟩ := exists_lb (ι := Fin L) (ε := fun l => ‖1 - w.2.2.1 i * w.2.2.2 ^ (l:ℕ)‖ / 2) fun l => by
      have := norm_pos_iff.2 (sub_ne_zero.2 (hb i l).symm); positivity
    refine ⟨min ε (1 / 2), lt_min hε (by norm_num), ?_⟩
    have e1 : ∀ᶠ w' : SeriesParam ι in 𝓝 w, ∀ l : Fin L, ‖1 - w.2.2.1 i * w.2.2.2 ^ (l:ℕ)‖ / 2 < ‖1 - w'.2.2.1 i * w'.2.2.2 ^ (l:ℕ)‖ :=
      eventually_all.2 fun l => by
        have : ContinuousAt (fun w' : SeriesParam ι => ‖1 - w'.2.2.1 i * w'.2.2.2 ^ (l:ℕ)‖) w := by fun_prop
        exact this.eventually (lt_mem_nhds (half_lt_self (norm_pos_iff.2 (sub_ne_zero.2 (hb i l).symm))))
    have e2 : ∀ᶠ w' : SeriesParam ι in 𝓝 w, ‖w'.2.2.2‖ < ρ := by
      have : ContinuousAt (fun w' : SeriesParam ι => ‖w'.2.2.2‖) w := by fun_prop
      exact this.eventually (gt_mem_nhds h1)
    have e3 : ∀ᶠ w' : SeriesParam ι in 𝓝 w, ‖w'.2.2.1 i‖ < ‖w.2.2.1 i‖ + 1 := by
      have : ContinuousAt (fun w' : SeriesParam ι => ‖w'.2.2.1 i‖) w := by fun_prop
      exact this.eventually (gt_mem_nhds (lt_add_one _))
    filter_upwards [e1, e2, e3] with w' h3 h4 h5 l
    rcases lt_or_ge l L with hl | hl
    · exact ((min_le_left _ _).trans (hε' ⟨l, hl⟩)).trans (h3 ⟨l, hl⟩).le
    · refine (min_le_right _ _).trans ?_
      have h6 := norm_sub_norm_le (1:ℂ) (w'.2.2.1 i * w'.2.2.2 ^ l)
      rw [norm_one, norm_mul, norm_pow] at h6
      have h7 : ‖w'.2.2.1 i‖ * ‖w'.2.2.2‖ ^ l ≤ (‖w.2.2.1 i‖ + 1) * ρ ^ l := by gcongr
      have := hL l hl
      linarith
  choose ε hε h2 using key
  obtain ⟨ε₀, h0, h0'⟩ := exists_lb hε
  exact ⟨ε₀, h0, (eventually_all.2 h2).mono fun w' h i l => (h0' i).trans (h i l)⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
