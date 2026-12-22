import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.ExistsFine

/-!
# `CechSubdivMesh`, step 6 of 6: `dist_lt_of_mem_fam`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 dist_lt_of_mem_fam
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

/-- **Two points of one star are less than `δ` apart once `e2 ≤ r ^ 2` and `2 * r < δ`.** -/
theorem dist_lt_of_mem_fam {r δ : ℝ} (hr : 0 ≤ r) (hB : S.Bounded (r ^ 2)) (hδ : 2 * r < δ)
    {w : S.T.V} {x y : Ω} (hx : x ∈ S.T.fam w) (hy : y ∈ S.T.fam w) : dist x y < δ := by
  have hδ0 : 0 < δ := lt_of_le_of_lt (by positivity) hδ
  rw [Subtype.dist_eq, dist_pi_lt_iff hδ0]
  intro i
  rw [Real.dist_eq]
  have h1 := S.abs_sub_le_of_mem_fam hr hB hx i
  have h2 := S.abs_sub_le_of_mem_fam hr hB hy i
  calc |x.1 i - y.1 i| = |(x.1 i - S.P w i) - (y.1 i - S.P w i)| := by ring_nf
    _ ≤ |x.1 i - S.P w i| + |y.1 i - S.P w i| := abs_sub _ _
    _ < δ := by linarith

end GTri

end CentralExtension.Cech.PL
