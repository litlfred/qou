/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.SolOrbitNumer

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `solOrbit_denom`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `solOrbit_denom`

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

/-- The denominator parameters in `s` are divided by `q`. -/
theorem solOrbit_denom {β : Fin n → ℂ} (h : Separated A (Fin.cons q β) q) (ht : ‖t‖ < 1)
    (h0 : t ≠ 0) (b : Fin n → R) (hb : ∀ i, ρ (b i) = β i) (j : Fin (n + 1)) (s : Finset (Fin n))
    (k : ℕ) :
    aeval φ (∏ i ∈ s, (1 - Polynomial.C (b i) * Polynomial.X))
        (solOrbit A (Fin.cons q fun i => q * β i) q t j) k
      = (∏ i ∈ s, (1 - β i)) *
        solOrbit A (Fin.cons q fun i => if i ∈ s then β i else q * β i) q t j k := by
  have hS : ∀ s : Finset (Fin n), Separated A
      (Fin.cons q fun i => if i ∈ s then β i else q * β i) q := fun s =>
    h.scale (fun _ => 0) (Fin.cons 0 fun i => if i ∈ s then 0 else 1) rfl (fun i => by simp)
      (fun i => by
        refine Fin.cases ?_ (fun i => ?_) i
        · simp
        · simp only [Fin.cons_succ]; split_ifs <;> simp [mul_comm])
  induction s using Finset.cons_induction generalizing k with
  | empty => simp
  | cons i s hi ih =>
    have e1 : Function.update (Fin.cons q fun i => if i ∈ s then β i else q * β i :
        Fin (n + 1) → ℂ) i.succ (β i)
          = Fin.cons q fun m => if m ∈ cons i s hi then β m else q * β m := by
      funext m
      refine Fin.cases ?_ (fun m => ?_) m
      · rw [Function.update_of_ne (Fin.succ_ne_zero i).symm, Fin.cons_zero, Fin.cons_zero]
      · by_cases hm : m = i
        · subst hm; simp
        · rw [Function.update_of_ne (fun h => hm (Fin.succ_injective _ h)), Fin.cons_succ,
            Fin.cons_succ]
          simp [mem_cons, hm]
    have h1 := (hS s).nodeSol_denom (i := i.succ) (β := β i) j (by rw [e1]; exact hS _)
      (Fin.succ_ne_zero i) (by rw [Fin.cons_succ, if_neg hi]) (norm_orbit h.q1 ht k)
      (mul_ne_zero (pow_ne_zero _ h.q0) h0)
    rw [e1] at h1
    rw [prod_cons, map_mul, Module.End.mul_apply, orbit_factor hφ hρ, ih, ih, hb, prod_cons]
    simp only [solOrbit]
    rw [show q ^ (k + 1) * t = q * (q ^ k * t) by ring]
    linear_combination (∏ i ∈ s, (1 - β i)) * h1

end

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
