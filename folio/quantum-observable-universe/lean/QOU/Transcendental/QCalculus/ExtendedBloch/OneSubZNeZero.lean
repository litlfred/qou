import QOU.Transcendental.QCalculus.ExtendedBloch.ZNeZero

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `one_sub_z_ne_zero`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

namespace SplitPlane

theorem one_sub_z_ne_zero (w : SplitPlane) : 1 - w.z ≠ 0 := w.exp_log1z ▸ exp_ne_zero _

end SplitPlane

end ExtendedBloch
