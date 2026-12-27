import QOU.Transcendental.QCalculus.ExtendedBloch.IsLiftCoords

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `rog_coords`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem rog_coords (w : SplitPlane) (p q : ℤ) : rog (coords (w, p, q)) = rogersPQ w p q := by
  have hl := isLift_coords (w, p, q)
  unfold rogersPQ rogersP
  by_cases h : w.z ∈ notCut
  · rw [show rog (coords (w, p, q)) = _ from rog_of_notCut hl h w.exp_logz, ← w.log1z_eq h]
    simp only [dilogP, if_pos h]
    congr 1
    ring
  · have hs := w.slit_or.resolve_left h
    rw [show rog (coords (w, p, q)) = _ from rog_of_slit hl hs w.exp_log1z, ← w.logz_eq hs]
    simp only [dilogP, if_neg h]
    congr 1
    ring

end ExtendedBloch
