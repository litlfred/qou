import QOU.MassTheory.GammaGammaStageLadderAlg
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Chebyshev.Basic
/-!
# `GammaGammaStageLadder`, step 1 of 9: `trace_pow_eq_two_cos`

Split from `QOU.Transcendental.MassTheory.GammaGammaStageLadder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaGammaStageLadder.lean`.

Archimedean step: T1 trace_pow_eq_two_cos
-/

namespace QOU.Mass.GammaGammaStageLadder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaVertexOrder
open QOU.Mass.GammaGammaFrobeniusSelection
open QOU.Mass.GammaGammaNucleonThreshold

/-! ### 1. Cosine form -/

theorem trace_pow_eq_two_cos (M : Matrix (Fin 2) (Fin 2) ℝ) (θ : ℝ)
    (hM : M * M = (2 * Real.cos θ) • M - 1) (htr : M.trace = 2 * Real.cos θ) (k : ℕ) :
    (M ^ k).trace = 2 * Real.cos (k * θ) := by
  rw [trace_pow_eq_chebyshev M _ hM htr k, Polynomial.Chebyshev.C_two_mul_real_cos]
  norm_cast

end QOU.Mass.GammaGammaStageLadder
