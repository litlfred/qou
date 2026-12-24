/-
  The electron word `e = σ₀σ₁σ₀` acts on the 2-dimensional irreducible block `(2,1)` of `H₃(q)` as
  an involution with trace `0` (eigenvalues `+1` and `−1`). It is the only particle word of the
  S-polynomial table (`computations/probes/spoly_particle_table/`, 2026-12-04) with `χ_(2,1) = 0`.

  Model: `σ₀ = diag(q, −q⁻¹)` and `σ₁` the unique solution of the Hecke relation and the braid
  relation with `(2,1)`-entry `1`, over any commutative ring with `q`, `q² + 1` units (over a
  field: `q ≠ 0`, `q² + 1 ≠ 0`; `x⁻¹` and `a / b` are read as `Ring.inverse x`, `a * Ring.inverse b`). The structural
  reason is that `Δ² = e²` is central and acts on `V_λ` by `q^{2c(λ)}`, `c(λ)` the content sum, and
  `c(2,1) = 0`; here it is checked directly.

  Consequence (Reading, not used in any proof): under convention D (`y_(1³) = 0`) the Markov trace
  of `e` is single-channel, `tr_D(e) = y_(3)·q³`.

  -- Ref: [kassel2008] https://doi.org/10.1007/978-0-387-68548-9
-/
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.GroupWithZero.Commute
import Mathlib.Tactic.Ring

namespace QOU.ElectronTwoOneInvolution

open Matrix

variable {K : Type*} [CommRing K]

/-- `σ₀` on the `(2,1)` block. -/
noncomputable def s0 (q : K) : Matrix (Fin 2) (Fin 2) K := !![q, 0; 0, -Ring.inverse q]

/-- `σ₁` on the `(2,1)` block. -/
noncomputable def s1 (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![-1 * Ring.inverse (q * (q ^ 2 + 1)), (q ^ 4 + q ^ 2 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2);
    1, q ^ 3 * Ring.inverse (q ^ 2 + 1)]

/-- The electron word `σ₀σ₁σ₀` on the `(2,1)` block. -/
noncomputable def electron (q : K) : Matrix (Fin 2) (Fin 2) K := s0 q * s1 q * s0 q

variable {q : K} (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
include hq hq2

omit hq2 in
theorem s0_hecke : s0 q * s0 q = (q - Ring.inverse q) • s0 q + 1 := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s0, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
    | ring1
    | linear_combination (norm := ring1) (1) * h1
    | linear_combination (norm := ring1) (1) * h1

theorem s1_hecke : s1 q * s1 q = (q - Ring.inverse q) • s1 q + 1 := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have h2 : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hq2
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s1, Matrix.mul_apply, Fin.sum_univ_two] <;>
    simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow] <;>
    first
    | ring1
    | linear_combination (norm := ring1) (-(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)*q - (Ring.inverse (q ^ 2 + 1))^2 + (Ring.inverse (q ^ 2 + 1))) * h1 + ((Ring.inverse (q ^ 2 + 1))*(Ring.inverse q)^2 + (Ring.inverse (q ^ 2 + 1))*q^2 + 1) * h2
    | linear_combination (norm := ring1) (-(Ring.inverse (q ^ 2 + 1))^3*q^3 + (Ring.inverse (q ^ 2 + 1))^2*q^3 + (Ring.inverse (q ^ 2 + 1))^2*q) * h1 + (-(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q) + (Ring.inverse (q ^ 2 + 1))^2*q^5) * h2
    | linear_combination (norm := ring1) ((Ring.inverse (q ^ 2 + 1))*q) * h1 + (-(Ring.inverse q) + q) * h2
    | linear_combination (norm := ring1) ((Ring.inverse (q ^ 2 + 1))*q^2) * h1 + ((Ring.inverse (q ^ 2 + 1))*q^4 + (Ring.inverse (q ^ 2 + 1)) + 1) * h2

