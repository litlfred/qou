import QOU.Transcendental.MassTheory.FiveTwoHornSplit.NormHornPhase

/-!
# `FiveTwoHornSplit`, step 8 of 20: `sinProd_pos`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T3 sinProd_pos
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

theorem sinProd_pos {N n : ℕ} (hn : n < N) : 0 < sinProd N n := by
  unfold sinProd
  refine Finset.prod_pos (fun j hj => ?_)
  obtain ⟨hj1, hj2⟩ := Finset.mem_Icc.mp hj
  have hN : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hj1' : (1 : ℝ) ≤ j := by exact_mod_cast hj1
  have hjN : (j : ℝ) < N := by exact_mod_cast (by omega : j < N)
  have hpi := Real.pi_pos
  have h1 : 0 < (j : ℝ) * π / N := by positivity
  have h2 : (j : ℝ) * π / N < π := by
    rw [div_lt_iff₀ hN]; nlinarith
  have := Real.sin_pos_of_pos_of_lt_pi h1 h2
  linarith

end QOU.Knot.FiveTwoHorn
