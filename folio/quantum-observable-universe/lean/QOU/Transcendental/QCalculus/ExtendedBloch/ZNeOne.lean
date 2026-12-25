import QOU.Transcendental.QCalculus.ExtendedBloch.OneSubZNeZero

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `z_ne_one`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

namespace SplitPlane

theorem z_ne_one (w : SplitPlane) : w.z ≠ 1 := fun h => w.one_sub_z_ne_zero (by rw [h, sub_self])

end SplitPlane

end ExtendedBloch
