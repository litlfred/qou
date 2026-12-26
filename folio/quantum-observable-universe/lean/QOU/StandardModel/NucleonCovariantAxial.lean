import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Fin

/-!
# `QOU.StandardModel.NucleonCovariantAxial`: the axial coupling of the mirror-invariant nucleon

The classical quark model reads the nucleon's axial coupling as `5/3`. This file replaces that
number by a computation at generic `q`, over a commutative ring, with no measured value.

* **The state.** On three spin strands, weight `1/2` has three basis vectors, labelled by the
  strand that carries the down spin. The two highest-weight vectors are `uVec` (strands 2, 3 in the
  `q`-symmetric channel) and `wVec` (strands 2, 3 in the `q`-antisymmetric channel). The nucleon is
  `u ⊗ u + [3] w ⊗ w` in spin ⊗ isospin. It is fixed by the mirror braid action, spin by `σᵢ` and
  isospin by `σᵢ⁻¹` (`mirror_fixed_one`, `mirror_fixed_two`), and it is the only such vector in the
  doublet block up to scale (`mirror_fixed_unique`).
* **The operator.** `Z = diag(q⁻¹, -q)` is the weight-zero rank-one component of `End V`
  (`NucleonQTensorElement`). Placed on the first strand it stays covariant for the coproduct
  `ΔE = E ⊗ K + 1 ⊗ E`; the operators on the other strands are its braid transports, and all of them
  have the same expectation in a mirror-invariant state (`transport_expectation`,
  `crossOne_selfAdjoint`, `crossTwo_selfAdjoint`).
* **The value.** The axial element divided by the isospin charge, in units of the quark's own ratio,
  is `([3]² + 1)/([3]([3] - 1))` (`axial_over_charge`). At `q = 1` it is `5/3`. It depends on `q`
  only through `[3]`, so the opposite coproduct gives the same value.
* **The depletion is separate.** Multiplied by `[3]/[2]²` the value is `([3]² + 1)/([3]² - 1)`
  (`axial_times_closure_weight`). Nothing here derives that second factor.
-/

set_option autoImplicit false

namespace QOU.StandardModel.NucleonCovariantAxial

variable {R : Type*} [CommRing R]

/-- `[2] = q + q⁻¹`. -/
def two (q : Rˣ) : R := q + (q⁻¹ : Rˣ)

/-- `[3] = q² + 1 + q⁻²`. -/
def three (q : Rˣ) : R := (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2

/-- The skein parameter `h = q - q⁻¹`. -/
def skein (q : Rˣ) : R := q - (q⁻¹ : Rˣ)

theorem two_sq (q : Rˣ) : two q ^ 2 = three q + 1 := by
  unfold two three
  linear_combination 2 * q.mul_inv

/-- Highest-weight vector with strands 2, 3 in the `q`-symmetric channel. The entry `i` is the
coefficient of the basis vector whose down spin sits on strand `i + 1`. -/
def uVec (q : Rˣ) : Fin 3 → R := fun i => match i with
  | 0 => -two q
  | 1 => (q : R) ^ 2
  | 2 => q

/-- Highest-weight vector with strands 2, 3 in the `q`-antisymmetric channel. -/
def wVec (q : Rˣ) : Fin 3 → R := fun i => match i with
  | 0 => 0
  | 1 => 1
  | 2 => -q

/-- The raising operator on the weight-`1/2` space, as a functional. -/
def raise (q : Rˣ) (v : Fin 3 → R) : R := q * v 0 + v 1 + (q⁻¹ : Rˣ) * v 2

theorem raise_uVec (q : Rˣ) : raise q (uVec q) = 0 := by
  simp only [raise, uVec, two]
  ring

theorem raise_wVec (q : Rˣ) : raise q (wVec q) = 0 := by
  simp only [raise, wVec]
  linear_combination -q.mul_inv

/-- The crossing of strands 1, 2 (eigenvalues `q`, `-q⁻¹`) on the weight-`1/2` space. -/
def crossOne (q : Rˣ) (v : Fin 3 → R) : Fin 3 → R := fun i => match i with
  | 0 => skein q * v 0 + v 1
  | 1 => v 0
  | 2 => q * v 2

/-- Its inverse. -/
def crossOneInv (q : Rˣ) (v : Fin 3 → R) : Fin 3 → R :=
  fun i => match i with
  | 0 => v 1
  | 1 => v 0 - skein q * v 1
  | 2 => (q⁻¹ : Rˣ) * v 2

/-- The crossing of strands 2, 3 on the weight-`1/2` space. -/
def crossTwo (q : Rˣ) (v : Fin 3 → R) : Fin 3 → R := fun i => match i with
  | 0 => q * v 0
  | 1 => skein q * v 1 + v 2
  | 2 => v 1

/-- Its inverse. -/
def crossTwoInv (q : Rˣ) (v : Fin 3 → R) : Fin 3 → R :=
  fun i => match i with
  | 0 => (q⁻¹ : Rˣ) * v 0
  | 1 => v 2
  | 2 => v 1 - skein q * v 2

/-- A spin crossing `f` and an isospin crossing `g` acting together on spin ⊗ isospin. -/
def both (f g : (Fin 3 → R) → Fin 3 → R) (P : Fin 3 → Fin 3 → R) : Fin 3 → Fin 3 → R :=
  fun s t => f (fun s' => g (P s') t) s

