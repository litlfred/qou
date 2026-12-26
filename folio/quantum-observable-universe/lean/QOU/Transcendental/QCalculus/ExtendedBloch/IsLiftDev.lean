import QOU.Transcendental.QCalculus.ExtendedBloch.RogersEq

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `isLift_dev`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

namespace Cover

theorem isLift_dev (c : Cover) : IsLift c.dev := by
  induction c using Quot.ind with
  | mk t => exact isLift_coords t

end Cover

end ExtendedBloch
