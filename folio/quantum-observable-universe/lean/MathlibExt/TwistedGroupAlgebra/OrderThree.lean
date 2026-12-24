import MathlibExt.TwistedGroupAlgebra.Examples
import MathlibExt.TwistedGroupAlgebra.Onions

/-!
# Hadamard matrices of order two and the cyclic group of order three

A `2 × 2` matrix of signs `((-1)^a, (-1)^b; (-1)^c, (-1)^d)` is a Hadamard matrix iff
`a + b + c + d = 1` in `ℤ/2`. Bordered by ones it is a cochain on `ℤ/3`. Proposition 5.3 of
Albuquerque and Majid says that all these algebras are simple and non-associative. That holds for six
of the eight matrices, but not for the two with `b = c = 1`:

* `orderThree_isSimpleRing`, `orderThree_not_assoc` : unless `b = c = 1` the algebra is simple (over a
  field with `2 ≠ 0`) and not associative;
* `orderThree_exception` : for `b = c = 1` the cochain is a coboundary, so the algebra is associative
  and not simple;
* `orderThree_comm`, `orderThree_altercommutative` : it is commutative for `b = c`, and
  altercommutative for `b ≠ c`.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 5
(arXiv:math/9802116).
-/

set_option autoImplicit false

open UnitCochain

namespace TwistedGroupAlgebra

variable {R : Type*} [CommRing R]

/-- The exponents of the bordered `2 × 2` matrix. -/
def orderThreeExp (a b c d : ZMod 2) (x y : ZMod 3) : ZMod 2 :=
  if x = 0 ∨ y = 0 then 0
  else if x = 1 then (if y = 1 then a else b) else (if y = 1 then c else d)

variable (R) in
/-- The cochain on `ℤ/3` of the matrix `((-1)^a, (-1)^b; (-1)^c, (-1)^d)` bordered by ones. -/
def orderThree (a b c d : ZMod 2) : UnitCochain (Multiplicative (ZMod 3)) R :=
  signCochain R (orderThreeExp a b c d) (fun y => by simp [orderThreeExp])
    (fun x => by simp [orderThreeExp])

/-- The Hadamard condition: the two rows are orthogonal. -/
theorem hadamard_two_iff [Nontrivial R] (h2 : (2 : R) ≠ 0) (a b c d : ZMod 2) :
    (sgn R a * sgn R c + sgn R b * sgn R d : R) = 0 ↔ a + b + c + d = 1 := by
  rcases zmod2_cases a with rfl | rfl <;> rcases zmod2_cases b with rfl | rfl <;>
    rcases zmod2_cases c with rfl | rfl <;> rcases zmod2_cases d with rfl | rfl <;>
    simp [show (1 + 1 : R) = 2 by norm_num, h2, show (1 + 1 : ZMod 2) = 0 by decide,
      show (-1 + -1 : R) = -2 by norm_num]

/-- The generators `x = 1` and `y = 2` of `ℤ/3`. -/
abbrev c3 (i : ZMod 3) : Multiplicative (ZMod 3) := Multiplicative.ofAdd i

theorem orderThree_val (a b c d : ZMod 2) (i j : ZMod 3) :
    orderThree R a b c d (c3 i) (c3 j) = sgn R (orderThreeExp a b c d i j) := rfl

theorem c3_cases (x : Multiplicative (ZMod 3)) : x = 1 ∨ x = c3 1 ∨ x = c3 2 :=
  (by decide : ∀ x : ZMod 3, x = 0 ∨ x = 1 ∨ x = 2) x

theorem orderThree_expand {F : UnitCochain (Multiplicative (ZMod 3)) R}
    (p : TwistedGroupAlgebra F) :
    p = of F 1 (p 1) + of F (c3 1) (p (c3 1)) + of F (c3 2) (p (c3 2)) := by
  ext z
  simp only [add_apply]
  rcases c3_cases z with rfl | rfl | rfl
  · rw [of_self, of_ne (by decide), of_ne (by decide)]; ring
  · rw [of_self, of_ne (by decide), of_ne (by decide)]; ring
  · rw [of_self, of_ne (by decide), of_ne (by decide)]; ring