/-- A general vector of the doublet block, in the channel basis. -/
def block (q : Rˣ) (x y z t : R) : Fin 3 → Fin 3 → R := fun i j =>
  x * (uVec q i * uVec q j) + y * (uVec q i * wVec q j) + z * (wVec q i * uVec q j) +
    t * (wVec q i * wVec q j)

/-- The nucleon `u ⊗ u + [3] w ⊗ w`. -/
def nucleon (q : Rˣ) : Fin 3 → Fin 3 → R := block q 1 0 0 (three q)

/-- The nucleon is fixed by the mirror action of the second crossing. -/
theorem mirror_fixed_two (q : Rˣ) :
    both (crossTwo q) (crossTwoInv q) (nucleon q) = nucleon q := by
  have e := q.mul_inv
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [both, crossTwo, crossTwoInv, nucleon, block, uVec, wVec, two, three, skein] <;> grind

/-- The nucleon is fixed by the mirror action of the first crossing. -/
theorem mirror_fixed_one (q : Rˣ) :
    both (crossOne q) (crossOneInv q) (nucleon q) = nucleon q := by
  have e := q.mul_inv
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [both, crossOne, crossOneInv, nucleon, block, uVec, wVec, two, three, skein] <;> grind

/-- The bilinear form in the basis of spin positions, for which both crossings are self-adjoint. -/
def form (P Q : Fin 3 → Fin 3 → R) : R := ∑ i, ∑ j, P i j * Q i j

theorem crossOne_selfAdjoint (q : Rˣ) (P Q : Fin 3 → Fin 3 → R) :
    form (both (crossOne q) (crossOneInv q) P) Q = form P (both (crossOne q) (crossOneInv q) Q) := by
  simp only [form, both, crossOne, crossOneInv, Fin.sum_univ_three]
  ring

theorem crossTwo_selfAdjoint (q : Rˣ) (P Q : Fin 3 → Fin 3 → R) :
    form (both (crossTwo q) (crossTwoInv q) P) Q = form P (both (crossTwo q) (crossTwoInv q) Q) := by
  simp only [form, both, crossTwo, crossTwoInv, Fin.sum_univ_three]
  ring

