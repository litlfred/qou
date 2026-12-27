import QOU.Transcendental.QCalculus.ExtendedBloch.LogzEq

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `log1z_eq`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

namespace SplitPlane

theorem log1z_eq (w : SplitPlane) (h : w.z ∈ notCut) : w.log1z = log (1 - w.z) :=
  eq_log_of_slit w.exp_log1z w.2.2.2.2 (one_sub_mem_slitPlane_iff.mpr h)

end SplitPlane

end ExtendedBloch
