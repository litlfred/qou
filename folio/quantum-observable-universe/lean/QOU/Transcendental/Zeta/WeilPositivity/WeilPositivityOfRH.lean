import QOU.Transcendental.Zeta.WeilPositivity
import QOU.Transcendental.Realisation.RiemannXiRealisation
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.SpecialFunctions.Gamma.Deligne
import Mathlib.Analysis.MellinTransform
import Mathlib.Analysis.Analytic.Order
import Mathlib.Analysis.Complex.CauchyIntegral
import QOU.Core.RiemannXiAlgebra

/-!
# `WeilPositivity`, step 2 of 3: `weilPositivity_of_RH`

Split from `QOU.Transcendental.Zeta.WeilPositivity` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `WeilPositivity.lean`, which holds step 1.

Archimedean step: T3 weilPositivity_of_RH
-/

namespace QOU.Transcendental.Zeta.Weil
open Complex ComplexConjugate
open scoped ComplexOrder

/-- **RH ⇒ Weil positivity.** Every term is `mult(ρ) |ĝ(ρ)|² ≥ 0`. -/
theorem weilPositivity_of_RH (hRH : RiemannHypothesis) : WeilPositivity := by
  intro g _ W hW
  refine HasSum.nonneg (fun ρ => ?_) hW
  by_cases hρ : riemannXi ρ = 0
  · rw [weilTerm, one_sub_conj_of_re_half (re_half_of_xi_eq_zero hRH hρ), mul_conj]
    have : ((zeroMult ρ : ℂ) * ((normSq (mellin g ρ) : ℝ) : ℂ)) =
        (((zeroMult ρ : ℝ) * normSq (mellin g ρ) : ℝ) : ℂ) := by push_cast; ring
    rw [this]
    exact Complex.zero_le_real.mpr (mul_nonneg (Nat.cast_nonneg _) (normSq_nonneg _))
  · simp [weilTerm, zeroMult_eq_zero hρ]

end QOU.Transcendental.Zeta.Weil
