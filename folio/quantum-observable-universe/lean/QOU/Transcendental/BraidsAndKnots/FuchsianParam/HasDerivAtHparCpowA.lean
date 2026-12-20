import QOU.Transcendental.BraidsAndKnots.FuchsianParam.BoundedOnMx

/-!
# `FuchsianParam`, step 11 of 18: `hasDerivAt_hpar_cpowA`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 hasDerivAt_hpar_cpowA
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Epsilon
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

/-- **The `ε`-equation**: `H(s, ε) ε^E` solves `ε ∂_ε F = M(s, ε) F` off the cut, `‖ε‖ < r`. -/
theorem hasDerivAt_hpar_cpowA (hC : 0 ≤ C) (hρ : 0 ≤ ρ) (hr : 0 < r) (hθ : r * ρ < 1)
    (hMb : ∀ j, 0 < j → ∀ s ∈ U, ‖M j s‖ ≤ C * ρ ^ j) {s : ℂ} (hs : s ∈ U) {ε : ℂ}
    (hε0 : ε ∈ Complex.slitPlane) (hε : ‖ε‖ < r) :
    HasDerivAt (fun e => hpar E hE M s e * cpowA E e)
      (ε⁻¹ • (cseries (Mx E M s) ε * (hpar E hE M s ε * cpowA E ε))) ε := by
  obtain ⟨D, -, hD⟩ := exists_uniform_bound E hE M hC hρ hr hθ hMb
  have h := hasDerivAt_csolution (boundedOn_Mx E M hC hρ hθ hMb hs)
    (boundedOn_coeff E hE M hD hs) (isFormalGauge_coeff E hE M s) hε0 hε
  rw [Mx_zero] at h
  exact h

end Epsilon
end QOU.KZ.FuchsianParam
