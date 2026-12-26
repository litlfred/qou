import QOU.Transcendental.QCalculus.ExtendedBloch.OverFTShift

/-!
# The five-term relation over the upper half plane, and its lifts: `overFT_zeroLift`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem overFT_zeroLift {x y : ℂ} (h : Good x y) : OverFT (zeroLift x y) :=
  ⟨fun i => isLift_zeroPt (five_ne h i).1 (five_ne h i).2, x, y, h, fun _ => rfl⟩

end ExtendedBloch
