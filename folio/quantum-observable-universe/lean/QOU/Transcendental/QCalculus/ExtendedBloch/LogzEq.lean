import QOU.Transcendental.QCalculus.ExtendedBloch.EqLogOfSlit

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `logz_eq`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

namespace SplitPlane

theorem logz_eq (w : SplitPlane) (h : w.z ∈ slitPlane) : w.logz = log w.z :=
  eq_log_of_slit w.exp_logz w.2.2.2.1 h

end SplitPlane

end ExtendedBloch
