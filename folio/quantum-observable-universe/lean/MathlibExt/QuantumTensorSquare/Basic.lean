/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Module.Submodule.LinearMap
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Algebra.Module.Pi
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The tensor square of the vector representation of `U_q(sl_n)`

Let `R` be a commutative ring, `q` a unit and `V = Rⁿ`. An element of `V ⊗ V` is written as a table
`v x y` of coefficients of `e_x ⊗ e_y`. For neighbouring colours `b` and `a = b + 1` the raising
operator is `E ⊗ K + 1 ⊗ E` with `E e_b = e_a`, and the lowering operator is `F ⊗ 1 + K⁻¹ ⊗ F` with
`F e_a = e_b`; here `K e_a = q e_a`, `K e_b = q⁻¹ e_b`.

The file computes both operators on the `q`-symmetric vectors `sym x y` and on the
`q`-antisymmetric vectors `alt x y`.
-/

namespace MathlibExt.QuantumTensorSquare

variable {R : Type*} [CommRing R] {n : ℕ} (q : Rˣ)

/-- The eigenvalue of `K` on `e_y`, for the colours `b` and `a`. -/
def wt (a b y : Fin n) : Rˣ := if y = a then q else if y = b then q⁻¹ else 1

/-- The basis vector `e_x ⊗ e_y`. -/
def e (x y : Fin n) : Fin n → Fin n → R := fun u w => if u = x ∧ w = y then 1 else 0

/-- `E ⊗ K + 1 ⊗ E`. -/
def raise (a b : Fin n) : (Fin n → Fin n → R) →ₗ[R] (Fin n → Fin n → R) where
  toFun v u w := (if u = a then (wt q a b w : R) * v b w else 0) + if w = a then v u b else 0
  map_add' v v' := by
    funext u w; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c v := by
    funext u w; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

/-- `F ⊗ 1 + K⁻¹ ⊗ F`. -/
def lower (a b : Fin n) : (Fin n → Fin n → R) →ₗ[R] (Fin n → Fin n → R) where
  toFun v u w := (if u = b then v a w else 0)
    + if w = b then (((wt q a b u)⁻¹ : Rˣ) : R) * v u a else 0
  map_add' v v' := by
    funext u w; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c v := by
    funext u w; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

theorem raise_e (a b x y : Fin n) : raise q a b (e x y)
    = (if x = b then (wt q a b y : R) • e a y else 0) + if y = b then e x a else 0 := by
  funext u w
  simp only [raise, LinearMap.coe_mk, AddHom.coe_mk, Pi.add_apply]
  congr 1
  · by_cases h : x = b
    · subst h
      by_cases h1 : u = a <;> by_cases h2 : w = y <;> simp [e, h1, h2]
    · simp [e, h, Ne.symm h]
  · by_cases h : y = b
    · subst h
      by_cases h1 : u = x <;> by_cases h2 : w = a <;> simp [e, h1, h2]
    · simp [e, h, Ne.symm h]

theorem lower_e (a b x y : Fin n) : lower q a b (e x y)
    = (if x = a then e b y else 0)
      + if y = a then (((wt q a b x)⁻¹ : Rˣ) : R) • e x b else 0 := by
  funext u w
  simp only [lower, LinearMap.coe_mk, AddHom.coe_mk, Pi.add_apply]
  congr 1
  · by_cases h : x = a
    · subst h
      by_cases h1 : u = b <;> by_cases h2 : w = y <;> simp [e, h1, h2]
    · simp [e, h, Ne.symm h]
  · by_cases h : y = a
    · subst h
      by_cases h1 : u = x <;> by_cases h2 : w = b <;> simp [e, h1, h2]
    · simp [e, h, Ne.symm h]

/-- The `q`-symmetric vector of two colours, for `x ≤ y`. -/
def sym (x y : Fin n) : Fin n → Fin n → R := if x = y then e x x else (q : R) • e x y + e y x

/-- The `q`-antisymmetric vector of two colours, for `x < y`. -/
def alt (x y : Fin n) : Fin n → Fin n → R := e x y - (q : R) • e y x

