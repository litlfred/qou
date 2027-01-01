import MathlibExt.QMat.Basic
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic.Module
import Mathlib.Tactic.Order

/-!
# The operators of the `R`-matrix on one column of a quantum matrix

An entry `X_ij` of a quantum matrix passes a function `p` of another column by the operators `L_ia`
of the `R`-matrix: `X_ij p = Σ_a (L_ia p) X_aj` (`MathlibExt/QMat/SplitColumn.lean`). This file
defines these operators on `Col`, the functions on one column.

* `opL`: the operators, with `L_ka 1 = δ_ka` and
  `L_ka (X_i p) = q^{δ_ik} X_i L_ka p + [i < k] (q − q⁻¹) X_k L_ia p` (`opL_X_mul`).
* `isQMat_opL`: they form a quantum `I × I` matrix. This is the Yang–Baxter equation.

No torsion or genericity assumption is needed: `R` is any commutative ring.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 5.1, Lemma 5.2.
-/

set_option autoImplicit false

namespace QMat

open Finset
open scoped TensorProduct

variable {R : Type*} [CommRing R] {q qi : R} {I J : Type*} [LinearOrder I] [LinearOrder J]

/-! ### The operators `L` -/

section L

variable (R q qi I) in
/-- The functions on one column. -/
abbrev Col : Type _ := Alg R q qi I Unit

variable (R q qi) in
/-- The entries of one column. -/
noncomputable def cx (i : I) : Col R q qi I := X R q qi i ()

theorem cx_mul (hq : q * qi = 1) {i k : I} (h : i < k) :
    cx R q qi k * cx R q qi i = q • (cx R q qi i * cx R q qi k) := by
  have := ((isQMat_iff hq).1 (isQMat_X (R := R) (q := q) (qi := qi) (I := I) (J :=
      Unit))).2.1 i k () h
  rw [cx, cx, this, smul_smul, hq, one_smul]

variable (R q qi) in
/-- The action of `X_i` on vectors over the column. -/
noncomputable def vecOp (i : I) : Module.End R (I → Col R q qi I) where
  toFun f k := (if i = k then q else 1) • (cx R q qi i * f k) +
    (if i < k then q - qi else 0) • (cx R q qi k * f i)
  map_add' f g := funext fun k => by simp only [Pi.add_apply, mul_add, smul_add]; abel
  map_smul' c f := funext fun k => by
    simp only [Pi.smul_apply, mul_smul_comm, smul_add, RingHom.id_apply, smul_comm c]

theorem vecOp_apply (i : I) (f : I → Col R q qi I) (k : I) : vecOp R q qi i f k =
    (if i = k then q else 1) • (cx R q qi i * f k) +
      (if i < k then q - qi else 0) • (cx R q qi k * f i) := rfl

theorem isQMat_vecOp (hq : q * qi = 1) : IsQMat q qi fun (i : I) (_ : Unit) => vecOp R q qi i := by
  refine (isQMat_iff hq).2 ⟨fun i k j l _ h => absurd h (lt_irrefl _), fun i k j h => ?_,
    fun i j l h => absurd h (lt_irrefl _), fun i k j l _ h => absurd h (lt_irrefl _)⟩
  have hx := fun {a b : I} (h : a < b) (z : Col R q qi I) => congrArg (· * z) (cx_mul (R := R) hq h)
  simp only [mul_assoc, smul_mul_assoc] at hx
  refine LinearMap.ext fun f => funext fun c => ?_
  rw [LinearMap.smul_apply, Pi.smul_apply, Module.End.mul_apply, Module.End.mul_apply]
  simp only [vecOp_apply, mul_add, mul_smul_comm]
  rcases lt_trichotomy c i with a | rfl | a
  · simp only [a.ne', a.not_gt, (a.trans h).ne', (a.trans h).not_gt, h.not_gt, h, h.ne', if_true,
      if_false, one_smul, zero_smul, add_zero, hx h]
    match_scalars; grind
  · simp only [h, h.ne', h.not_gt, h.ne, lt_irrefl, if_true, if_false, one_smul, zero_smul,
      add_zero, hx h]
    match_scalars
    grind
  · rcases lt_trichotomy c k with b | rfl | b
    · simp only [a, a.ne, b.ne', b.not_gt, h, h.ne', h.not_gt, if_true, if_false, one_smul,
        zero_smul,
        add_zero, hx h, hx a, hx b]
      match_scalars <;> grind
    · simp only [a, a.ne, a.ne', a.not_gt, lt_irrefl, if_true, if_false, one_smul, zero_smul,
        add_zero, hx h]
      match_scalars <;> grind
    · simp only [a, a.ne, b, b.ne, h, h.ne, h.ne', h.not_gt, if_true, if_false, one_smul,
        zero_smul, add_zero, hx h, hx a, hx b]
      match_scalars <;> grind

variable (R q qi) in
/-- The entry `L_ka` of the `R`-matrix, as an operator on the functions on a column. -/
noncomputable def opL (hq : q * qi = 1) (k a : I) : Module.End R (Col R q qi I) :=
  LinearMap.proj k ∘ₗ (LinearMap.applyₗ (Pi.single a (1 : Col R q qi I))) ∘ₗ
    (lift (isQMat_vecOp (R := R) (I := I) hq)).toLinearMap

