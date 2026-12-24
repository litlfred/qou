import QOU.Transcendental.QCalculus.ExtendedBloch.RogersMk

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `dev_mk`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

namespace Cover

theorem dev_mk (w : SplitPlane) (p q : ℤ) : dev (mk w p q) = coords (w, p, q) := rfl

end Cover

end ExtendedBloch
