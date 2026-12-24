import QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge.UnconditionalVolTranscendentalExcludesRationalCos
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
import QOU.Core.GrothendieckPeriodConjecture
import QOU.Core.GrothendieckPeriodDischargeAlgebra

/-!
# `GrothendieckPeriodDischarge`, step 4 of 4: `gpc_discharges_proton_pin_q0_transcendental_and_cds1`

Split from `QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gpc_discharges_proton_pin_q0_transcendental_and_cds1
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge

open Polynomial QOU.Core.GrothendieckPeriod

/-- **Master Conditional Discharge (`gpc_discharges_proton_pin_q0_transcendental_and_cds1`):**
Assuming `[GrothendieckPeriodConjecture ℝ (qouFourKnotMotiveWitness Real.pi vol41 catalanG vol52)]`
and a rational proton-pin mass-ratio lock on `q₀_proton : ℝ` against `vol41`:
1. `(π, Vol(4₁), G_Catalan, Vol(5₂))` are algebraically independent over `ℚ`;
2. `Vol(4₁)`, `G_Catalan`, and `Vol(5₂)` are transcendental over `ℚ`;
3. `q₀_proton` is transcendental over `ℚ`;
4. (`cds1` Route-5 exclusion) `(q₀_proton : ℂ)` cannot equal `A(ζ) / B(ζ)` for any root of unity
   `ζ ∈ ℂ` (`ζ^n = 1`, `1 ≤ n`) and any `A, B : Polynomial ℚ`, nor `Real.cos (2π k / N)` for any
   `k ∈ ℤ`, `N ≠ 0`. -/
theorem gpc_discharges_proton_pin_q0_transcendental_and_cds1
    (vol41 catalanG vol52 q₀_proton : ℝ)
    [GrothendieckPeriodConjecture ℝ (qouFourKnotMotiveWitness Real.pi vol41 catalanG vol52)]
    {r_p : ℚ} {P Q : Polynomial ℚ}
    (hq0_ne0 : q₀_proton ≠ 0) (hq0_ne1 : q₀_proton ≠ 1)
    (hP : Polynomial.aeval q₀_proton P ≠ 0) (hQ : Polynomial.aeval q₀_proton Q ≠ 0)
    (hpin : algebraMap ℚ ℝ r_p =
      2 * (vol41 / (1 - q₀_proton⁻¹) ^ 2) *
        (Polynomial.aeval q₀_proton P / Polynomial.aeval q₀_proton Q) - 12) :
    AlgebraicIndependent ℚ ![Real.pi, vol41, catalanG, vol52] ∧
    Transcendental ℚ vol41 ∧
    Transcendental ℚ catalanG ∧
    Transcendental ℚ vol52 ∧
    Transcendental ℚ q₀_proton ∧
    (∀ (n : ℕ) (_ : 1 ≤ n) (ζ : ℂ), ζ ^ n = 1 → ∀ A B : Polynomial ℚ,
      (q₀_proton : ℂ) ≠ Polynomial.aeval ζ A / Polynomial.aeval ζ B) := by
  obtain ⟨hind, _, hvol41, hcat, hvol52⟩ :=
    gpc_four_knot_periods_independent_and_transcendental Real.pi vol41 catalanG vol52
  have hq0_tr : Transcendental ℚ q₀_proton :=
    transcendental_q0_of_transcendental_vol hq0_ne0 hq0_ne1 hP hQ hpin hvol41
  have hq0_C : Transcendental ℚ (q₀_proton : ℂ) := transcendental_complex_of_real hq0_tr
  refine ⟨hind, hvol41, hcat, hvol52, hq0_tr, ?_⟩
  intro n hn ζ hζ A B
  exact transcendental_ne_ratFunc_root_of_unity hq0_C hn hζ A B


end QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge
