/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QDifferenceModule.HypergeometricDuality

set_option autoImplicit false

/-!
# The module of values along an orbit of the shift

For an evaluation `ψ : K → S` and an automorphism `σ` of `K`, the ring `K` acts on the sequences
`f 0, f 1, …` of `S` by `(k f) m = ψ (σ^m k) f m`; the shift of sequences is semilinear.

* `orbit_factor`: the action of `1 - x Φ` on a sequence;
* `orbitHom`: the ring homomorphism that gives the action;
* `MovesSolutions`: a matrix that sends the solutions of the `q`-hypergeometric equation in any
  module to solutions of the dual equation.
-/

namespace MathlibExt.QDifference

open Finset Polynomial

section Values

variable {S : Type*} [CommRing S]

/-- the values `f(z), f(z + τ), f(z + 2τ), …` of a function -/
def Orbit (S : Type*) : Type _ := ℕ → S

instance : AddCommGroup (Orbit S) := inferInstanceAs (AddCommGroup (ℕ → S))

section

variable {R : Type*} [CommRing R] [Module R (Orbit S)] {φ : Orbit S →ₗ[R] Orbit S} {ρ : R →+* S}
  (hφ : ∀ (f : Orbit S) k, φ f k = f (k + 1))
  (hρ : ∀ (r : R) (f : Orbit S) k, (r • f) k = ρ r * f k)
include hφ hρ

theorem orbit_factor (x : R) (f : Orbit S) (k : ℕ) :
    aeval φ (1 - Polynomial.C x * Polynomial.X) f k = f k - ρ x * f (k + 1) := by
  have : aeval φ (1 - Polynomial.C x * Polynomial.X) f = f - x • φ f := by
    simp [Module.algebraMap_end_apply]
  rw [this]
  change f k - (x • φ f) k = _
  rw [hρ, hφ]

end

end Values

section Action

variable {R K S : Type*} [CommRing R] [CommRing K] [CommRing S] [Algebra R K]
  (σ : K ≃ₐ[R] K) (ρ : R →+* S) (ψ : K →+* S) (hψ : ∀ r, ψ (algebraMap R K r) = ρ r)

/-- `K` acts on the values along an orbit. -/
noncomputable def orbitHom : K →+* (ℕ → S) :=
  Pi.ringHom fun m => ψ.comp ((σ : K →+* K) ^ m)

theorem orbitHom_succ (k : K) (m : ℕ) : orbitHom σ ψ k (m + 1) = orbitHom σ ψ (σ k) m := by
  change ψ (((σ : K →+* K) ^ (m + 1)) k) = ψ (((σ : K →+* K) ^ m) (σ k))
  rw [pow_succ]; rfl

include hψ in
theorem orbitHom_algebraMap (r : R) (m : ℕ) : orbitHom σ ψ (algebraMap R K r) m = ρ r := by
  induction m with
  | zero => exact hψ r
  | succ m ih => rw [orbitHom_succ, σ.commutes, ih]

include hψ in
theorem orbitHom_t {q : Rˣ} {t : K} (hσ : σ t = q • t) (m : ℕ) :
    orbitHom σ ψ t m = ρ q ^ m * ψ t := by
  induction m with
  | zero => rw [pow_zero, one_mul]; rfl
  | succ m ih =>
    rw [orbitHom_succ, hσ, Units.smul_def, Algebra.smul_def, map_mul, Pi.mul_apply,
      orbitHom_algebraMap σ ρ ψ hψ, ih, pow_succ]
    ring

end Action

variable {R K : Type} [CommRing R] [CommRing K] [Algebra R K] {n : ℕ}

/-- the property of the matrix `Q` with respect to solutions in a module -/
def MovesSolutions (σ : K ≃ₐ[R] K) (q : Rˣ) (t : K) (a : Fin (n + 1) → R) (b : Fin n → R)
    (Q : Fin (n + 1) → Fin (n + 1) → K) : Prop :=
  ∀ (N : Type) [AddCommGroup N] [Module R N] [Module K N] [IsScalarTower R K N]
    (φ : N →ₗ[R] N) (_ : ∀ (k : K) x, φ (k • x) = σ k • φ x) (y : N),
    aeval φ (denPoly q⁻¹ b) y = t • aeval φ (numPoly a) y → ∀ i : Fin (n + 1),
    ∑ j : Fin (n + 1), Q i j • (φ ^ (j : ℕ))
      (aeval φ (∏ i, (1 - Polynomial.C (b i) * Polynomial.X))
        (aeval φ (∏ i, (1 - Polynomial.C (q * b i) * Polynomial.X)) y))
    = ∑ j : Fin (n + 1), pairing q⁻¹ t (numPoly a).coeff (denPoly q⁻¹ b).coeff i j
      • (φ ^ (j : ℕ)) (aeval φ (numPoly a) y)

end MathlibExt.QDifference
