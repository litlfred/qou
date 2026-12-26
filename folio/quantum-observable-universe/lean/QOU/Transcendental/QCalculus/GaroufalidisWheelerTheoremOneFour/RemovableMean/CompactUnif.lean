/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovableMean.MeanRemovable

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `compact_unif`

Removal of singularities by the mean over a circle.

Archimedean step: T3 `compact_unif`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem compact_unif {S : E → ℂ} {x v : E} {K : Set ℂ} (hK : IsCompact K) (h : ∀ ζ ∈ K, MultiAnalytic S (x + ζ • v)) :
    ∃ M : ℝ, ∀ᶠ p in 𝓝 x, ∀ ζ ∈ K, CurveAnalytic S (p + ζ • v) ∧ ‖S (p + ζ • v)‖ ≤ M := by
  refine hK.induction_on (p := fun K => ∃ M : ℝ, ∀ᶠ p in 𝓝 x, ∀ ζ ∈ K, CurveAnalytic S (p + ζ • v) ∧ ‖S (p + ζ • v)‖ ≤ M) ⟨0, by simp⟩ ?_ ?_ ?_
  · rintro s t hst ⟨M, hM⟩; exact ⟨M, hM.mono fun p hp ζ hζ => hp ζ (hst hζ)⟩
  · rintro s t ⟨M, hM⟩ ⟨M', hM'⟩
    refine ⟨max M M', ?_⟩
    filter_upwards [hM, hM'] with p h1 h2 ζ hζ
    rcases hζ with hζ | hζ
    · exact ⟨(h1 ζ hζ).1, (h1 ζ hζ).2.trans (le_max_left _ _)⟩
    · exact ⟨(h2 ζ hζ).1, (h2 ζ hζ).2.trans (le_max_right _ _)⟩
  · intro ζ hζ
    have h1 := (h ζ hζ).and ((h ζ hζ).continuousAt.norm.eventually (gt_mem_nhds (lt_add_one _)))
    have hc : ContinuousAt (fun q : E × ℂ => q.1 + q.2 • v) (x, ζ) := by fun_prop
    have h2 := hc.eventually h1
    rw [nhds_prod_eq] at h2
    obtain ⟨StateParam, hV, SeriesParam, hW, hVW⟩ := Filter.eventually_prod_iff.1 h2 |> fun ⟨pa, ha, basePoint, hb, h⟩ => (⟨{x | pa x}, ha, {x | basePoint x}, hb, fun x hx y hy => h hx hy⟩ :
      ∃ StateParam ∈ 𝓝 x, ∃ SeriesParam ∈ 𝓝 ζ, ∀ p ∈ StateParam, ∀ ζ ∈ SeriesParam, CurveAnalytic S (p + ζ • v) ∧ ‖S (p + ζ • v)‖ < _)
    exact ⟨SeriesParam, mem_nhdsWithin_of_mem_nhds hW, _, Filter.mem_of_superset hV fun p hp ζ hζ => ⟨(hVW p hp ζ hζ).1, (hVW p hp ζ hζ).2.le⟩⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
