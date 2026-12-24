import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.ExistsRound

/-!
# `CechSubdivMesh`, step 5 of 6: `exists_fine`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_fine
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

/-- **Fine reached star covers.** -/
theorem exists_fine (M : ℝ) (S : GTri Ω) (hB : S.Bounded M) (hR : Reach G U₀ S.T.fam)
    {ε : ℝ} (hε : 0 < ε) : ∃ S' : GTri Ω, S'.Bounded ε ∧ Reach G U₀ S'.T.fam := by
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (show 0 < ε / (|M| + 1) by positivity)
    (show (9 / 10 : ℝ) < 1 by norm_num)
  obtain ⟨S', hB', hR'⟩ := exists_round (G := G) (U₀ := U₀) M S hB hR k
  refine ⟨S', fun f hf x hx y hy => ?_, hR'⟩
  have h1 := hB' f hf x hx y hy
  have hp : 0 ≤ (9 / 10 : ℝ) ^ k := by positivity
  have h2 : M * (9 / 10) ^ k ≤ |M| * (9 / 10) ^ k := mul_le_mul_of_nonneg_right (le_abs_self M) hp
  have h3 : (9 / 10 : ℝ) ^ k * (|M| + 1) < ε := (lt_div_iff₀ (by positivity)).1 hk
  nlinarith [abs_nonneg M]

/-! ### Small stars -/

end GTri

end CentralExtension.Cech.PL
