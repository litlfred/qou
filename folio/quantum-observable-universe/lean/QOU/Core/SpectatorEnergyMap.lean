/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Trace
import QOU.Core.RingInverse

set_option autoImplicit false

/-!
# The ε → energy map from spectator invariance: the algebra

Algebraic half of `QOU.Transcendental.Nuclear.SpectatorEnergyMap` (per-theorem transcendental
strangler). Over an ordered commutative ring `K`, with `x⁻¹` read as `Ring.inverse x` and
`x ≠ 0` as `IsUnit x`; over `ℝ`, `Ring.inverse = (·)⁻¹` (`Ring.inverse_eq_inv'`).

* `SpectatorInvariant`: `Φ(λx) − Φ(λy) = Φ(x) − Φ(y)` for positive `λ, x, y`.
* `linear_not_spectatorInvariant`: `x ↦ c·x` fails it unless `c = 0`.
* `spectator_of_additive`: an energy map additive over products is spectator invariant.
* `trace_kron`: the weighted trace is multiplicative on a tensor pair.
* `epsP`, `epsN`, `epsN_eq`: the two `K`-weight components of the n–p cell, `ε_n = ε_p / q²`.
* `tower_factor_pos`: the tower factor `1/(1 − ℏ_q²)` is positive for `q > 1`.

The logarithm, and the theorem that spectator invariance plus continuity forces it, are in the
transcendental half. No measured value enters.
-/

noncomputable section

namespace QOU.QBeta.SpectatorEnergyMap

open QOU.Core.RingInverse

section Ordered

set_option linter.unusedSectionVars false

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Spectator invariance** of a map `Φ` from (positive) trace values to energies. -/
def SpectatorInvariant (Φ : K → K) : Prop :=
  ∀ l x y : K, 0 < l → 0 < x → 0 < y → Φ (l * x) - Φ (l * y) = Φ x - Φ y

/-- The corpus's linear map `x ↦ c·x` is not spectator invariant unless `c = 0`. -/
theorem linear_not_spectatorInvariant (c : K) (hc : c ≠ 0) :
    ¬ SpectatorInvariant (fun x => c * x) := by
  intro hS
  have h := hS 2 1 2 (by norm_num) one_pos (by norm_num)
  simp only at h
  apply hc
  linear_combination (-1 : K) * h

/-- A common factor leaves every spectator-invariant cell unchanged. -/
theorem shared_factor_cancels (Φ : K → K) (hS : SpectatorInvariant Φ) (f x y : K)
    (hf : 0 < f) (hx : 0 < x) (hy : 0 < y) :
    Φ (f * x) - Φ (f * y) = Φ x - Φ y :=
  hS f x y hf hx hy

/-- **Additive energy ⇒ spectator invariance.** If `Φ(ab) = Φ(a) + Φ(b)` for positive trace values
(energy of non-interacting parts adds; trace multiplies), then `Φ` satisfies S. -/
theorem spectator_of_additive (Φ : K → K)
    (hA : ∀ a b : K, 0 < a → 0 < b → Φ (a * b) = Φ a + Φ b) : SpectatorInvariant Φ := by
  intro l x y hl hx hy
  rw [hA l x hl hx, hA l y hl hy]
  ring

/-- The tower factor `1/(1 − ℏ_q²)`, `ℏ_q = 1 − q⁻¹`, is positive for `q > 1`. -/
theorem tower_factor_pos (q : K) (hq : 1 < q) (hu : IsUnit q) (h21 : IsUnit (2 * q - 1)) :
    0 < Ring.inverse (1 - (1 - Ring.inverse q) ^ 2) := by
  have e := Ring.mul_inverse_cancel q hu
  have hT : 1 - (1 - Ring.inverse q) ^ 2 = (2 * q - 1) * Ring.inverse q ^ 2 := by
    linear_combination (-2 * Ring.inverse q) * e
  have hi : 0 < Ring.inverse q := inverse_pos_of_pos (by linarith) hu
  have hpos : 0 < (2 * q - 1) * Ring.inverse q ^ 2 :=
    mul_pos (by linarith) (pow_pos hi 2)
  rw [hT]
  exact inverse_pos_of_pos hpos (h21.mul (hu.ringInverse.pow 2))

end Ordered

section Ring

variable {R : Type*} [CommRing R]

/-- Under the linear map a common factor rescales the cell by that factor. -/
theorem linear_shared_factor (c f x y : R) :
    c * (f * x) - c * (f * y) = f * (c * x - c * y) := by
  ring

/-- Proton component: `K`-weight `q`, common trace `t`, global normalisation `D`. -/
def epsP (q t D : R) : R := q * t * Ring.inverse D

/-- Neutron component: `K`-weight `q⁻¹`, the same trace `t` (`trace_word_eq`), the same `D`. -/
def epsN (q t D : R) : R := Ring.inverse q * t * Ring.inverse D

theorem epsN_eq (q t D : R) (hq : IsUnit q) :
    epsN q t D = epsP q t D * Ring.inverse (q ^ 2) := by
  unfold epsN epsP
  have e1 := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ (hq.pow 2)
  · linear_combination (t*Ring.inverse D*(q^2*Ring.inverse q*Ring.inverse (q ^ 2)
      + q*Ring.inverse (q ^ 2) - Ring.inverse q)) * e1 + (-q*t*Ring.inverse q^2*Ring.inverse D) * e2

/-- **Multiplicativity of the weighted trace on a disjoint (tensor) pair.**
`Tr((K₁ ⊗ K₂)(x ⊗ y)) = Tr(K₁ x)·Tr(K₂ y)`. -/
theorem trace_kron {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (K₁ x : Matrix m m R) (K₂ y : Matrix n n R) :
    Matrix.trace (Matrix.kroneckerMap (· * ·) K₁ K₂ * Matrix.kroneckerMap (· * ·) x y)
      = Matrix.trace (K₁ * x) * Matrix.trace (K₂ * y) := by
  rw [← Matrix.mul_kronecker_mul, Matrix.trace_kronecker]

end Ring

end QOU.QBeta.SpectatorEnergyMap

end
