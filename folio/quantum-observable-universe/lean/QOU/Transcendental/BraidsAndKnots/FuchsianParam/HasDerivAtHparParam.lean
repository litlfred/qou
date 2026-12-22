import QOU.Transcendental.BraidsAndKnots.FuchsianParam.AnalyticAtHpar

/-!
# `FuchsianParam`, step 14 of 18: `hasDerivAt_hpar_param`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 hasDerivAt_hpar_param
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Param
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

/-- **Holomorphy in the parameter**, with the termwise `s`-derivative. -/
theorem hasDerivAt_hpar_param (hU : IsOpen U) (hMd : ∀ j, 0 < j → DifferentiableOn ℂ (M j) U)
    (hC : 0 ≤ C) (hρ : 0 ≤ ρ) (hr : 0 < r) (hθ : r * ρ < 1)
    (hMb : ∀ j, 0 < j → ∀ s ∈ U, ‖M j s‖ ≤ C * ρ ^ j) {ε : ℂ} (hε : ‖ε‖ < r) :
    DifferentiableOn ℂ (fun s => hpar E hE M s ε) U ∧
      ∀ s ∈ U, HasDerivAt (fun w => hpar E hE M w ε)
        (cseries (fun k => deriv (coeff E hE M k) s) ε) s := by
  obtain ⟨D, hD0, hD⟩ := exists_uniform_bound E hE M hC hρ hr hθ hMb
  set q := ‖ε‖ / r with hq
  have hq0 : 0 ≤ q := by positivity
  have hq1 : q < 1 := (div_lt_one hr).2 hε
  have hu : Summable fun k : ℕ => D * q ^ k := (summable_geometric_of_lt_one hq0 hq1).mul_left D
  have hF : ∀ k, DifferentiableOn ℂ (fun w => ε ^ k • coeff E hE M k w) U :=
    fun k => (differentiableOn_coeff E hE M hMd k).const_smul (ε ^ k)
  have hle : ∀ k, ∀ w ∈ U, ‖ε ^ k • coeff E hE M k w‖ ≤ D * q ^ k := by
    intro k w hw
    have hrk : 0 < r ^ k := pow_pos hr k
    calc ‖ε ^ k • coeff E hE M k w‖ = (‖coeff E hE M k w‖ * r ^ k) * q ^ k := by
          rw [norm_smul, norm_pow, hq, div_pow]; field_simp
      _ ≤ D * q ^ k := by gcongr; exact hD w hw k
  have hdiff : DifferentiableOn ℂ (fun s => hpar E hE M s ε) U :=
    Complex.differentiableOn_tsum_of_summable_norm hu hF hU hle
  refine ⟨hdiff, fun s hs => ?_⟩
  have hsum := Complex.hasSum_deriv_of_summable_norm hu hF hU hle hs
  have e : ∀ k, deriv (fun w => ε ^ k • coeff E hE M k w) s = ε ^ k • deriv (coeff E hE M k) s :=
    fun k => (((differentiableOn_coeff E hE M hMd k).differentiableAt
      (hU.mem_nhds hs)).hasDerivAt.const_smul (ε ^ k)).deriv
  simp only [e] at hsum
  have h2 : cseries (fun k => deriv (coeff E hE M k) s) ε = deriv (fun w => hpar E hE M w ε) s :=
    hsum.tsum_eq
  rw [h2]
  exact (hdiff.differentiableAt (hU.mem_nhds hs)).hasDerivAt

end Param
end QOU.KZ.FuchsianParam
