/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.MovesSolutionsSmall
import MathlibExt.QDifferenceModule.CompanionRows

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `nodeSol_step`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `nodeSol_step`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval aeval_eq_sum_range')

open MathlibExt.QPochhammerTheta

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open MathlibExt.QDifference

variable {R K : Type} [CommRing R] [CommRing K] [Algebra R K] {n : ℕ}

/-- The values of the solutions move by a companion matrix. -/
theorem nodeSol_step {A B : Fin (n + 1) → ℂ} {q t : ℂ} (h : Separated A B q)
    (hA : ∀ i, A i ≠ 0) (h0 : t ≠ 0) (ht : ∀ k : ℕ, t * q ^ k ≠ 1) {c : ℕ → ℂ}
    (hc : ∀ s, c s = diffCoef A B q s t) (hu : c (n + 1) ≠ 0) (j l : Fin (n + 1)) :
    ∑ k, companionRow c l k * nodeSol A B q j (q ^ (k : ℕ) * t)
      = nodeSol A B q j (q ^ (l : ℕ) * (q * t)) := by
  rw [companionRow_mul (y := fun k => nodeSol A B q j (q ^ k * t)) (isUnit_iff_ne_zero.2 hu)
    (by simp only [hc]; exact nodeSol_rel h hA h0 ht j) l]
  congr 1; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
