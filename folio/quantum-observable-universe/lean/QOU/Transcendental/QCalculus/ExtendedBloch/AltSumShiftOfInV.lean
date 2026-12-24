import QOU.Transcendental.QCalculus.ExtendedBloch.DefectShift

/-!
# The five-term relation over the upper half plane, and its lifts: `altSum_shift_of_inV`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem altSum_shift_of_inV {x y : ℂ} (h : FTplus x y) {p q : Fin 5 → ℤ} (hv : InV p q) :
    altSum (shift p q (zeroLift x y)) = 0 := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := hv
  rw [altSum_shift_zeroLift h, h1, h2, h3, h4, h5]
  push_cast
  rw [← map_zero cls]
  congr 1
  ring

end ExtendedBloch
