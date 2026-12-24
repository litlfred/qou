import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.WhSigmaBounds

/-!
# `WhiteheadSharpBand`, step 9 of 24: `log_whiteheadTerm_succ_sub`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 log_whiteheadTerm_succ_sub
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The log-ratio of consecutive terms**, exactly:
`log S_{k+1} − log S_k = 2·(log sin(σ − t_k) − log sin(σ + t_k))`. -/
theorem log_whiteheadTerm_succ_sub {M k : ℕ} (hk : k < M) :
    Real.log (whiteheadTerm (2 * M + 1) M (k + 1)) - Real.log (whiteheadTerm (2 * M + 1) M k)
      = 2 * (Real.log (Real.sin (whSigma M - whOffset M k))
              - Real.log (Real.sin (whSigma M + whOffset M k))) := by
  set N := 2 * M + 1 with hNdef
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < ((N : ℕ) : ℝ) := by positivity
  have hnum1 := whiteheadNum_pos (N := N) (M := M) (k := k + 1) (by omega)
  have hnum0 := whiteheadNum_pos (N := N) (M := M) (k := k) (by omega)
  have hden := whiteheadDen_pos (N := N) (M := M) (by omega)
  have hsA := sin_grid_pos (N := N) (j := k + 1) (by omega) (by omega)
  have hsB := sin_grid_pos (N := N) (j := k + M + 1) (by omega) (by omega)
  have hrat : whiteheadNum N M (k + 1) * (2 * Real.sin (((k + 1 : ℕ) : ℝ) * (π / N))) ^ 2
      = whiteheadNum N M k * (2 * Real.sin (((k + M + 1 : ℕ) : ℝ) * (π / N))) ^ 2 := by
    unfold whiteheadNum
    exact QOU.Core.WhiteheadBand.prod_Icc_succ_shift (fun j : ℕ => (2 * Real.sin ((j : ℝ) * (π / N))) ^ 2) M k
  have hlog := congrArg Real.log hrat
  rw [Real.log_mul hnum1.ne' (by positivity), Real.log_mul hnum0.ne' (by positivity),
    Real.log_pow, Real.log_pow, Real.log_mul two_ne_zero hsA.ne',
    Real.log_mul two_ne_zero hsB.ne'] at hlog
  -- the angles: (k+1)h = σ + t, (k+M+1)h = π − (σ − t)
  have hA : ((k + 1 : ℕ) : ℝ) * (π / N) = whSigma M + whOffset M k := by
    unfold whSigma whOffset; rw [hNdef]; push_cast; ring
  have hB : Real.sin (((k + M + 1 : ℕ) : ℝ) * (π / N))
      = Real.sin (whSigma M - whOffset M k) := by
    have : ((k + M + 1 : ℕ) : ℝ) * (π / N) = π - (whSigma M - whOffset M k) := by
      unfold whSigma whOffset
      have hNr : ((N : ℕ) : ℝ) = 2 * (M : ℝ) + 1 := by rw [hNdef]; push_cast; ring
      rw [hNr]
      have hne : 2 * (M : ℝ) + 1 ≠ 0 := by positivity
      push_cast
      field_simp
      ring
    rw [this, Real.sin_pi_sub]
  rw [hA] at hlog
  rw [hB] at hlog
  unfold whiteheadTerm
  rw [Real.log_div hnum1.ne' hden.ne', Real.log_div hnum0.ne' hden.ne']
  push_cast at hlog
  linarith [hlog]

end QOU.Knot.FigureEightVolume
