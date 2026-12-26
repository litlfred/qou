/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesConvergence.AnaTermFactor

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `qhSeries_bound`

Convergence of the `q`-hypergeometric series.

Archimedean step: T3 `qhSeries_bound`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

/-- uniform geometric bound for the terms -/
theorem qhSeries_bound {w : SeriesParam ι} (h : SeriesOK w) (ht : ‖w.1‖ < 1) : ∃ b : ℕ → ℝ, Summable b ∧
    ∀ᶠ w' in 𝓝 w, ∀ k, ‖∏ l ∈ Finset.range k, termFactor w' l‖ ≤ b k := by
  obtain ⟨ε, hε, h1⟩ := unif_gap h
  obtain ⟨ρ, r1, r2⟩ := exists_between ht
  obtain ⟨σ, s1, s2⟩ := exists_between h.2.1
  set M := ∑ i, (‖w.2.1 i‖ + 1 + (‖w.2.2.1 i‖ + 1)) with hM
  have hM0 : 0 ≤ M := Finset.sum_nonneg fun i _ => by positivity
  have hMi : ∀ i, ‖w.2.1 i‖ + 1 + (‖w.2.2.1 i‖ + 1) ≤ M := fun i =>
    Finset.single_le_sum (f := fun i => ‖w.2.1 i‖ + 1 + (‖w.2.2.1 i‖ + 1)) (fun i _ => by positivity) (Finset.mem_univ i)
  have hρ := (norm_nonneg _).trans r1.le
  refine ⟨fun k => Real.exp (Fintype.card ι * (2 * M / ε) * (1 - σ)⁻¹) * ρ ^ k, (summable_geometric_of_lt_one hρ r2).mul_left _, ?_⟩
  have c1 : ContinuousAt (fun w' : SeriesParam ι => ‖w'.1‖) w := by fun_prop
  have c2 : ContinuousAt (fun w' : SeriesParam ι => ‖w'.2.2.2‖) w := by fun_prop
  have c3 : ∀ i, ContinuousAt (fun w' : SeriesParam ι => ‖w'.2.1 i‖) w := fun i => by fun_prop
  have c4 : ∀ i, ContinuousAt (fun w' : SeriesParam ι => ‖w'.2.2.1 i‖) w := fun i => by fun_prop
  filter_upwards [h1, c1.eventually (gt_mem_nhds r1), c2.eventually (gt_mem_nhds s1),
    eventually_all.2 fun i => (c3 i).eventually (gt_mem_nhds (lt_add_one _)),
    eventually_all.2 fun i => (c4 i).eventually (gt_mem_nhds (lt_add_one _))] with w' h2 h3 h4 h5 h6 k
  have := iter_bound (q := w'.2.2.2) (t := w'.1) (h4.trans s2) hM0 hε (a := w'.2.1) (b := w'.2.2.1)
    (g := fun k => ∏ l ∈ Finset.range k, termFactor w' l)
    (fun i => by have := hMi i; have := h5 i; have := norm_nonneg (w.2.2.1 i); linarith)
    (fun i => by have := hMi i; have := h6 i; have := norm_nonneg (w.2.1 i); linarith) h2
    (fun n => by simp only [Finset.prod_range_succ, termFactor]; ring) k
  simp only [Finset.range_zero, Finset.prod_empty, norm_one, mul_one] at this
  refine this.trans ?_
  have h7 : (1 - ‖w'.2.2.2‖)⁻¹ ≤ (1 - σ)⁻¹ := inv_anti₀ (by linarith) (by linarith)
  gcongr

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
