import QOU.Transcendental.MassTheory.PhotonIRZeroModeReal.SelfEnergyDenominatorAtG4

/-!
# `PhotonIRZeroModeReal`, step 6 of 7: `selfEnergyDenominator_count_is_real`

Split from `QOU.Transcendental.MassTheory.PhotonIRZeroModeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhotonIRZeroModeReal.lean`.

Archimedean step: T1 selfEnergyDenominator_count_is_real
-/

namespace QOU.Archimedean.PhotonIRZeroMode

/-- **The self-energy count is the REAL harmonic-1-form count, not the
    holomorphic one.** The photon is a real `U(1)` gauge field; its connection
    is a real 1-form, so the self-energy propagator lives on the kernel of the
    *real* Hodge Laplacian `Δ₁` on `Ω¹(M,ℝ)` — whose ζ-regularized index is
    `−ζ_{Δ₁}(0) = b₁ = 2g` (the merged area-free count, PR #3834/#3896), NOT the
    ∂̄-Laplacian's holomorphic `g`. Hence at `g = 4` the denominator is
    `π·b₁ = π·(2·g) = 8π = 2·(4π)`, with the `2` FORCED to be the real-vs-complex
    doubling. (This settles the *count*; the reciprocal normalization *form*
    — `π·b₁` vs the heat-kernel `(4π)·2` — is a separate, still-open question,
    tracked in the α_EM ledger and `alpha_em_multiplicity2_realcomplex_probe.py`.) -/
theorem selfEnergyDenominator_count_is_real (g : ℕ) :
    selfEnergyDenominator g = Real.pi * (2 * (holomorphicOneFormCount g : ℝ)) := by
  unfold selfEnergyDenominator betti1 holomorphicOneFormCount
  push_cast
  ring

end QOU.Archimedean.PhotonIRZeroMode