theorem opL_one (hq : q * qi = 1) (k a : I) :
    opL R q qi hq k a 1 = if k = a then 1 else 0 := by
  change (lift (isQMat_vecOp hq) 1 : Module.End R (I → Col R q qi I)) (Pi.single a 1) k = _
  rw [map_one, Module.End.one_apply, Pi.single_apply]

theorem opL_X_mul (hq : q * qi = 1) (i k a : I) (p : Col R q qi I) :
    opL R q qi hq k a (cx R q qi i * p) =
      (if i = k then q else 1) • (cx R q qi i * opL R q qi hq k a p) +
        (if i < k then q - qi else 0) • (cx R q qi k * opL R q qi hq i a p) := by
  change (lift (isQMat_vecOp hq) (cx R q qi i * p) : Module.End R (I → Col R q qi I))
    (Pi.single a 1) k = _
  rw [map_mul, cx, lift_X, Module.End.mul_apply, vecOp_apply]
  rfl

private theorem tri (a b : I) : (a < b ∧ a ≠ b ∧ b ≠ a ∧ ¬b < a) ∨ a = b ∨
    (b < a ∧ a ≠ b ∧ b ≠ a ∧ ¬a < b) := by
  rcases lt_trichotomy a b with h | h | h
  · exact .inl ⟨h, h.ne, h.ne', h.not_gt⟩
  · exact .inr (.inl h)
  · exact .inr (.inr ⟨h, h.ne', h.ne, h.not_gt⟩)

set_option maxHeartbeats 1000000 in
/-- **The operators `L` form a quantum matrix** (the Yang–Baxter equation). -/
theorem isQMat_opL (hq : q * qi = 1) : IsQMat q qi (opL R q qi (I := I) hq) := by
  intro i k j l
  refine LinearMap.ext fun p => ?_
  simp only [LinearMap.add_apply, LinearMap.smul_apply, Module.End.mul_apply]
  revert i k
  refine induction (R := R) (q := q) (qi := qi) (p := fun p => ∀ i k : I,
    (if i = k then q else 1) • opL R q qi hq i j (opL R q qi hq k l p) +
        (if i < k then q - qi else 0) • opL R q qi hq k j (opL R q qi hq i l p) =
      (if j = l then q else 1) • opL R q qi hq k l (opL R q qi hq i j p) +
        (if l < j then q - qi else 0) • opL R q qi hq k j (opL R q qi hq i l p))
    ?_ ?_ ?_ ?_ p
  · intro i k
    have h : ∀ (a b : I) (c : Prop) [Decidable c], opL R q qi hq a b (if c then 1 else 0) =
        if c then (if a = b then 1 else 0) else 0 := fun a b c _ => by
      split_ifs <;> simp_all [opL_one]
    simp only [opL_one, h]
    rcases eq_or_ne i j with rfl | h1 <;> rcases eq_or_ne k l with rfl | h2 <;>
      rcases eq_or_ne k i with rfl | h3 <;> simp_all
  · intro c a h i k
    simp only [map_smul, smul_comm _ c, ← smul_add, h]
  · intro a b h1 h2 i k
    have e1 := h1 i k
    have e2 := h2 i k
    simp only [map_add, smul_add] at e1 e2 ⊢
    linear_combination (norm := module) e1 + e2
  · intro m _ p ih i k
    change _ • opL R q qi hq i j (opL R q qi hq k l (cx R q qi m * p)) +
        _ • opL R q qi hq k j (opL R q qi hq i l (cx R q qi m * p)) =
      _ • opL R q qi hq k l (opL R q qi hq i j (cx R q qi m * p)) +
        _ • opL R q qi hq k j (opL R q qi hq i l (cx R q qi m * p))
    simp only [opL_X_mul, map_add, map_smul]
    generalize (if j = l then q else 1) = μ at ih ⊢
    generalize (if l < j then q - qi else 0) = ν at ih ⊢
    have key := fun (c a b : I) => congrArg (cx R q qi c * ·) (ih a b)
    simp only [mul_add, mul_smul_comm] at key
    linear_combination (norm := skip)
      ((if m = i then q else 1) * (if m = k then q else 1)) • key m i k +
      ((if m = i then q else 1) * (if m < k then q - qi else 0)) • key k i m +
      ((if m < i then q - qi else 0) * (if i = k then q else 1)) • key i m k +
      ((if m < i then q - qi else 0) * (if i < k then q - qi else 0)) • key k m i
    clear key ih
    rcases tri m i with h1 | h1 | h1 <;> rcases tri m k with h2 | h2 | h2 <;>
      rcases tri i k with h3 | h3 | h3 <;>
      first
      | (exfalso; casesm* _ ∧ _ <;> order)
      | (subst_vars
         simp only [*, lt_irrefl, if_true, if_false]
         clear * - hq
         match_scalars <;> grind)

end L

end QMat
