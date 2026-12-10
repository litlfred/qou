import QOU.Transcendental.BraidKnotOctonion.WhiteheadLinkScaffold
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen

/-!
# `WhiteheadMajorantRate`, step 1 of 14: `clausen_two_pi_sub_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadMajorantRate.lean`.

Archimedean step: T3 clausen_two_pi_sub_eq
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-! ## W6a — clausen antisymmetry and the 1D monotone bricks -/

/-- Antisymmetry of `clausen` about `π` on `[0, 2π]`:
    `clausen(2π − x) = −clausen x` — the integral-side transport of the
    series identity `Cl_2_two_pi_sub` through the `clausen = Cl₂` bridge,
    with the endpoints closed by `clausen_zero` / `clausen_two_pi`. -/
theorem clausen_two_pi_sub_eq {x : ℝ} (h0 : 0 ≤ x) (h2 : x ≤ 2 * π) :
    clausen (2 * π - x) = -clausen x := by
  have hpi := Real.pi_pos
  rcases eq_or_lt_of_le h0 with hx0 | hx0
  · rw [← hx0]
    norm_num [clausen_two_pi, clausen_zero]
  rcases eq_or_lt_of_le h2 with hx2 | hx2
  · rw [hx2]
    norm_num [clausen_two_pi, clausen_zero]
  have hb1 : clausen (2 * π - x) = ClausenFunctionMathlibFiller.Cl_2 (2 * π - x) :=
    clausen_eq_series ⟨by linarith, by linarith⟩
  have hb2 : clausen x = ClausenFunctionMathlibFiller.Cl_2 x :=
    clausen_eq_series ⟨hx0, hx2⟩
  rw [hb1, hb2, Cl_2_two_pi_sub]

end QOU.Knot.FigureEightVolume
