/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.NodeSolDenom
import MathlibExt.QDifferenceModule.OrbitModule

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `norm_orbit`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `norm_orbit`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

section

variable {R : Type*} [CommRing R] [Module R (Orbit ℂ)] {φ : (Orbit ℂ) →ₗ[R] (Orbit ℂ)} {ρ : R →+* ℂ}
  (hφ : ∀ (f : Orbit ℂ) k, φ f k = f (k + 1))
  (hρ : ∀ (r : R) (f : Orbit ℂ) k, (r • f) k = ρ r * f k)

include hφ hρ

variable {n : ℕ} {A B : Fin (n + 1) → ℂ} {q t : ℂ}

/-- the values of a solution along the orbit of `t` -/
noncomputable def solOrbit (A B : Fin (n + 1) → ℂ) (q t : ℂ) (j : Fin (n + 1)) : (Orbit ℂ) :=
  fun k => nodeSol A B q j (q ^ k * t)

omit [Module R (Orbit ℂ)] hφ hρ in
theorem norm_orbit (h : ‖q‖ < 1) (ht : ‖t‖ < 1) (k : ℕ) : ‖q ^ k * t‖ < 1 := by
  rw [norm_mul, norm_pow]
  exact (mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) h.le)).trans_lt ht

end

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
