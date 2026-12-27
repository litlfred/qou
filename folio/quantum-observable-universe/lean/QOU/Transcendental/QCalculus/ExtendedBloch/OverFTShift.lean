import QOU.Transcendental.QCalculus.ExtendedBloch.IsLiftZeroPt

/-!
# The five-term relation over the upper half plane, and its lifts: `overFT_shift`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem overFT_shift {W : Fin 5 → ℂ × ℂ × ℂ} (h : OverFT W) (p q : Fin 5 → ℤ) :
    OverFT (shift p q W) :=
  ⟨fun i => isLift_shiftPt (h.1 i) _ _, h.2⟩

end ExtendedBloch
