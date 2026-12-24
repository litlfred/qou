import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Algebra.Algebra.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin

set_option autoImplicit false

/-!
# N3 as a two-photon bound state: the least exponent is 3

Let `V` be an element of an `R`-algebra `A` with `V³ = 1 + t V - t V²` (the cubic of the
vertex `V = σ₀σ₁⁻¹` in `H₃(q)`, with `t = h²`, `h = q - q⁻¹`), and with `1, V, V²` linearly
independent over `R` (three distinct eigenvalue classes: `V` has eigenvalue `1` on both
one-dimensional representations and two further eigenvalues on the two-dimensional one).

A product of two neutral photons `(1 + xV)(1 + yV)` equals `1 + (x+y)V + xyV²`. Comparing
coefficients in the basis `1, V, V²`:

* `k = 1`, `k = 2`: `Vᵏ` has constant coefficient `0 ≠ 1`, so no two neutral photons give it.
* `k = 3`: `V³` has constant coefficient `1`; the pair exists iff `x + y = t`, `xy = -t`.
* `k = 4`: `V⁴ = -t + (1 - t²)V + (t + t²)V²` has constant coefficient `-t`, so a product is
  possible only if `t = -1`, which is impossible for `h² > 0`.

So `k = 3`, the Borromean exponent, is the least exponent (above `0`) for which `Vᵏ` is a
product of two neutral photons, for every `q` with `h² ≠ -1`. Larger `k` give isolated values
of `t` (computed outside Lean: `k = 5` at `t² + t = 1`, etc.), not a generic solution.

No measured value enters. Ref: [leitner2026] `def:photon`, `thm:borromean-word-minimal`.
-/

namespace QOU.TwoPhotonExponent

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Coefficient comparison in the basis `1, V, V²`. -/
theorem coeff_eq {V : A} (hli : LinearIndependent R ![(1 : A), V, V ^ 2])
    {α β γ α' β' γ' : R}
    (h : α • (1 : A) + β • V + γ • V ^ 2 = α' • (1 : A) + β' • V + γ' • V ^ 2) :
    α = α' ∧ β = β' ∧ γ = γ' := by
  have key := Fintype.linearIndependent_iff.mp hli ![α - α', β - β', γ - γ'] (by
    simp only [Fin.sum_univ_three]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_succ, Matrix.head_cons, Matrix.tail_cons, sub_smul]
    have h2 := sub_eq_zero.mpr h
    rw [← h2]; module)
  exact ⟨sub_eq_zero.mp (key 0), sub_eq_zero.mp (key 1), sub_eq_zero.mp (key 2)⟩

/-- The product of two neutral photons. -/
theorem photon_mul (V : A) (x y : R) :
    (1 + x • V) * (1 + y • V) = (1 : R) • (1 : A) + (x + y) • V + (x * y) • V ^ 2 := by
  simp only [one_smul, add_mul, mul_add, mul_one, one_mul, Algebra.smul_mul_assoc,
    Algebra.mul_smul_comm, smul_smul, pow_two]
  module

section
variable {V : A} {t : R} (hli : LinearIndependent R ![(1 : A), V, V ^ 2])
  (hV : V ^ 3 = (1 : R) • (1 : A) + t • V - t • V ^ 2)
include hli hV

omit hli in
theorem V_pow_four : V ^ 4 = (-t) • (1 : A) + (1 - t ^ 2) • V + (t + t ^ 2) • V ^ 2 := by
  have h4 : V ^ 4 = V * V ^ 3 := pow_succ' V 3
  have h2 : V * V = V ^ 2 := (pow_two V).symm
  have h3 : V * V ^ 2 = V ^ 3 := (pow_succ' V 2).symm
  rw [h4, hV]
  simp only [mul_add, mul_sub, Algebra.mul_smul_comm, mul_one, h2, h3, hV]
  module

/-- `k = 1` is not a two-photon product, for any `x, y`, if `1 ≠ 0` in `R`. -/
theorem not_k1 [Nontrivial R] (x y : R) : (1 + x • V) * (1 + y • V) ≠ V ^ 1 := by
  intro h
  rw [photon_mul, pow_one] at h
  have := coeff_eq hli (α := 1) (β := x + y) (γ := x * y) (α' := 0) (β' := 1) (γ' := 0) (by rw [h]; simp)
  exact one_ne_zero this.1

theorem not_k2 [Nontrivial R] (x y : R) : (1 + x • V) * (1 + y • V) ≠ V ^ 2 := by
  intro h
  rw [photon_mul] at h
  have := coeff_eq hli (α := 1) (β := x + y) (γ := x * y) (α' := 0) (β' := 0) (γ' := 1) (by rw [h]; simp)
  exact one_ne_zero this.1

/-- `k = 3`: two neutral photons give `V³` exactly when `x + y = t` and `xy = -t`. -/
theorem k3_iff (x y : R) :
    (1 + x • V) * (1 + y • V) = V ^ 3 ↔ x + y = t ∧ x * y = -t := by
  rw [photon_mul, hV]
  constructor
  · intro h
    obtain ⟨-, h1, h2⟩ := coeff_eq hli (α := 1) (β := x + y) (γ := x * y) (α' := 1) (β' := t) (γ' := -t) (by
      rw [h]; simp [sub_eq_add_neg, neg_smul])
    exact ⟨h1, h2⟩
  · rintro ⟨h1, h2⟩
    rw [h1, h2]; simp [sub_eq_add_neg, neg_smul]

/-- `k = 4` forces `t = -1`. -/
theorem k4_forces (x y : R) (h : (1 + x • V) * (1 + y • V) = V ^ 4) : t = -1 := by
  rw [photon_mul, V_pow_four hV] at h
  have := (coeff_eq hli h).1
  linear_combination this

end

end QOU.TwoPhotonExponent
