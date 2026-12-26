import QOU.Transcendental.QCalculus.ExtendedBloch.ExpLogz

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `exp_log1z`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

namespace SplitPlane

theorem exp_log1z (w : SplitPlane) : exp w.log1z = 1 - w.z := w.2.2.1

end SplitPlane

end ExtendedBloch
