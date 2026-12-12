import Mathlib.Algebra.Algebra.Spectrum.Quasispectrum
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.LinearCombination

/-!
# Stage `T3`: axioms of a quantum universe at jet order 0, 1, 2, 3 (scope (a), nothing wired)

Ground ring: any commutative ring `R` with a nilpotent element `ε` (the jet parameter `ħ`,
truncated: `ε^m = 0`).  No empirical input.

* `isUnit_add_nilpotent_smul`: a matrix invertible at order 0 stays invertible at every jet order.
  Consequences used by the table in the audit: non-degeneracy of the Frobenius form, rigidity
  (a snake-identity pairing) and observability (`Hom(1, Ad A) = 0`, as injectivity) are *decided at
  order 0*; higher jets neither create nor destroy them, and carry no new datum for them.
* `qint_symm`: the quantum integer is invariant under `q ↔ q⁻¹` (bar-even), so the Haar-pairing
  weight `1/[2j+1]_q` has no odd jet orders.
* `qint_two_jet`, `qint_three_jet`: with `q = e^ħ` truncated at order 3, `[2] = 2 + ħ²`, `[3] = 3 + 4ħ²`
  (`(n³-n)/6`), so order 1 and order 3 vanish and the order-2 term is forced by `n`.
No `sorry`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T3JetOrderAxioms

open Matrix Finset

section Lifting

variable {n : Type*} [Fintype n] [DecidableEq n] {R : Type*} [CommRing R]

/-- Order-0 invertibility lifts to every jet order. -/
theorem isUnit_add_nilpotent_smul (G₀ N : Matrix n n R) (ε : R) (hε : IsNilpotent ε)
    (hG : IsUnit G₀) : IsUnit (G₀ + ε • N) := by
  obtain ⟨u, rfl⟩ := hG
  have hnil : IsNilpotent ((↑u⁻¹ : Matrix n n R) * (ε • N)) := by
    obtain ⟨k, hk⟩ := hε
    refine ⟨k, ?_⟩
    have : (↑u⁻¹ : Matrix n n R) * (ε • N) = ε • ((↑u⁻¹ : Matrix n n R) * N) := by
      rw [Matrix.mul_smul]
    rw [this, smul_pow, hk, zero_smul]
  have h1 : IsUnit (1 + (↑u⁻¹ : Matrix n n R) * (ε • N)) := hnil.isUnit_one_add
  have : (↑u : Matrix n n R) + ε • N
      = (↑u : Matrix n n R) * (1 + (↑u⁻¹ : Matrix n n R) * (ε • N)) := by
    rw [mul_add, mul_one, ← mul_assoc]
    simp
  rw [this]
  exact u.isUnit.mul h1

/-- A matrix with a left inverse modulo the jet parameter is injective on column vectors
(observability: `Hom(1, Ad A) = 0` at order 0 gives it at every order). -/
theorem injective_of_leftInverse_mod (A B N : Matrix n n R) (ε : R) (hε : IsNilpotent ε)
    (h : B * A = 1 + ε • N) : Function.Injective A.mulVec := by
  have hu : IsUnit (B * A) := by
    rw [h]
    simpa using isUnit_add_nilpotent_smul (1 : Matrix n n R) N ε hε isUnit_one
  intro x y hxy
  have h2 : (B * A).mulVec x = (B * A).mulVec y := by
    rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hxy]
  obtain ⟨u, hu'⟩ := hu
  have := congrArg (fun v => (↑u⁻¹ : Matrix n n R).mulVec v) h2
  simp only [← hu', Matrix.mulVec_mulVec] at this
  simpa using this

end Lifting

section QInt

variable {R : Type*} [CommRing R]

/-- Quantum integer `[n] = ∑_{i<n} q^i q̄^{n-1-i}` (bar variable `q̄` kept separate). -/
def qint (q qi : R) (n : ℕ) : R := ∑ i ∈ range n, q ^ i * qi ^ (n - 1 - i)

/-- Bar-evenness: `[n]` is symmetric under swapping `q` and `q̄`. -/
theorem qint_symm (q qi : R) (n : ℕ) : qint q qi n = qint qi q n := by
  unfold qint
  rw [← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi' : i < n := Finset.mem_range.mp hi
  have : n - 1 - (n - 1 - i) = i := by omega
  rw [this, mul_comm]

variable (x a b : R)

/-- `q = e^ħ` truncated at order 3, with `2a = 1`. -/
def E : R := 1 + x + a * x ^ 2 + b * x ^ 3
/-- `q⁻¹` truncated at order 3. -/
def Ei : R := 1 - x + a * x ^ 2 - b * x ^ 3

theorem E_mul_Ei (hx : x ^ 4 = 0) (h2 : 2 * a = 1) : E x a b * Ei x a b = 1 := by
  unfold E Ei
  linear_combination x ^ 2 * h2 + (a ^ 2 - 2 * b - b ^ 2 * x ^ 2) * hx

/-- `[2] = 2 + ħ²` through order 3 (orders 1 and 3 vanish). -/
theorem qint_two_jet (h2 : 2 * a = 1) : qint (E x a b) (Ei x a b) 2 = 2 + x ^ 2 := by
  unfold qint E Ei
  simp [Finset.sum_range_succ]
  linear_combination x ^ 2 * h2

/-- `[3] = 3 + 4ħ²` through order 3 (orders 1 and 3 vanish; `(27-3)/6 = 4`). -/
theorem qint_three_jet (hx : x ^ 4 = 0) (h2 : 2 * a = 1) :
    qint (E x a b) (Ei x a b) 3 = 3 + 4 * x ^ 2 := by
  have hp := E_mul_Ei x a b hx h2
  unfold qint
  simp [Finset.sum_range_succ]
  unfold E Ei at *
  linear_combination hp + 2 * x ^ 2 * h2 + (4 * b + 2 * a ^ 2 + 2 * b ^ 2 * x ^ 2) * hx

end QInt

end QOU.PreTranscription.T3JetOrderAxioms
