/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.NormOrbit

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `solOrbit_numer`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `solOrbit_numer`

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

/-- The numerator parameters in `s` are multiplied by `q`. -/
theorem solOrbit_numer (h : Separated A B q) (ht : ‖t‖ < 1) (h0 : t ≠ 0) (a : Fin (n + 1) → R)
    (ha : ∀ i, ρ (a i) = A i) (j : Fin (n + 1)) (s : Finset (Fin (n + 1))) (k : ℕ) :
    aeval φ (∏ i ∈ s, (1 - Polynomial.C (a i) * Polynomial.X)) (solOrbit A B q t j) k
      = (∏ i ∈ s, (1 - A i)) * solOrbit (fun i => if i ∈ s then q * A i else A i) B q t j k := by
  induction s using Finset.cons_induction generalizing k with
  | empty => simp
  | cons i s hi ih =>
    have hs : Separated (fun i => if i ∈ s then q * A i else A i) B q :=
      h.scale (fun i => if i ∈ s then 1 else 0) (fun _ => 0) rfl
        (fun i => by simp only; split_ifs <;> simp [mul_comm]) (fun i => by simp)
    have h1 := hs.nodeSol_numer i j (norm_orbit h.q1 ht k)
      (mul_ne_zero (pow_ne_zero _ h.q0) h0)
    have e1 : Function.update (fun i => if i ∈ s then q * A i else A i) i
        (q * (fun i => if i ∈ s then q * A i else A i) i)
          = fun m => if m ∈ cons i s hi then q * A m else A m := by
      funext m
      by_cases hm : m = i
      · subst hm; simp [hi]
      · simp [Function.update_of_ne hm, mem_cons, hm]
    rw [e1] at h1
    simp only [if_neg hi] at h1
    rw [prod_cons, map_mul, Module.End.mul_apply, orbit_factor hφ hρ, ih, ih, ha, prod_cons]
    simp only [solOrbit]
    rw [show q ^ (k + 1) * t = q * (q ^ k * t) by ring]
    linear_combination (∏ i ∈ s, (1 - A i)) * h1

end

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
