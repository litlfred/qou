import QOU.Transcendental.MassTheory.BlochSuslinComplex.Figure8CalibrationComplex
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.TetAnglesExpSum

/-!
# `BlochSuslinComplex`, step 3 of 3: `figure8_from_rigidity`

Split from `QOU.Transcendental.MassTheory.BlochSuslinComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 figure8_from_rigidity
-/


namespace QOU.Archimedean

open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Complex


/-- **The full chain, conditional on the two classical inputs.**  Any
    continuous `τ_arch` with the Bloch–Wigner symmetries and the five-term
    relation gives the figure-8 value up to one real scalar. -/
theorem figure8_from_rigidity (τ_arch : ℂ → ℝ)
    [BlochSuslinRigidity BlochWigner_lob]
    (h_cont : ContinuousOn τ_arch {0, 1}ᶜ) (h_sym : BlochSymmetric τ_arch)
    (h_five : SuslinFiveTerm τ_arch) :
    ∃ c : ℝ, 2 * τ_arch (Complex.exp (((Real.pi / 3 : ℝ) : ℂ) * Complex.I))
      = c * (2 * Cl_2 (Real.pi / 3)) := by
  obtain ⟨c, hc⟩ :=
    archimedean_functor_uniqueness_complex BlochWigner_lob τ_arch h_cont h_sym h_five
  exact ⟨c, figure8_calibration_complex τ_arch c hc⟩


end QOU.Archimedean
