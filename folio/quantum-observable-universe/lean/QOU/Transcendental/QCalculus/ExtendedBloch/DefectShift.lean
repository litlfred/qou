import QOU.Transcendental.QCalculus.ExtendedBloch.AltSumShiftZeroLift

/-!
# The five-term relation over the upper half plane, and its lifts: `defect_shift`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem defect_shift {W : Fin 5 → ℂ × ℂ × ℂ} (h : defect W = 0) {p q : Fin 5 → ℤ}
    (hv : InV p q) : defect (shift p q W) = 0 := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := hv
  funext j
  have e := congrFun h j
  fin_cases j
  · change (W 2).2.1 - ((W 1).2.1 - (W 0).2.1) = 0 at e
    change ((W 2).2.1 + p 2 * (Real.pi * I)) - (((W 1).2.1 + p 1 * (Real.pi * I))
      - ((W 0).2.1 + p 0 * (Real.pi * I))) = 0
    rw [h1]; push_cast; linear_combination e
  · change (W 3).2.1 - ((W 1).2.1 - (W 0).2.1 + (W 1).2.2 - (W 0).2.2) = 0 at e
    change ((W 3).2.1 + p 3 * (Real.pi * I)) - (((W 1).2.1 + p 1 * (Real.pi * I))
      - ((W 0).2.1 + p 0 * (Real.pi * I)) + ((W 1).2.2 + q 1 * (Real.pi * I))
      - ((W 0).2.2 + q 0 * (Real.pi * I))) = 0
    rw [h2]; push_cast; linear_combination e
  · change (W 3).2.2 - ((W 2).2.2 - (W 1).2.2) = 0 at e
    change ((W 3).2.2 + q 3 * (Real.pi * I)) - (((W 2).2.2 + q 2 * (Real.pi * I))
      - ((W 1).2.2 + q 1 * (Real.pi * I))) = 0
    rw [h3]; push_cast; linear_combination e
  · change (W 4).2.1 - ((W 1).2.2 - (W 0).2.2) = 0 at e
    change ((W 4).2.1 + p 4 * (Real.pi * I)) - (((W 1).2.2 + q 1 * (Real.pi * I))
      - ((W 0).2.2 + q 0 * (Real.pi * I))) = 0
    rw [h4]; push_cast; linear_combination e
  · change (W 4).2.2 - ((W 2).2.2 - (W 1).2.2 - (W 0).2.1) = 0 at e
    change ((W 4).2.2 + q 4 * (Real.pi * I)) - (((W 2).2.2 + q 2 * (Real.pi * I))
      - ((W 1).2.2 + q 1 * (Real.pi * I)) - ((W 0).2.1 + p 0 * (Real.pi * I))) = 0
    rw [h5]; push_cast; linear_combination e

end ExtendedBloch
