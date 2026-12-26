import QOU.Transcendental.QCalculus.ExtendedBloch.ExpLog1z

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `z_ne_zero`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

namespace SplitPlane

theorem z_ne_zero (w : SplitPlane) : w.z ≠ 0 := w.exp_logz ▸ exp_ne_zero _

end SplitPlane

end ExtendedBloch
