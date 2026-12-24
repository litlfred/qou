import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.LogTwoMulSqrtTwoDivTwo

/-!
# `WhiteheadSharpBand`, step 21 of 24: `whTheta_offsets`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 whTheta_offsets
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- The peak angle `θ = k₀π/N` and its partner `θ' = (k₀+M)π/N`. -/
noncomputable def whTheta (M : ℕ) : ℝ := ((whPeak M : ℕ) : ℝ) * π / ((2 * M + 1 : ℕ) : ℝ)
noncomputable def whTheta' (M : ℕ) : ℝ :=
  ((whPeak M + M : ℕ) : ℝ) * π / ((2 * M + 1 : ℕ) : ℝ)

/-- **The centre** `c_N`: the explicit `O(1/N)` part of `log S_{k₀}` beyond
`2NG/π − ½ log 2 − ½ log N`. -/
noncomputable def whCentre (M : ℕ) : ℝ :=
  Real.log (2 * ((2 * M + 1 : ℕ) : ℝ) * Real.sin (whTheta' M))
    - Real.log (2 * ((2 * M + 1 : ℕ) : ℝ) * Real.sin (whTheta M))
    + (π / (6 * ((2 * M + 1 : ℕ) : ℝ)))
        * (Real.cos (whTheta' M) / Real.sin (whTheta' M)
           - Real.cos (whTheta M) / Real.sin (whTheta M))
    - (((2 * M + 1 : ℕ) : ℝ) / π)
        * ((whTheta M - π / 4) ^ 2 + (whTheta' M - 3 * π / 4) ^ 2)

/-- **The peak error** `e_N`, `O(1/N²)`. -/
noncomputable def whPeakErr (M : ℕ) : ℝ :=
  kashaevTermErr (2 * M + 1) (whPeak M + M) + kashaevTermErr (2 * M + 1) (whPeak M)
    + (2 * ((2 * M + 1 : ℕ) : ℝ) / π)
        * (4 * |whTheta M - π / 4| ^ 3 / 6 + 4 * |whTheta' M - 3 * π / 4| ^ 3 / 6)

/-- The peak offsets: `θ − π/4 ∈ [−3h/4, 0]`, `θ' − 3π/4 ∈ [−5h/4, 0]`, and
`(θ' − 3π/4) − (θ − π/4) = −h/2`. -/
theorem whTheta_offsets (M : ℕ) :
    -(3 / 4) * (π / ((2 * M + 1 : ℕ) : ℝ)) ≤ whTheta M - π / 4
      ∧ whTheta M - π / 4 ≤ 0
      ∧ -(5 / 4) * (π / ((2 * M + 1 : ℕ) : ℝ)) ≤ whTheta' M - 3 * π / 4
      ∧ whTheta' M - 3 * π / 4 ≤ 0
      ∧ (whTheta' M - 3 * π / 4) - (whTheta M - π / 4) = -(π / ((2 * M + 1 : ℕ) : ℝ)) / 2 := by
  have hpi := Real.pi_pos
  have hN : (0:ℝ) < ((2 * M + 1 : ℕ) : ℝ) := by positivity
  obtain ⟨hp0, hp1⟩ := peak_parity M
  have hNr : ((2 * M + 1 : ℕ) : ℝ) = 2 * (M : ℝ) + 1 := by push_cast; ring
  have e1 : whTheta M - π / 4
      = ((2 * (whPeak M : ℝ) + 1 - M) / 2 - 3 / 4) * (π / ((2 * M + 1 : ℕ) : ℝ)) := by
    unfold whTheta; rw [hNr]; field_simp; ring
  have e2 : whTheta' M - 3 * π / 4
      = ((2 * (whPeak M : ℝ) + 1 - M) / 2 - 5 / 4) * (π / ((2 * M + 1 : ℕ) : ℝ)) := by
    unfold whTheta'; rw [hNr]; push_cast; field_simp; ring
  have hh : 0 < π / ((2 * M + 1 : ℕ) : ℝ) := by positivity
  rw [e1, e2]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · nlinarith
  · nlinarith
  · nlinarith
  · nlinarith
  · ring

end QOU.Knot.FigureEightVolume
