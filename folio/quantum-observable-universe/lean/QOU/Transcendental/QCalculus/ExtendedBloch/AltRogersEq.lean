import QOU.Transcendental.QCalculus.ExtendedBloch.ComponentUnique

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `altRogers_eq`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- The alternating sum `Σ (−1)ⁱ R(xᵢ; pᵢ, qᵢ)`. -/
noncomputable def altRogers (X : Fin 5 → Cover) : CModPiSq :=
  ∑ i : Fin 5, (-1 : ℤ) ^ (i : ℕ) • (X i).rogers

theorem altRogers_eq (X : Fin 5 → Cover) : altRogers X = altSum fun i => (X i).dev := by
  unfold altRogers altSum
  rw [Fin.sum_univ_five]
  simp only [Cover.rogers_eq]
  norm_num
  abel

end ExtendedBloch
