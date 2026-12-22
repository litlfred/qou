import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.HasDerivAtPhiPrime
import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.PhiInteriorBracket
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst.CellDefectSubMidpointLe
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.SmoothDefectSqueeze
import QOU.Core.KashaevLevelProduct

/-!
# `LogSineSharpConstant`, step 6 of 10: `phi_sub_cell_bracket`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 phi_sub_cell_bracket
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ### Convergence: from the two envelopes to the Euler–Maclaurin term

`phi_interior_bracket` brackets the interior-cell defect sum `S` between
`(h²/2)·R` and `(h²/2)·L`, where

    L = Σ_{i=1}^{n−1} φ′(x_i),      R = Σ_{i=1}^{n−1} φ′(x_{i+1})

are the left- and right-endpoint Riemann sums of `φ′` over `[h, nh]`.  Two
telescopes turn that into the sharp statement:

* the same antitone MVT bracket applied to `φ` itself gives
  `h·R ≤ φ(nh) − φ(h) ≤ h·L` — so `φ(nh) − φ(h)` is trapped between the very
  same two sums (`phi_riemann_sum_bracket`);
* `L − R = φ′(h) − φ′(nh)` telescopes exactly (`sum_phiDeriv_telescope`).

Combining, `S` and `(h/2)·(φ(nh) − φ(h))` differ by at most
`(h²/2)·(φ′(h) − φ′(nh))`.  Since `φ′(x) = cot x − 1/x → 0` as `x → 0⁺` and
`φ′(nh) → φ′(rπ)` is finite, that error is `O(h²)`, while the identified term
is `(h/2)·(φ(nh) − φ(h))` — van der Veen's missing `½`.  No limit is taken
here: the statement is a finite, effective inequality valid for every
`0 < h` and every `n ≥ 1` with `nh < π`.
-/

/-- **MVT bracket for `φ` on one cell** `[a, a+h] ⊆ (0, π)`: the increment is
    trapped between `h·φ′` at the two endpoints, `φ′` being antitone. -/
theorem phi_sub_cell_bracket {a h : ℝ} (hh : 0 < h) (ha : 0 < a)
    (hup : a + h < π) :
    h * phiDeriv (a + h) ≤ phi (a + h) - phi a
      ∧ phi (a + h) - phi a ≤ h * phiDeriv a := by
  have hres := sub_bracket_of_antitoneOn_deriv (f := phi) (f' := phiDeriv)
    (a := a) (b := a + h) (u := a)
    (fun x hx => hasDerivAt_phi' (lt_of_lt_of_le ha hx.1)
      (lt_of_le_of_lt hx.2 hup))
    (phiDeriv_antitoneOn ha hup) le_rfl (by linarith)
  simpa using hres
end QOU.Knot.FigureEightVolume
