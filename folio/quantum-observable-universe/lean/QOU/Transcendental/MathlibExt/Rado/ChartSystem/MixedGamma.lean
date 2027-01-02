/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.OutNotD

/-!
# The segments seen in one chart: `mixed_γ`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `mixed_γ`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section Classify

variable [T2Space X] (m : ι)

/-- A point shared by an in and an out segment lies on the circle. -/
theorem mixed_γ {σ σ' : S d hfin} (hσ : σ.1 ≠ m) (hσ' : σ'.1 ≠ m) (h : In d hfin m σ)
    (h' : ¬ In d hfin m σ') {s s' : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (hs' : s' ∈ Icc (0 : ℝ) 1)
    (he : π d hfin σ s = π d hfin σ' s') : π d hfin σ s ∈ (d m).γ := by
  have hE := in_E d hfin m hσ h ⟨s, hs, rfl⟩
  have hD := out_not_D d hfin m hσ' h' hs'
  rw [← he] at hD
  rw [(d m).E_eq_D_union_γ] at hE
  exact hE.resolve_left hD

end Classify

end Segs

end MathlibExt.Rado