/-- `(p x) y` is diagonal in the basis. -/
theorem orderThree_mul_mul (a b c d : ZMod 2) (p : TwistedGroupAlgebra (orderThree R a b c d)) :
    p * of _ (c3 1) 1 * of _ (c3 2) 1 =
        of _ 1 (sgn R b * p 1) + of _ (c3 1) (sgn R (a + d) * p (c3 1)) +
          of _ (c3 2) (sgn R c * p (c3 2)) ∧
      p * of _ (c3 2) 1 * of _ (c3 1) 1 =
        of _ 1 (sgn R c * p 1) + of _ (c3 1) (sgn R b * p (c3 1)) +
          of _ (c3 2) (sgn R (a + d) * p (c3 2)) := by
  have v11 : orderThree R a b c d (c3 1) (c3 1) = sgn R a := rfl
  have v12 : orderThree R a b c d (c3 1) (c3 2) = sgn R b := rfl
  have v21 : orderThree R a b c d (c3 2) (c3 1) = sgn R c := rfl
  have v22 : orderThree R a b c d (c3 2) (c3 2) = sgn R d := rfl
  have m11 : c3 1 * c3 1 = c3 2 := by decide
  have m12 : c3 1 * c3 2 = 1 := by decide
  have m21 : c3 2 * c3 1 = 1 := by decide
  have m22 : c3 2 * c3 2 = c3 1 := by decide
  constructor
  · conv_lhs => rw [orderThree_expand p]
    simp only [add_mul, of_mul_of, one_mul, m11, m12, m21, m22, v11, v12, v21, v22, one_left,
      Units.val_one, mul_one, sgn_add, Units.val_mul]
    refine congrArg₂ (· + ·) (congrArg₂ (· + ·) ?_ ?_) ?_ <;> exact congrArg _ (by ring)
  · conv_lhs => rw [orderThree_expand p]
    simp only [add_mul, of_mul_of, one_mul, m11, m12, m21, m22, v11, v12, v21, v22, one_left,
      Units.val_one, mul_one, sgn_add, Units.val_mul]
    refine congrArg₂ (· + ·) (congrArg₂ (· + ·) ?_ ?_) ?_ <;> exact congrArg _ (by ring)

theorem orderThree_const_mem {a b c d : ZMod 2} (hH : a + b + c + d = 1) (hbc : ¬ (b = 1 ∧ c = 1))
    (h2 : IsUnit (2 : R)) (I : TwoSidedIdeal (TwistedGroupAlgebra (orderThree R a b c d)))
    (p : TwistedGroupAlgebra (orderThree R a b c d)) (hp : p ∈ I) : of _ 1 (p 1) ∈ I := by
  obtain ⟨u, hu⟩ := h2
  obtain ⟨e1, e2⟩ := orderThree_mul_mul a b c d p
  have m1 := I.mul_mem_right _ (of _ (c3 2) 1) (I.mul_mem_right _ (of _ (c3 1) 1) hp)
  have m2 := I.mul_mem_right _ (of _ (c3 1) 1) (I.mul_mem_right _ (of _ (c3 2) 1) hp)
  have hp' : of (orderThree R a b c d) 1 (p 1) + of _ (c3 1) (p (c3 1)) + of _ (c3 2) (p (c3 2)) ∈ I :=
    by rw [← orderThree_expand p]; exact hp
  rw [e1] at m1
  rw [e2] at m2
  have key : of (orderThree R a b c d) 1 (2 * p 1) ∈ I := by
    have ad : a + d = 1 + b + c := by
      have z2 : ∀ a b c d : ZMod 2, a + b + c + d = 1 → a + d = 1 + b + c := by decide
      exact z2 a b c d hH
    rw [ad] at m1 m2
    rcases zmod2_cases b with rfl | rfl <;> rcases zmod2_cases c with rfl | rfl
    · convert I.add_mem m1 m2 using 1
      simp only [add_zero, sgn_zero, sgn_one, Units.val_one, Units.val_neg, one_mul, neg_mul, of_neg,
        two_mul, of_add]
      abel
    · convert I.sub_mem hp' m2 using 1
      simp only [add_zero, sgn_zero, sgn_one, Units.val_one, Units.val_neg, one_mul, neg_mul, of_neg,
        two_mul, of_add, show (1 + 1 : ZMod 2) = 0 by decide]
      abel
    · convert I.sub_mem hp' m1 using 1
      simp only [add_zero, sgn_zero, sgn_one, Units.val_one, Units.val_neg, one_mul, neg_mul, of_neg,
        two_mul, of_add, show (1 + 1 : ZMod 2) = 0 by decide]
      abel
    · exact (hbc ⟨rfl, rfl⟩).elim
  have := I.mul_mem_left (of _ 1 ((u⁻¹ : Rˣ) : R)) _ key
  rwa [of_one_mul, smul_of, ← hu, Units.inv_mul_cancel_left] at this

/-- **Albuquerque–Majid, Proposition 5.3, simplicity**, with the hypothesis that the statement needs,
for a Hadamard matrix of order two other than the two with `b = c = 1`, over a commutative ring in
which `2` is invertible: the two-sided ideals of the algebra on `ℤ/3` are the ideals of the ring, and
the algebra is simple if and only if the ring is a field.

Cited result: arxiv-math-9802116v1#proposition:5.3 -/
theorem orderThree_isSimpleRing_iff (h2 : IsUnit (2 : R)) {a b c d : ZMod 2}
    (hH : a + b + c + d = 1) (hbc : ¬ (b = 1 ∧ c = 1)) :
    Function.Bijective (coeffIdeal (orderThree R a b c d)) ∧
      (IsSimpleRing (TwistedGroupAlgebra (orderThree R a b c d)) ↔ IsField R) :=
  isSimpleRing_iff_of_const (orderThree_const_mem hH hbc h2)

