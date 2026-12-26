/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Nuclear.NPTraceReadingBound
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

/-!
# QOU.MassTheory.ProtonStrandRigidity — the proton word on any strands and in any colour

`ProtonTraceNoGo` treats uncoloured strands, where a crossing satisfies a quadratic relation. Here the
only input is that the double crossings are trivial in the classical limit: `a² = 1 + h x` and
`b² = 1 + h y`. This holds for every colour of the strands and inside any number of strands.

* `borromean_eq_commutator`: in any group with the braid relation, `(a b⁻¹)³ = a² b² a⁻² b⁻²`. The proton
  word is the commutator of the two double crossings.
* `trace_borromean`: every trace satisfies `ψ((a b⁻¹)³) = ψ(1) + h⁴ ψ(z)`, with `z` explicit. The terms
  of order `h`, `h²` and `h³` vanish.
* `constant_dvd`: if a constant-free law, read with any such trace, equals the proton law with a
  constant `k`, then `h²` divides `k`. The constant `12` is not divisible by `h²` in `ℤ[q, q⁻¹]`, so no
  choice of strands, colours or trace reproduces the law as an identity in `q`.

The last statement is about identities in `q`. Two formulas can still agree at a single value of `q`,
and the word, the normaliser and the pole are kept. No measured value appears.
-/

namespace QOU.MassTheory.ProtonStrandRigidity

open QOU.Nuclear.NPTraceReadingBound

/-- **The proton word is a commutator.** -/
theorem borromean_eq_commutator {G : Type*} [Group G] {a b : G} (H : a * b * a = b * a * b) :
    (a * b⁻¹) ^ 3 = a ^ 2 * b ^ 2 * (a ^ 2)⁻¹ * (b ^ 2)⁻¹ := by
  have e : b⁻¹ * a * b = a * b * a⁻¹ := by
    rw [eq_mul_inv_iff_mul_eq, mul_assoc, mul_assoc, ← mul_assoc a b a, H, mul_assoc,
      inv_mul_cancel_left]
  have e2 : b⁻¹ * a ^ 2 * b = a * b ^ 2 * a⁻¹ := by
    calc b⁻¹ * a ^ 2 * b = (b⁻¹ * a * b) * (b⁻¹ * a * b) := by
          simp only [pow_succ, pow_zero, one_mul, mul_inv_rev, mul_assoc, mul_inv_cancel_left,
        inv_mul_cancel_left]
      _ = a * b ^ 2 * a⁻¹ := by
        rw [e]
        simp only [pow_succ, pow_zero, one_mul, mul_inv_rev, mul_assoc, mul_inv_cancel_left,
        inv_mul_cancel_left]
  calc (a * b⁻¹) ^ 3 = a * b⁻¹ * a * (b⁻¹ * a * b) * (b ^ 2)⁻¹ := by
        simp only [pow_succ, pow_zero, one_mul, mul_inv_rev, mul_assoc, mul_inv_cancel_left,
        inv_mul_cancel_left]
    _ = a * (b⁻¹ * a ^ 2 * b) * a⁻¹ * (b ^ 2)⁻¹ := by
      rw [e]
      simp only [pow_succ, pow_zero, one_mul, mul_inv_rev, mul_assoc, mul_inv_cancel_left,
        inv_mul_cancel_left]
    _ = a ^ 2 * b ^ 2 * (a ^ 2)⁻¹ * (b ^ 2)⁻¹ := by
      rw [e2]
      simp only [pow_succ, pow_zero, one_mul, mul_inv_rev, mul_assoc, mul_inv_cancel_left,
        inv_mul_cancel_left]

section Trace

variable {R A B : Type*} [CommRing R] [Ring A] [Algebra R A] [CommRing B] [Algebra R B]

