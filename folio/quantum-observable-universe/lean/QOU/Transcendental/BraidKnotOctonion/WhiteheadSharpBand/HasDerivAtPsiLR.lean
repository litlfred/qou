import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.PsiLRZero

/-!
# `WhiteheadSharpBand`, step 5 of 24: `hasDerivAt_psiLR`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 hasDerivAt_psiLR
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `ψ′(s) = −sin 2σ / (sin(σ−s)·sin(σ+s))` on `|s| < σ ≤ π/2`. -/
theorem hasDerivAt_psiLR {σ s : ℝ} (h1 : 0 < σ - s) (h2 : σ + s < π)
    (h3 : 0 < σ + s) (h4 : σ - s < π) :
    HasDerivAt (psiLR σ)
      (-(Real.sin (2 * σ) / (Real.sin (σ - s) * Real.sin (σ + s)))) s := by
  have hp : 0 < Real.sin (σ - s) := Real.sin_pos_of_pos_of_lt_pi h1 h4
  have hq : 0 < Real.sin (σ + s) := Real.sin_pos_of_pos_of_lt_pi h3 h2
  have da : HasDerivAt (fun x => σ - x) (-1) s := by
    simpa using (hasDerivAt_id' s).const_sub σ
  have db : HasDerivAt (fun x => σ + x) 1 s := by
    simpa using (hasDerivAt_id' s).const_add σ
  have hA := (da.sin).log hp.ne'
  have hB := (db.sin).log hq.ne'
  have h := hA.sub hB
  unfold psiLR
  convert h using 1
  have h2σ : Real.sin (2 * σ)
      = Real.sin (σ + s) * Real.cos (σ - s) + Real.cos (σ + s) * Real.sin (σ - s) := by
    rw [← Real.sin_add]; ring_nf
  rw [h2σ]
  field_simp
  ring

end QOU.Knot.FigureEightVolume
