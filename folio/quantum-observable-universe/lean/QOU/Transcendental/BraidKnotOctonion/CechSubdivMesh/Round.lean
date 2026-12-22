import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.BoundedSubdiv

/-!
# `CechSubdivMesh`, step 3 of 6: `round`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 round
-/

open CategoryTheory TopologicalSpace
open CentralExtension.CechGerbe

set_option linter.unusedSectionVars false

namespace CentralExtension.Cech.PL

variable {n : ℕ}
variable {Ω : Set (Fin n → ℝ)}

namespace GTri

variable (S : GTri Ω)

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
  {ι₀ : Type} {U₀ : ι₀ → Opens Ω}

/-- One round: all edges `≤ M` become `≤ 9M/10`, keeping the cover reached. -/
theorem round (M : ℝ) (k : ℕ) : ∀ S : GTri Ω, S.Bounded M →
    (S.longs (9 * M / 10)).card ≤ k → Reach G U₀ S.T.fam →
    ∃ S' : GTri Ω, S'.Bounded (9 * M / 10) ∧ Reach G U₀ S'.T.fam := by
  induction k with
  | zero =>
    intro S hB hk hR
    refine ⟨S, fun f hf x hx y hy => ?_, hR⟩
    by_contra h
    have : (x, y) ∈ S.longs (9 * M / 10) := (S.mem_longs).2 ⟨⟨f, hf, hx, hy⟩, not_le.1 h⟩
    have := Finset.card_pos.2 ⟨_, this⟩
    omega
  | succ k ih =>
    intro S hB hk hR
    by_cases hne : (S.longs (9 * M / 10)).Nonempty
    · obtain ⟨⟨a, b⟩, hl⟩ := hne
      have hab : a ≠ b := by
        rintro rfl
        obtain ⟨⟨f, hf, ha, -⟩, h⟩ := (S.mem_longs).1 hl
        rw [e2_self] at h
        have hM := hB f hf a ha a ha
        rw [e2_self] at hM
        linarith
      obtain ⟨hB', hc⟩ := S.bounded_subdiv hB hab hl
      exact ih (S.subdiv hab) hB' (by omega) (S.T.reach_subdiv hab hR)
    · refine ⟨S, fun f hf x hx y hy => ?_, hR⟩
      by_contra h
      exact hne ⟨(x, y), (S.mem_longs).2 ⟨⟨f, hf, hx, hy⟩, not_le.1 h⟩⟩

end GTri

end CentralExtension.Cech.PL
