import QOU.Transcendental.QCalculus.ExtendedBloch.ActMk

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `rogers_mk`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

namespace Cover

theorem rogers_mk (w : SplitPlane) (p q : ℤ) : rogers (mk w p q) = rogersPQ w p q := rfl

end Cover

end ExtendedBloch
