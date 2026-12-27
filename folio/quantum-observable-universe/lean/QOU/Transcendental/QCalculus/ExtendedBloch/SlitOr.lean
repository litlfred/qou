import QOU.Transcendental.QCalculus.ExtendedBloch.Log1zEq

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `slit_or`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

namespace SplitPlane

theorem slit_or (w : SplitPlane) : w.z ∈ notCut ∨ w.z ∈ slitPlane := by
  by_cases h : w.z ∈ notCut
  · exact Or.inl h
  · rw [mem_notCut_iff] at h
    push_neg at h
    exact Or.inr (Or.inl (by linarith [h.2]))

end SplitPlane

end ExtendedBloch