/-- The commutator of two units that are `1` modulo `h`, to fourth order. -/
theorem commutator_expand {h : R} {X Y : Aˣ} {x y : A} (hx : (X : A) = 1 + h • x)
    (hy : (Y : A) = 1 + h • y) :
    ((X * Y * X⁻¹ * Y⁻¹ : Aˣ) : A) = 1 + h ^ 2 • (x * y - y * x)
      - h ^ 3 • ((x * y - y * x) * (x + y))
      + h ^ 4 • ((x * y - y * x) *
          (x * x * ↑X⁻¹ + y * y * ↑Y⁻¹ + x * ↑X⁻¹ * (y * ↑Y⁻¹))) := by
  have iX : (↑X⁻¹ : A) = 1 - h • (x * ↑X⁻¹) := by
    have := X.mul_inv
    rw [hx, add_mul, one_mul, smul_mul_assoc] at this
    exact eq_sub_of_add_eq this
  have iY : (↑Y⁻¹ : A) = 1 - h • (y * ↑Y⁻¹) := by
    have := Y.mul_inv
    rw [hy, add_mul, one_mul, smul_mul_assoc] at this
    exact eq_sub_of_add_eq this
  have pX : x * (↑X⁻¹ : A) = x - h • (x * x * ↑X⁻¹) := by
    conv_lhs => rw [iX]
    rw [mul_sub, mul_one, mul_smul_comm, mul_assoc]
  have pY : y * (↑Y⁻¹ : A) = y - h • (y * y * ↑Y⁻¹) := by
    conv_lhs => rw [iY]
    rw [mul_sub, mul_one, mul_smul_comm, mul_assoc]
  have pXY : (↑X⁻¹ : A) * ↑Y⁻¹ = 1 - h • (x + y) +
      h ^ 2 • (x * x * ↑X⁻¹ + y * y * ↑Y⁻¹ + x * ↑X⁻¹ * (y * ↑Y⁻¹)) := by
    calc (↑X⁻¹ : A) * ↑Y⁻¹ = (1 - h • (x * ↑X⁻¹)) * (1 - h • (y * ↑Y⁻¹)) := by rw [← iX, ← iY]
      _ = 1 - h • (x * ↑X⁻¹) - h • (y * ↑Y⁻¹) + h ^ 2 • (x * ↑X⁻¹ * (y * ↑Y⁻¹)) := by
        simp only [sub_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, mul_smul_comm]; module
      _ = _ := by
        rw [show h • (x * (↑X⁻¹ : A)) = h • x - h ^ 2 • (x * x * ↑X⁻¹) by rw [pX]; module,
          show h • (y * (↑Y⁻¹ : A)) = h • y - h ^ 2 • (y * y * ↑Y⁻¹) by rw [pY]; module]
        module
  have c : (X : A) * Y = Y * X + h ^ 2 • (x * y - y * x) := by
    rw [hx, hy]
    simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm]; module
  have k : (Y : A) * X * (↑X⁻¹ * ↑Y⁻¹) = 1 := by
    rw [mul_assoc, ← mul_assoc (X : A), X.mul_inv, one_mul, Y.mul_inv]
  calc ((X * Y * X⁻¹ * Y⁻¹ : Aˣ) : A) = (X : A) * Y * (↑X⁻¹ * ↑Y⁻¹) := by
        simp only [Units.val_mul, mul_assoc]
    _ = 1 + h ^ 2 • ((x * y - y * x) * (↑X⁻¹ * ↑Y⁻¹)) := by rw [c, add_mul, k, smul_mul_assoc]
    _ = _ := by
      rw [pXY]
      simp only [mul_add, mul_sub, mul_one, mul_smul_comm]
      module

/-- **Rigidity.** Let the double crossings be `1 + h x` and `1 + h y`, and let `ψ` be a trace on the
subalgebra generated by `x` and `y` (cyclicity elsewhere is not needed). Then the proton
word differs from the identity only at order `h⁴` under `ψ`. -/
theorem trace_borromean {h : R} {a b : Aˣ} (H : a * b * a = b * a * b) {x y : A}
    (hx : ((a ^ 2 : Aˣ) : A) = 1 + h • x) (hy : ((b ^ 2 : Aˣ) : A) = 1 + h • y)
    {ψ : A → B} (T : IsTraceOn R x y ψ) :
    ψ (((a * b⁻¹) ^ 3 : Aˣ) : A) = ψ 1 + h ^ 4 • ψ ((x * y - y * x) *
      (x * x * ↑(a ^ 2)⁻¹ + y * y * ↑(b ^ 2)⁻¹ + x * ↑(a ^ 2)⁻¹ * (y * ↑(b ^ 2)⁻¹))) := by
  have mx : x ∈ Algebra.adjoin R {x, y} := Algebra.subset_adjoin (by simp)
  have my : y ∈ Algebra.adjoin R {x, y} := Algebra.subset_adjoin (by simp)
  have e2 : ψ (x * y - y * x) = 0 := by rw [T.sub, T.cyclic x mx y my, sub_self]
  have e3 : ψ ((x * y - y * x) * (x + y)) = 0 := by
    have : (x * y - y * x) * (x + y) =
        (x * (y * x) - y * x * x) + (x * y * y - y * (x * y)) := by noncomm_ring
    rw [this, T.add, T.sub, T.sub, T.cyclic x mx (y * x) (mul_mem my mx),
      T.cyclic (x * y) (mul_mem mx my) y my, sub_self, sub_self, add_zero]
  rw [borromean_eq_commutator H, commutator_expand hx hy, T.add, T.sub, T.add, T.smul, T.smul,
    T.smul, e2, e3, smul_zero, smul_zero, add_zero, sub_zero]

/-- **The constant would have to vanish classically.** `ħ⁻¹ = u`, `c` collects the factor `2 v s`, and
`1 + h⁴ t`, `1 + h⁴ z` are the readings of the proton word in the proton law and in the constant-free
law. If the two laws agree, `h²` divides the constant. -/
theorem constant_dvd {q p u c t z k : R} (hq : q * p = 1) (hu : (1 - p) * u = 1)
    (e : c * (1 + (q - p) ^ 4 * t) * u ^ 2 - k = c * (1 + (q - p) ^ 4 * z) * u ^ 2) :
    (q - p) ^ 2 ∣ k := by
  have huh : u * (q - p) = q + 1 := by linear_combination (q + 1) * hu + u * hq
  refine ⟨c * (q + 1) ^ 2 * (t - z), ?_⟩
  rw [← huh]
  linear_combination -e

/-- In particular a constant that is a fixed integer, such as `12`, is zero in any ring where `q`
specialises to `1`. -/
theorem constant_classical {S : Type*} [CommRing S] (f : R →+* S) {q p k : R} (hq : q * p = 1)
    (hf : f q = 1) (d : (q - p) ^ 2 ∣ k) : f k = 0 := by
  have hp : f p = 1 := by rw [← one_mul (f p), ← hf, ← map_mul, hq, map_one, hf]
  obtain ⟨r, rfl⟩ := d
  rw [map_mul, map_pow, map_sub, hf, hp, sub_self, zero_pow two_ne_zero, zero_mul]

end Trace

end QOU.MassTheory.ProtonStrandRigidity
