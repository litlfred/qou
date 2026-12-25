import QOU.Transcendental.QCalculus.ExtendedBloch.IsLiftDev

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `dev_act`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

namespace Cover

theorem dev_act (p q : ℤ) (c : Cover) : (c.act p q).dev = shiftPt p q c.dev := by
  induction c using Quot.ind with
  | mk t =>
    change coords (t.1, t.2.1 + p, t.2.2 + q) = shiftPt p q (coords t)
    refine Prod.ext rfl (Prod.ext ?_ ?_)
    · simp only [coords, shiftPt]; push_cast; ring
    · simp only [coords, shiftPt]; push_cast; ring

end Cover

end ExtendedBloch
