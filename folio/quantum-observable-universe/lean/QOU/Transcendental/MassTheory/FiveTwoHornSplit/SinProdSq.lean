import QOU.Transcendental.MassTheory.FiveTwoHornSplit.OhtsukiSumEq

/-!
# `FiveTwoHornSplit`, step 13 of 20: `sinProd_sq`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T1 sinProd_sq
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

theorem sinProd_sq (N n : ℕ) : sinProd N n ^ 2 = kashaevProd N n := by
  induction n with
  | zero => simp [sinProd]
  | succ n ih =>
    have hs : sinProd N (n + 1)
        = sinProd N n * (2 * Real.sin (((n + 1 : ℕ) : ℝ) * π / N)) := by
      unfold sinProd; rw [Finset.prod_Icc_succ_top (by omega)]
    rw [hs, kashaevProd_succ, ← ih]; push_cast; ring

end QOU.Knot.FiveTwoHorn
