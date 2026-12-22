import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.Round

/-!
# `CechSubdivMesh`, step 4 of 6: `exists_round`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_round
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

theorem exists_round (M : ℝ) (S : GTri Ω) (hB : S.Bounded M) (hR : Reach G U₀ S.T.fam) (k : ℕ) :
    ∃ S' : GTri Ω, S'.Bounded (M * (9 / 10) ^ k) ∧ Reach G U₀ S'.T.fam := by
  induction k with
  | zero => exact ⟨S, by simpa using hB, hR⟩
  | succ k ih =>
    obtain ⟨S₁, hB₁, hR₁⟩ := ih
    obtain ⟨S₂, hB₂, hR₂⟩ := round (G := G) (U₀ := U₀) _ _ S₁ hB₁ le_rfl hR₁
    refine ⟨S₂, fun f hf x hx y hy => ?_, hR₂⟩
    have := hB₂ f hf x hx y hy
    rw [pow_succ]; linarith

end GTri

end CentralExtension.Cech.PL
