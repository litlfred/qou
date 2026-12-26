import QOU.Transcendental.QCalculus.ExtendedBloch.DevMk

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `rogers_eq`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

namespace Cover

theorem rogers_eq (c : Cover) : c.rogers = rog c.dev := by
  induction c using Quot.ind with
  | mk t => exact (rog_coords t.1 t.2.1 t.2.2).symm

end Cover

end ExtendedBloch