/-- **Transports read one number.** If `T` is self-adjoint for `B` and fixes `p`, and `T'` is a left
inverse of `T`, then `T ∘ A ∘ T'` and `A` have the same expectation in `p`. -/
theorem transport_expectation {M S : Type*} (B : M → M → S) (T T' A : M → M) (p : M)
    (hB : ∀ x y, B (T x) y = B x (T y)) (hp : T p = p) (hT : ∀ x, T' (T x) = x) :
    B p (T (A (T' p))) = B p (A p) := by
  have h' : T' p = p := by conv_lhs => rw [← hp, hT]
  rw [← hB, hp, h']

/-- Eigenvalue of `Z = diag(q⁻¹, -q)` on strand 1. -/
def zFirst (q : Rˣ) : Fin 3 → R := fun i => match i with
  | 0 => -q
  | 1 => (q⁻¹ : Rˣ)
  | 2 => (q⁻¹ : Rˣ)

/-- Expectation of `a(spin) b(isospin)` in the nucleon, not divided by the norm. -/
def expect (q : Rˣ) (a b : Fin 3 → R) : R := ∑ i, ∑ j, a i * b j * nucleon q i j ^ 2

/-- The norm of the nucleon vector. -/
theorem expect_one (q : Rˣ) :
    expect q (fun _ => 1) (fun _ => 1) = 2 * (q : R) ^ 2 * two q ^ 2 * three q ^ 2 := by
  have e := q.mul_inv
  simp [expect, nucleon, block, uVec, wVec, two, three, Fin.sum_univ_three]
  grind

/-- The axial element of strand 1. -/
theorem expect_axial (q : Rˣ) :
    expect q (zFirst q) (zFirst q) = two q ^ 2 * (three q ^ 2 + 1) := by
  have e := q.mul_inv
  simp [expect, zFirst, nucleon, block, uVec, wVec, two, three, Fin.sum_univ_three]
  grind

/-- The isospin charge of strand 1. -/
theorem expect_isospin (q : Rˣ) :
    expect q (fun _ => 1) (zFirst q) = q * (two q ^ 2 * (three q * (three q - 1))) := by
  have e := q.mul_inv
  simp [expect, zFirst, nucleon, block, uVec, wVec, two, three, Fin.sum_univ_three]
  grind

/-- The spin of strand 1 equals its isospin charge. -/
theorem expect_spin (q : Rˣ) :
    expect q (zFirst q) (fun _ => 1) = expect q (fun _ => 1) (zFirst q) := by
  simp only [expect, nucleon, block, Fin.sum_univ_three]
  ring

/-- **Axial coupling over isospin charge.** If `g` is the axial element divided by the charge and by
the quark's own spin value `q⁻¹`, then `g [3]([3] - 1) = [3]² + 1`. -/
theorem axial_over_charge (q : Rˣ) (g : R) (h2 : IsUnit (two q))
    (hg : g * (expect q (fun _ => 1) (zFirst q) * (q⁻¹ : Rˣ)) = expect q (zFirst q) (zFirst q)) :
    g * (three q * (three q - 1)) = three q ^ 2 + 1 := by
  rw [expect_isospin, expect_axial] at hg
  apply (h2.pow 2).mul_left_cancel
  linear_combination hg - g * two q ^ 2 * (three q * (three q - 1)) * q.mul_inv

/-- Multiplying by the closure weight `d = [3]/[2]²` gives `([3]² + 1)/([3]² - 1)`. -/
theorem axial_times_closure_weight (q : Rˣ) (g d : R)
    (hg : g * (three q * (three q - 1)) = three q ^ 2 + 1) (hd : d * two q ^ 2 = three q) :
    g * d * (three q ^ 2 - 1) = three q ^ 2 + 1 := by
  rw [two_sq] at hd
  linear_combination hg + g * (three q - 1) * hd

/-- At `q = 1` the value is the classical `5/3`. -/
theorem axial_classical (g : R) (h2 : IsUnit (2 : R))
    (hg : g * (three (1 : Rˣ) * (three (1 : Rˣ) - 1)) = three (1 : Rˣ) ^ 2 + 1) : 3 * g = 5 := by
  apply h2.mul_left_cancel
  simp [three] at hg
  linear_combination hg

/-- **Uniqueness.** In the doublet block, a vector fixed by both mirror crossings is a multiple of
the nucleon, when `[2]` is a unit. -/
theorem mirror_fixed_unique (q : Rˣ) (h2 : IsUnit (two q)) (x y z t : R)
    (f1 : both (crossOne q) (crossOneInv q) (block q x y z t) = block q x y z t)
    (f2 : both (crossTwo q) (crossTwoInv q) (block q x y z t) = block q x y z t) :
    block q x y z t = fun i j => x * nucleon q i j := by
  have e := q.mul_inv
  have a01 := congrFun (congrFun f2 0) 1
  have a10 := congrFun (congrFun f2 1) 0
  simp [both, crossTwo, crossTwoInv, block, uVec, wVec, skein] at a01 a10
  have hy : y = 0 := by
    apply (h2.mul h2).mul_left_cancel
    unfold two at *
    grind
  have hz : z = 0 := by
    apply (h2.mul h2).mul_left_cancel
    unfold two at *
    grind
  subst hy hz
  have b := congrFun (congrFun f1 0) 0
  simp [both, crossOne, crossOneInv, block, uVec, wVec, skein] at b
  have ht : t = x * three q := by
    unfold two three at *
    grind
  subst ht
  funext i j
  simp only [nucleon, block]
  ring

end QOU.StandardModel.NucleonCovariantAxial
