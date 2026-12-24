import QOU.Transcendental.MassTheory.PhotonIRZeroModeReal.SelfEnergyDenominatorCountIsReal

/-
  `ℝ` forms of `QOU.MassTheory.PhotonIRZeroMode`, with `π = Real.pi`.  The
  generic statements in a symbol `p` for `π` are in the main module.  Same
  namespace, original names kept.

The earlier steps of this file are a chain of modules under `PhotonIRZeroModeReal/`, one
archimedean step each (issue #12834).

Archimedean step: T1 photon_selfEnergy_betti_product
-/

namespace QOU.Archimedean.PhotonIRZeroMode

/-- **n=1 ↔ n=2 unification on the genus-4 Hodge data.** Both IR corrections are
    built from the single Betti number `b₁(M_g) = 2g`: the n=1 zero-mode carries
    it in the numerator (`photonZeroModeShift = b₁/Area`), the n=2 self-energy in
    the denominator (`selfEnergyDenominator = π·b₁`). Their product is `π`-free,
    `b₁²/(4(g-1))` — the archimedean `π` cancels, leaving a topological ratio. -/
theorem photon_selfEnergy_betti_product (g : ℕ) (hg : (g : ℝ) ≠ 1) :
    photonZeroModeShift g * selfEnergyDenominator g
      = (betti1 g : ℝ) ^ 2 / (4 * ((g : ℝ) - 1)) := by
  unfold photonZeroModeShift selfEnergyDenominator area betti1
  have hπne : Real.pi ≠ 0 := Real.pi_ne_zero
  have hg1 : (g : ℝ) - 1 ≠ 0 := sub_ne_zero.mpr hg
  push_cast
  field_simp

end QOU.Archimedean.PhotonIRZeroMode