/-- **Albuquerque–Majid, Proposition 5.3, non-associativity**, with the same hypothesis.

Cited result: arxiv-math-9802116v1#proposition:5.3 -/
theorem orderThree_not_assoc (h2 : (2 : R) ≠ 0) {a b c d : ZMod 2} (hH : a + b + c + d = 1)
    (hbc : ¬ (b = 1 ∧ c = 1)) :
    ¬ ∀ p q r : TwistedGroupAlgebra (orderThree R a b c d), p * q * r = p * (q * r) := by
  intro h
  have h := assoc_iff.1 h
  have n1 : (-1 : Rˣ) ≠ 1 := fun e => by
    have := congrArg Units.val e
    push_cast at this
    exact h2 (by linear_combination -this)
  have x1 := h (c3 1) (c3 1) (c3 1)
  have x2 := h (c3 1) (c3 1) (c3 2)
  have m11 : c3 1 * c3 1 = c3 2 := by decide
  have m12 : c3 1 * c3 2 = 1 := by decide
  rw [assoc, div_eq_one, m11] at x1 x2
  rw [m12, one_right, mul_one] at x2
  change sgn R a * sgn R c = sgn R a * sgn R b at x1
  change sgn R a * sgn R d = sgn R b at x2
  have x1 := mul_left_cancel x1
  have ad : a + d = 1 + b + c :=
    (by decide : ∀ a b c d : ZMod 2, a + b + c + d = 1 → a + d = 1 + b + c) a b c d hH
  rw [← sgn_add, ad] at x2
  rcases zmod2_cases b with rfl | rfl <;> rcases zmod2_cases c with rfl | rfl
  · simp at x2; exact n1 x2
  · simp at x1; exact n1 x1
  · simp at x1; exact n1 x1.symm
  · exact hbc ⟨rfl, rfl⟩

/-- **The two exceptions to Proposition 5.3.** For the Hadamard matrices `(1, -1; -1, -1)` and
`(-1, -1; -1, 1)` the cochain is a coboundary, so the algebra on `ℤ/3` is associative, and it is not
simple. -/
theorem orderThree_exception [Nontrivial R] {a d : ZMod 2} (hH : a + 1 + 1 + d = 1) :
    (∀ p q r : TwistedGroupAlgebra (orderThree R a 1 1 d), p * q * r = p * (q * r)) ∧
      ¬ IsSimpleRing (TwistedGroupAlgebra (orderThree R a 1 1 d)) := by
  let e : ZMod 3 → ZMod 2 := fun x => if x = 0 then 0 else if x = 1 then d else a
  have key : ∀ (a d : ZMod 2), a + 1 + 1 + d = 1 → ∀ x y : ZMod 3,
      orderThreeExp a 1 1 d x y + (if x + y = 0 then 0 else if x + y = 1 then d else a) =
        (if x = 0 then 0 else if x = 1 then d else a) +
          (if y = 0 then 0 else if y = 1 then d else a) := by decide
  have h : ∀ x y : Multiplicative (ZMod 3),
      orderThree R a 1 1 d x y * sgn R (e (x * y).toAdd) = sgn R (e x.toAdd) * sgn R (e y.toAdd) := by
    intro x y
    change sgn R _ * sgn R _ = _
    rw [← sgn_add, ← sgn_add]
    exact congrArg (sgn R) (key a d hH x.toAdd y.toAdd)
  exact ⟨assoc_of_coboundary (fun x => sgn R (e x.toAdd)) h,
    not_isSimpleRing_of_coboundary (fun x => sgn R (e x.toAdd)) h⟩

/-- The algebra is commutative when `b = c`.

Cited result: arxiv-math-9802116v1#proposition:5.3 -/
theorem orderThree_comm (a b d : ZMod 2) (p q : TwistedGroupAlgebra (orderThree R a b b d)) :
    p * q = q * p := by
  refine comm_iff.2 (fun x y => congrArg (sgn R) ?_) p q
  exact (by decide : ∀ (a b d : ZMod 2) (x y : ZMod 3),
    orderThreeExp a b b d x y = orderThreeExp a b b d y x) a b d x.toAdd y.toAdd

/-- The algebra is altercommutative when `b ≠ c`.

Cited result: arxiv-math-9802116v1#proposition:5.3 -/
theorem orderThree_altercommutative {a b c d : ZMod 2} (hbc : b ≠ c) :
    (orderThree R a b c d).IsAltercommutative := by
  intro x y hx hy hxy
  rw [braid, div_eq_iff_eq_mul, ← sgn_one]
  change sgn R _ = sgn R 1 * sgn R _
  rw [← sgn_add]
  exact congrArg (sgn R) ((by decide : ∀ (a b c d : ZMod 2) (x y : ZMod 3), b ≠ c → x ≠ 0 → y ≠ 0 →
    x ≠ y → orderThreeExp a b c d x y = 1 + orderThreeExp a b c d y x) a b c d x.toAdd y.toAdd hbc
      hx hy hxy)

end TwistedGroupAlgebra
