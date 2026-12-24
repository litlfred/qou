import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.TwoPiLogWhiteheadTermLeFunctional

/-!
# `WhiteheadTailDecay`, step 13 of 17: `functional_le_two_pi_log_centre`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T3 functional_le_two_pi_log_centre
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

/-- Lower bound at the grid point `(⌊N/2⌋, ⌊N/4⌋)`: `(2π/N) log S ≥ g(u₀,v₀) − 10·masterErr`. -/
theorem functional_le_two_pi_log_centre {N : ℕ} (hN : 4 ≤ N) :
    whiteheadFunctional2 (2 * (((N / 2 : ℕ) : ℝ) * (π / N))) (2 * (((N / 4 : ℕ) : ℝ) * (π / N)))
        - 10 * masterErr N
      ≤ (2 * π / N) * Real.log (whiteheadTerm N (N / 2) (N / 4)) := by
  have hdev := abs_log_whiteheadTerm_deviation (N := N) (M := N / 2) (k := N / 4)
    hN (by omega) (by omega) (by omega)
  rw [abs_le] at hdev
  have hpsi : 2 * (2 * ((-clausen (2 * ((((N / 4 : ℕ) : ℝ) + ((N / 2 : ℕ) : ℝ)) * (π / N))) / 2)
          - (-clausen (2 * (((N / 4 : ℕ) : ℝ) * (π / N))) / 2))
       - (-clausen (2 * (((N / 2 : ℕ) : ℝ) * (π / N))) / 2))
      = whiteheadFunctional2 (2 * (((N / 2 : ℕ) : ℝ) * (π / N)))
          (2 * (((N / 4 : ℕ) : ℝ) * (π / N))) := by
    unfold whiteheadFunctional2
    rw [show 2 * (((N / 2 : ℕ) : ℝ) * (π / N)) + 2 * (((N / 4 : ℕ) : ℝ) * (π / N))
        = 2 * ((((N / 4 : ℕ) : ℝ) + ((N / 2 : ℕ) : ℝ)) * (π / N)) by ring]
    ring
  rw [← hpsi]
  have : (2 * π / N) * Real.log (whiteheadTerm N (N / 2) (N / 4))
      = 2 * ((π / N) * Real.log (whiteheadTerm N (N / 2) (N / 4))) := by ring
  rw [this]
  linarith [hdev.1]

end QOU.Knot.WhiteheadInner