section Action

variable {q} {a b : Fin n} (h : (a : ℕ) = b + 1)

include h

theorem raise_sym_diag : raise q a b (sym q b b) = ((q⁻¹ : Rˣ) : R) • sym q b a := by
  have ab : a ≠ b := fun e => by omega
  simp only [sym, if_true, raise_e, wt, if_neg ab.symm, smul_add, smul_smul,
    Units.inv_mul, one_smul]
  abel

theorem raise_sym_right {x : Fin n} (hx : x < b) : raise q a b (sym q x b) = sym q x a := by
  have ab : a ≠ b := fun e => by omega
  have xb : x ≠ b := hx.ne
  have xa : x ≠ a := fun e => by omega
  simp [sym, raise_e, wt, xb, xa]

theorem raise_sym_left {y : Fin n} (hy : a < y) : raise q a b (sym q b y) = sym q a y := by
  have by' : b ≠ y := fun e => by omega
  have ay : a ≠ y := hy.ne
  simp [sym, raise_e, wt, by', by'.symm, ay, ay.symm]

theorem raise_sym_pair : raise q a b (sym q b a) = ((q : R) ^ 2 + 1) • sym q a a := by
  have ab : a ≠ b := fun e => by omega
  simp [sym, raise_e, wt, ab, ab.symm, smul_smul, add_smul, sq]

theorem raise_alt_right {x : Fin n} (hx : x < b) : raise q a b (alt q x b) = alt q x a := by
  have ab : a ≠ b := fun e => by omega
  have xb : x ≠ b := hx.ne
  have xa : x ≠ a := fun e => by omega
  simp [alt, raise_e, wt, xb, xa]

theorem raise_alt_left {y : Fin n} (hy : a < y) : raise q a b (alt q b y) = alt q a y := by
  have by' : b ≠ y := fun e => by omega
  have ay : a ≠ y := hy.ne
  simp [alt, raise_e, wt, by'.symm, ay.symm]

theorem raise_alt_pair : raise q a b (alt q b a) = 0 := by
  have ab : a ≠ b := fun e => by omega
  simp [alt, raise_e, wt, ab]

theorem lower_sym_diag : lower q a b (sym q a a) = ((q⁻¹ : Rˣ) : R) • sym q b a := by
  have ab : a ≠ b := fun e => by omega
  simp [sym, lower_e, wt, ab.symm, smul_smul]

theorem lower_sym_left {y : Fin n} (hy : a < y) : lower q a b (sym q a y) = sym q b y := by
  have by' : b ≠ y := fun e => by omega
  have ay : a ≠ y := hy.ne
  simp [sym, lower_e, wt, by', by'.symm, ay, ay.symm]

theorem lower_sym_right {x : Fin n} (hx : x < b) : lower q a b (sym q x a) = sym q x b := by
  have xb : x ≠ b := hx.ne
  have xa : x ≠ a := fun e => by omega
  simp [sym, lower_e, wt, xb, xa]

theorem lower_sym_pair : lower q a b (sym q b a) = ((q : R) ^ 2 + 1) • sym q b b := by
  have ab : a ≠ b := fun e => by omega
  simp [sym, lower_e, wt, ab.symm, smul_smul, add_smul, sq]

theorem lower_alt_left {y : Fin n} (hy : a < y) : lower q a b (alt q a y) = alt q b y := by
  have by' : b ≠ y := fun e => by omega
  have ay : a ≠ y := hy.ne
  simp [alt, lower_e, wt, by'.symm, ay.symm]

theorem lower_alt_right {x : Fin n} (hx : x < b) : lower q a b (alt q x a) = alt q x b := by
  have xb : x ≠ b := hx.ne
  have xa : x ≠ a := fun e => by omega
  simp [alt, lower_e, wt, xb, xa]

theorem lower_alt_pair : lower q a b (alt q b a) = 0 := by
  have ab : a ≠ b := fun e => by omega
  simp [alt, lower_e, wt, ab.symm]

end Action

end MathlibExt.QuantumTensorSquare
