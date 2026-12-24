import QOU.Transcendental.HyperbolicVolume.Cocycle.MeasurableSetGeodSimplex
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The straight volume cocycle: `vol_badSet`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `vol_badSet`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

/-- The points whose lift is a combination of the lifted vertices other than `i` and `j`. -/
def badSet (X : Fin 5 → ℝ × ℂ × ℝ) (i j : Fin 5) : Set H3 :=
  {p | ∃ ν : Fin 5 → ℝ, ν i = 0 ∧ ν j = 0 ∧ liftH p = ∑ k, ν k • X k}

theorem vol_badSet (X : Fin 5 → ℝ × ℂ × ℝ) {i j : Fin 5} (hij : i ≠ j) :
    H3.vol (badSet X i j) = 0 := by
  obtain ⟨x, hx, hk⟩ := exists_lin_kill_three X hij
  refine measure_mono_null ?_ (vol_lin_null hx)
  rintro p ⟨ν, hi, hj, hp⟩
  show lin x (liftH p) = 0
  rw [hp, lin_fsum]
  refine Finset.sum_eq_zero fun k _ => ?_
  by_cases hki : k = i
  · rw [hki, hi, zero_mul]
  by_cases hkj : k = j
  · rw [hkj, hj, zero_mul]
  rw [hk k hki hkj, mul_zero]

end QOU.HyperbolicVolume