theorem braid : s0 q * s1 q * s0 q = s1 q * s0 q * s1 q := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have h2 : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hq2
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s0, s1, Matrix.mul_apply, Fin.sum_univ_two] <;>
    simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow] <;>
    first
    | ring1
    | linear_combination (norm := ring1) (-(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q) + (Ring.inverse (q ^ 2 + 1))^2*q^3 + (Ring.inverse (q ^ 2 + 1))^2*q - (Ring.inverse (q ^ 2 + 1))*q) * h1 + ((Ring.inverse (q ^ 2 + 1))*q) * h2
    | linear_combination (norm := ring1) ((Ring.inverse (q ^ 2 + 1))^3*q^6 + 2*(Ring.inverse (q ^ 2 + 1))^3*q^4 + 2*(Ring.inverse (q ^ 2 + 1))^3*q^2 + (Ring.inverse (q ^ 2 + 1))^3 - (Ring.inverse (q ^ 2 + 1))^2*q^4 - (Ring.inverse (q ^ 2 + 1))^2*q^2 - (Ring.inverse (q ^ 2 + 1))^2) * h1 + ((Ring.inverse (q ^ 2 + 1))^2*q^4 + (Ring.inverse (q ^ 2 + 1))^2*q^2 + (Ring.inverse (q ^ 2 + 1))^2) * h2
    | linear_combination (norm := ring1) ((Ring.inverse (q ^ 2 + 1))*q^2 + (Ring.inverse (q ^ 2 + 1)) - 1) * h1 + (1) * h2
    | linear_combination (norm := ring1) ((Ring.inverse (q ^ 2 + 1))^2*q^5 + (Ring.inverse (q ^ 2 + 1))*(Ring.inverse q)*q^2 + (Ring.inverse (q ^ 2 + 1))*q) * h1 + (-(Ring.inverse (q ^ 2 + 1))*q) * h2

/-- **The electron is an involution on the `(2,1)` block.** -/
theorem electron_sq : electron q * electron q = 1 := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have h2 : (q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) = 1 := Ring.mul_inverse_cancel _ hq2
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [electron, s0, s1, Matrix.mul_apply, Fin.sum_univ_two] <;>
    simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow] <;>
    first
    | ring1
    | linear_combination (norm := ring1) ((Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)*q^5 + 2*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)*q^3 + (Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)*q + (Ring.inverse (q ^ 2 + 1))^2*q^4 + 2*(Ring.inverse (q ^ 2 + 1))^2*q^2 + (Ring.inverse (q ^ 2 + 1))^2) * h1 + ((Ring.inverse (q ^ 2 + 1))*q^2 + (Ring.inverse (q ^ 2 + 1)) + 1) * h2
    | linear_combination (norm := ring1) (-(Ring.inverse (q ^ 2 + 1))^3*(Ring.inverse q)^2*q^7 - (Ring.inverse (q ^ 2 + 1))^3*(Ring.inverse q)^2*q^5 - (Ring.inverse (q ^ 2 + 1))^3*(Ring.inverse q)^2*q^3) * h1
    | linear_combination (norm := ring1) (-(Ring.inverse (q ^ 2 + 1))*(Ring.inverse q)^2*q^3) * h1
    | linear_combination (norm := ring1) ((Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^3*q^5 + (Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)^2*q^4 + (Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)*q^5 + 2*(Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)*q^3 + (Ring.inverse (q ^ 2 + 1))^2*(Ring.inverse q)*q + (Ring.inverse (q ^ 2 + 1))^2*q^4 + 2*(Ring.inverse (q ^ 2 + 1))^2*q^2 + (Ring.inverse (q ^ 2 + 1))^2) * h1 + ((Ring.inverse (q ^ 2 + 1))*q^2 + (Ring.inverse (q ^ 2 + 1)) + 1) * h2

omit hq hq2 in
/-- **`χ_(2,1)(e) = 0`.** -/
theorem electron_trace : (electron q).trace = 0 := by
  simp [electron, s0, s1, Matrix.trace, Fin.sum_univ_two]
  rcases em (IsUnit q) with hq | hq
  · have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
    simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
    linear_combination ((Ring.inverse (q ^ 2 + 1))*(Ring.inverse q)*q^2) * h1
  · simp [Ring.inverse_non_unit q hq, Ring.mul_inverse_rev]

end QOU.ElectronTwoOneInvolution
