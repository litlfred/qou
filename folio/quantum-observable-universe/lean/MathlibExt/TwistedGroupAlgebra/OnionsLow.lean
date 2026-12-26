import MathlibExt.TwistedGroupAlgebra.Onions
import Mathlib.Algebra.Quaternion

/-!
# The first four Cayley–Dickson algebras

Over a commutative ring in which `2` is not a zero divisor:

* `onion_norm_mul` : for `n ≤ 3` the Euclidean norm of the `2ⁿ`-onions is multiplicative, and
  `onion_alternative` : they are alternative;
* `onion_four_norm_not_mul` : this fails for the 16-onions, over every nonzero such ring;
* `onionTwoEquivQuaternion` : the algebra for `n = 2` is Hamilton's quaternion algebra `ℍ[R]`.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, sections 3 and 4
(arXiv:math/9802116).
-/

set_option autoImplicit false

open UnitCochain

namespace TwistedGroupAlgebra

variable {R : Type*} [CommRing R]

/-- Condition (ii) of Proposition 3.7 for a cochain `(-1)^f`. -/
theorem sgn_criterion (a b c d : ZMod 2) (h : a + b + (c + d) = 1) :
    (sgn R a * sgn R b + sgn R c * sgn R d : R) = 0 := by
  have : sgn R a * sgn R b = -(sgn R c * sgn R d) := by
    rw [← sgn_add, ← sgn_add]
    have e : a + b = 1 + (c + d) := by
      rw [← h, add_assoc, add_self_eq_zero' (c + d), add_zero]
    rw [e, sgn_add, sgn_one, neg_one_mul]
  have := congrArg Units.val this
  push_cast at this
  rw [this]; ring
where
  add_self_eq_zero' : ∀ a : ZMod 2, a + a = 0 := by decide

theorem onionExp_criterion_one : ∀ x y z : Fin 1 → ZMod 2, x ≠ y →
    onionExp 1 x (x + z) + onionExp 1 y (y + z) + (onionExp 1 x (y + z) + onionExp 1 y (x + z)) = 1 :=
  by decide +kernel

theorem onionExp_criterion_two : ∀ x y z : Fin 2 → ZMod 2, x ≠ y →
    onionExp 2 x (x + z) + onionExp 2 y (y + z) + (onionExp 2 x (y + z) + onionExp 2 y (x + z)) = 1 :=
  by decide +kernel

theorem onionExp_criterion_three : ∀ x y z : Fin 3 → ZMod 2, x ≠ y →
    onionExp 3 x (x + z) + onionExp 3 y (y + z) + (onionExp 3 x (y + z) + onionExp 3 y (x + z)) = 1 :=
  by decide +kernel

/-- For `n ≤ 3`, that is for the base ring, the complex numbers, the quaternions and the octonions,
the Euclidean norm is multiplicative. -/
theorem onion_norm_mul (h2 : ∀ r : R, 2 * r = 0 → r = 0) {n : ℕ} (hn : n ≤ 3) (a b : Onion R n) :
    normForm _ (fun _ => 1) (a * b) = normForm _ (fun _ => 1) a * normForm _ (fun _ => 1) b := by
  refine (euclidean_mul_iff h2 onion_sq).2
    ⟨(onionCochain_standard n).2.1, fun x y z hxy => sgn_criterion _ _ _ _ ?_⟩ a b
  obtain rfl | rfl | rfl | rfl : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 := by omega
  · exact (hxy (Subsingleton.elim x y)).elim
  · exact onionExp_criterion_one x y z hxy
  · exact onionExp_criterion_two x y z hxy
  · exact onionExp_criterion_three x y z hxy

/-- For `n ≤ 3` the `2ⁿ`-onions are alternative. -/
theorem onion_alternative (h2 : ∀ r : R, 2 * r = 0 → r = 0) {n : ℕ} (hn : n ≤ 3) :
    (∀ a b : Onion R n, a * a * b = a * (a * b)) ∧ ∀ a b : Onion R n, a * b * b = a * (b * b) :=
  (alternative_of_euclidean h2 onion_sq (onion_norm_mul h2 hn)).2

theorem onionCochain_eq_one {n : ℕ} (x z w : Fin n → ZMod 2) (h : onionExp n x (z + w) = 0) :
    onionCochain R n (Multiplicative.ofAdd x)
      (Multiplicative.ofAdd z * Multiplicative.ofAdd w) = 1 :=
  (congrArg (sgn R) h).trans sgn_zero

/-- The Euclidean norm of the 16-onions is not multiplicative. -/
theorem onion_four_norm_not_mul [Nontrivial R] (h2 : ∀ r : R, 2 * r = 0 → r = 0) :
    ¬ ∀ a b : Onion R 4,
      normForm _ (fun _ => 1) (a * b) = normForm _ (fun _ => 1) a * normForm _ (fun _ => 1) b := by
  intro h
  have := ((euclidean_mul_iff h2 onion_sq).1 h).2 (Multiplicative.ofAdd ![0, 0, 1, 0])
    (Multiplicative.ofAdd ![0, 1, 0, 1]) (Multiplicative.ofAdd ![1, 0, 0, 1]) (by decide)
  rw [onionCochain_eq_one _ _ _ (by decide +kernel), onionCochain_eq_one _ _ _ (by decide +kernel),
    onionCochain_eq_one _ _ _ (by decide +kernel), onionCochain_eq_one _ _ _ (by decide +kernel),
    Units.val_one] at this
  exact one_ne_zero (h2 1 (by linear_combination this))

/-- The four elements of `(ℤ/2)²`. -/
abbrev kleinElt (i j : ZMod 2) : Multiplicative (Fin 2 → ZMod 2) := Multiplicative.ofAdd ![i, j]

theorem kleinElt_cases (x : Multiplicative (Fin 2 → ZMod 2)) :
    x = kleinElt 0 0 ∨ x = kleinElt 1 0 ∨ x = kleinElt 0 1 ∨ x = kleinElt 1 1 :=
  (by decide : ∀ x : Fin 2 → ZMod 2,
    x = ![0, 0] ∨ x = ![1, 0] ∨ x = ![0, 1] ∨ x = ![1, 1]) x

/-- The additive map underlying `onionTwoEquivQuaternion`. -/
def onionTwoToQuaternion : Onion R 2 →+ Quaternion R where
  toFun a := ⟨a (kleinElt 0 0), a (kleinElt 1 0), a (kleinElt 0 1), -a (kleinElt 1 1)⟩
  map_zero' := by ext <;> simp
  map_add' a b := by ext <;> simp [add_comm]

theorem onionTwoToQuaternion_00 (r : R) :
    onionTwoToQuaternion (of (onionCochain R 2) (kleinElt 0 0) r) = ⟨r, 0, 0, 0⟩ := by
  change (QuaternionAlgebra.mk (of _ _ r _) (of _ _ r _) (of _ _ r _) (-of _ _ r _) : Quaternion R) = _
  rw [of_self, of_ne (by decide), of_ne (by decide), of_ne (by decide)]; simp

theorem onionTwoToQuaternion_10 (r : R) :
    onionTwoToQuaternion (of (onionCochain R 2) (kleinElt 1 0) r) = ⟨0, r, 0, 0⟩ := by
  change (QuaternionAlgebra.mk (of _ _ r _) (of _ _ r _) (of _ _ r _) (-of _ _ r _) : Quaternion R) = _
  rw [of_ne (by decide), of_self, of_ne (by decide), of_ne (by decide)]; simp

theorem onionTwoToQuaternion_01 (r : R) :
    onionTwoToQuaternion (of (onionCochain R 2) (kleinElt 0 1) r) = ⟨0, 0, r, 0⟩ := by
  change (QuaternionAlgebra.mk (of _ _ r _) (of _ _ r _) (of _ _ r _) (-of _ _ r _) : Quaternion R) = _
  rw [of_ne (by decide), of_ne (by decide), of_self, of_ne (by decide)]; simp

theorem onionTwoToQuaternion_11 (r : R) :
    onionTwoToQuaternion (of (onionCochain R 2) (kleinElt 1 1) r) = ⟨0, 0, 0, -r⟩ := by
  change (QuaternionAlgebra.mk (of _ _ r _) (of _ _ r _) (of _ _ r _) (-of _ _ r _) : Quaternion R) = _
  rw [of_ne (by decide), of_ne (by decide), of_ne (by decide), of_self]

theorem onionTwoToQuaternion_mul (a b : Onion R 2) :
    onionTwoToQuaternion (a * b) = onionTwoToQuaternion a * onionTwoToQuaternion b := by
  have F0 : ∀ x y, onionExp 2 x y = 0 →
      onionCochain R 2 (Multiplicative.ofAdd x) (Multiplicative.ofAdd y) = 1 := fun x y h =>
    (congrArg (sgn R) h).trans sgn_zero
  have F1 : ∀ x y, onionExp 2 x y = 1 →
      onionCochain R 2 (Multiplicative.ofAdd x) (Multiplicative.ofAdd y) = -1 := fun x y h =>
    (congrArg (sgn R) h).trans sgn_one
  induction a using induction_linear with
  | zero => simp
  | add a c ha hc => rw [add_mul, map_add, map_add, ha, hc, add_mul]
  | of x r =>
  induction b using induction_linear with
  | zero => simp
  | add a c ha hc => rw [mul_add, map_add, map_add, ha, hc, mul_add]
  | of y t =>
  rw [of_mul_of]
  obtain rfl | rfl | rfl | rfl := kleinElt_cases x <;>
    obtain rfl | rfl | rfl | rfl := kleinElt_cases y
  · rw [show kleinElt 0 0 * kleinElt 0 0 = kleinElt 0 0 by decide, F0 _ _ (by decide),
      onionTwoToQuaternion_00, onionTwoToQuaternion_00, onionTwoToQuaternion_00]
    ext <;> simp
  · rw [show kleinElt 0 0 * kleinElt 1 0 = kleinElt 1 0 by decide, F0 _ _ (by decide),
      onionTwoToQuaternion_00, onionTwoToQuaternion_10, onionTwoToQuaternion_10]
    ext <;> simp
  · rw [show kleinElt 0 0 * kleinElt 0 1 = kleinElt 0 1 by decide, F0 _ _ (by decide),
      onionTwoToQuaternion_00, onionTwoToQuaternion_01, onionTwoToQuaternion_01]
    ext <;> simp
  · rw [show kleinElt 0 0 * kleinElt 1 1 = kleinElt 1 1 by decide, F0 _ _ (by decide),
      onionTwoToQuaternion_00, onionTwoToQuaternion_11, onionTwoToQuaternion_11]
    ext <;> simp
  · rw [show kleinElt 1 0 * kleinElt 0 0 = kleinElt 1 0 by decide, F0 _ _ (by decide),
      onionTwoToQuaternion_10, onionTwoToQuaternion_00, onionTwoToQuaternion_10]
    ext <;> simp
  · rw [show kleinElt 1 0 * kleinElt 1 0 = kleinElt 0 0 by decide, F1 _ _ (by decide),
      onionTwoToQuaternion_10, onionTwoToQuaternion_10, onionTwoToQuaternion_00]
    ext <;> simp
  · rw [show kleinElt 1 0 * kleinElt 0 1 = kleinElt 1 1 by decide, F1 _ _ (by decide),
      onionTwoToQuaternion_10, onionTwoToQuaternion_01, onionTwoToQuaternion_11]
    ext <;> simp
  · rw [show kleinElt 1 0 * kleinElt 1 1 = kleinElt 0 1 by decide, F0 _ _ (by decide),
      onionTwoToQuaternion_10, onionTwoToQuaternion_11, onionTwoToQuaternion_01]
    ext <;> simp
  · rw [show kleinElt 0 1 * kleinElt 0 0 = kleinElt 0 1 by decide, F0 _ _ (by decide),
      onionTwoToQuaternion_01, onionTwoToQuaternion_00, onionTwoToQuaternion_01]
    ext <;> simp
  · rw [show kleinElt 0 1 * kleinElt 1 0 = kleinElt 1 1 by decide, F0 _ _ (by decide),
      onionTwoToQuaternion_01, onionTwoToQuaternion_10, onionTwoToQuaternion_11]
    ext <;> simp
  · rw [show kleinElt 0 1 * kleinElt 0 1 = kleinElt 0 0 by decide, F1 _ _ (by decide),
      onionTwoToQuaternion_01, onionTwoToQuaternion_01, onionTwoToQuaternion_00]
    ext <;> simp
  · rw [show kleinElt 0 1 * kleinElt 1 1 = kleinElt 1 0 by decide, F1 _ _ (by decide),
      onionTwoToQuaternion_01, onionTwoToQuaternion_11, onionTwoToQuaternion_10]
    ext <;> simp
  · rw [show kleinElt 1 1 * kleinElt 0 0 = kleinElt 1 1 by decide, F0 _ _ (by decide),
      onionTwoToQuaternion_11, onionTwoToQuaternion_00, onionTwoToQuaternion_11]
    ext <;> simp
  · rw [show kleinElt 1 1 * kleinElt 1 0 = kleinElt 0 1 by decide, F1 _ _ (by decide),
      onionTwoToQuaternion_11, onionTwoToQuaternion_10, onionTwoToQuaternion_01]
    ext <;> simp
  · rw [show kleinElt 1 1 * kleinElt 0 1 = kleinElt 1 0 by decide, F0 _ _ (by decide),
      onionTwoToQuaternion_11, onionTwoToQuaternion_01, onionTwoToQuaternion_10]
    ext <;> simp
  · rw [show kleinElt 1 1 * kleinElt 1 1 = kleinElt 0 0 by decide, F1 _ _ (by decide),
      onionTwoToQuaternion_11, onionTwoToQuaternion_11, onionTwoToQuaternion_00]
    ext <;> simp

/-- **Albuquerque–Majid, Proposition 4.4 (ii).** The algebra for `n = 2` is the quaternion algebra
`ℍ[R]`, over any commutative ring: the basis elements `(0,0), (1,0), (0,1), (1,1)` are
`1, i, j, -k`.

Cited result: arxiv-math-9802116v1#proposition:4.4 -/
noncomputable def onionTwoEquivQuaternion : Onion R 2 ≃+* Quaternion R where
  toFun := onionTwoToQuaternion
  invFun q := of _ (kleinElt 0 0) q.re + of _ (kleinElt 1 0) q.imI + of _ (kleinElt 0 1) q.imJ +
    of _ (kleinElt 1 1) (-q.imK)
  left_inv a := by
    ext x
    obtain rfl | rfl | rfl | rfl := kleinElt_cases x <;>
      simp only [add_apply, onionTwoToQuaternion, AddMonoidHom.coe_mk, ZeroHom.coe_mk, neg_neg,
        of_self]
    · rw [of_ne (by decide), of_ne (by decide), of_ne (by decide)]; simp
    · rw [of_ne (by decide), of_ne (by decide), of_ne (by decide)]; simp
    · rw [of_ne (by decide), of_ne (by decide), of_ne (by decide)]; simp
    · rw [of_ne (by decide), of_ne (by decide), of_ne (by decide)]; simp
  right_inv q := by
    rw [map_add, map_add, map_add, onionTwoToQuaternion_00, onionTwoToQuaternion_10,
      onionTwoToQuaternion_01, onionTwoToQuaternion_11]
    ext <;> simp
  map_mul' := onionTwoToQuaternion_mul
  map_add' := map_add _

end TwistedGroupAlgebra
