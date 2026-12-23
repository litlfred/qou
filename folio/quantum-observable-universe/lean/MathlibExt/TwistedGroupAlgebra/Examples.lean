import MathlibExt.TwistedGroupAlgebra.Simple
import MathlibExt.TwistedGroupAlgebra.Alternative
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic

/-!
# Further twisted group algebras

The examples of section 5 of Albuquerque and Majid, over a commutative base ring `R` and for the
largest class of groups for which the argument works.

* `not_isSimpleRing_of_coboundary`, `assoc_comm_of_coboundary` : if `F` is a coboundary, `R_F[G]` is
  associative and not simple. The symmetric `4 × 4` Hadamard matrix is of this kind
  (Proposition 5.1);
* `skew_isSimpleRing`, `paley_isSimpleRing` : the skew-symmetric (Paley) Hadamard matrices
  (Proposition 5.2);
* `diagSign_isSimpleRing`, `diagSign_not_assoc` : `F(x, x) = -1` for `x ≠ 1` and `F = 1` otherwise,
  for any group with an element `y` such that `y² ≠ 1` and `y³ ≠ 1` (Propositions 5.4 and 5.5).

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 5
(arXiv:math/9802116).
-/

set_option autoImplicit false

namespace TwistedGroupAlgebra

variable {G R : Type*} [CommRing R]

/-! ### Coboundaries -/

section Coboundary
variable [Group G] {F : UnitCochain G R}

/-- If `F(x, y) = s(x) s(y) / s(xy)`, the map `x ↦ s(x)` extends to a ring homomorphism to `R`. -/
noncomputable def coboundaryAug (s : G → Rˣ) (h : ∀ x y, F x y * s (x * y) = s x * s y) :
    TwistedGroupAlgebra F →ₙ+* R where
  toFun a := Finsupp.sum (α := G) (M := R) a fun x r => r * s x
  map_zero' := Finsupp.sum_zero_index
  map_add' a b := Finsupp.sum_add_index' (fun x => by simp) (fun x r t => add_mul r t _)
  map_mul' a b := by
    let f : TwistedGroupAlgebra F →+ R := Finsupp.liftAddHom (α := G) (M := R) (N := R) fun x =>
      { toFun := fun r => r * s x, map_zero' := zero_mul _, map_add' := fun r t => add_mul r t _ }
    have f_of : ∀ x r, f (of F x r) = r * s x := fun x r => Finsupp.liftAddHom_apply_single _ _ _
    change f (a * b) = f a * f b
    induction a using induction_linear with
    | zero => simp
    | add a c ha hc => rw [add_mul, map_add, map_add, ha, hc, add_mul]
    | of x r =>
    induction b using induction_linear with
    | zero => simp
    | add a c ha hc => rw [mul_add, map_add, map_add, ha, hc, mul_add]
    | of y t =>
      rw [of_mul_of, f_of, f_of, f_of]
      have := congrArg Units.val (h x y)
      push_cast at this
      linear_combination r * t * this

theorem coboundaryAug_of (s : G → Rˣ) (h : ∀ x y, F x y * s (x * y) = s x * s y) (x : G) (r : R) :
    coboundaryAug s h (of F x r) = r * s x :=
  Finsupp.sum_single_index (h := fun x (r : R) => r * (s x : R)) (zero_mul _)

/-- If `F` is a coboundary, `R_F[G]` is associative. -/
theorem assoc_of_coboundary (s : G → Rˣ) (h : ∀ x y, F x y * s (x * y) = s x * s y)
    (a b c : TwistedGroupAlgebra F) : a * b * c = a * (b * c) := by
  refine assoc_iff.2 (fun x y z => ?_) a b c
  rw [UnitCochain.assoc, div_eq_one]
  apply mul_right_cancel (b := s (x * y) * s (y * z) * s (x * y * z))
  have h1 := h x y
  have h2 := h (x * y) z
  have h3 := h y z
  have h4 := h x (y * z)
  rw [← mul_assoc] at h4
  calc _ = (F x y * s (x * y)) * (F (x * y) z * s (x * y * z)) * s (y * z) := by ac_rfl
    _ = s (x * y) * ((s y * s z) * (s x * s (y * z))) := by rw [h1, h2]; ac_rfl
    _ = s (x * y) * ((F y z * s (y * z)) * (F x (y * z) * s (x * y * z))) := by rw [h3, h4]
    _ = _ := by ac_rfl

/-- If `F` is a coboundary on a nontrivial group, `R_F[G]` is not simple. -/
theorem not_isSimpleRing_of_coboundary [Nontrivial R] [Nontrivial G] (s : G → Rˣ)
    (h : ∀ x y, F x y * s (x * y) = s x * s y) : ¬ IsSimpleRing (TwistedGroupAlgebra F) := by
  intro hs
  obtain ⟨x, hx⟩ := exists_ne (1 : G)
  have key : TwoSidedIdeal.ker (coboundaryAug s h) = ⊥ ∨ TwoSidedIdeal.ker (coboundaryAug s h) = ⊤ :=
    hs.simple.eq_bot_or_eq_top _
  rcases key with e | e
  · have m : of F 1 ((s x : Rˣ) : R) - of F x ((s 1 : Rˣ) : R) ∈
        TwoSidedIdeal.ker (coboundaryAug s h) := by
      rw [TwoSidedIdeal.mem_ker, map_sub, coboundaryAug_of, coboundaryAug_of]; ring
    rw [e, TwoSidedIdeal.mem_bot] at m
    have := congrArg (fun a => a x) m
    simp only [sub_apply, of_self, of_ne hx, zero_sub, zero_apply, neg_eq_zero] at this
    exact (s 1).ne_zero this
  · have m : of F 1 1 ∈ TwoSidedIdeal.ker (coboundaryAug s h) := by rw [e]; trivial
    rw [TwoSidedIdeal.mem_ker, coboundaryAug_of, one_mul] at m
    exact (s 1).ne_zero m

end Coboundary

/-- The cochain on `(ℤ/2)²` of the symmetric Hadamard matrix of order four with `F(x, x) = 1`, and
`F(x, y) = -1` for distinct `x, y ≠ 1`. The formula makes sense for every group. -/
def offDiagSign (G R : Type*) [MulOneClass G] [DecidableEq G] [CommRing R] : UnitCochain G R where
  toFun x y := if x = 1 ∨ y = 1 ∨ x = y then 1 else -1
  one_left' y := by simp
  one_right' x := by simp

/-- **Albuquerque–Majid, Proposition 5.1.** On `(ℤ/2)²` the symmetric Hadamard matrix of order four
gives a commutative and associative algebra which is not simple, over every nonzero commutative
ring. The reason is that this cochain is the coboundary of `s(1) = 1`, `s(x) = -1` for `x ≠ 1`.

Cited result: arxiv-math-9802116v1#proposition:5.1 -/
theorem hadamardFour [Nontrivial R] :
    let F := offDiagSign (Multiplicative (Fin 2 → ZMod 2)) R
    (∀ a b c : TwistedGroupAlgebra F, a * b * c = a * (b * c)) ∧
      (∀ a b : TwistedGroupAlgebra F, a * b = b * a) ∧ ¬ IsSimpleRing (TwistedGroupAlgebra F) := by
  intro F
  let s : Multiplicative (Fin 2 → ZMod 2) → Rˣ := fun x => if x = 1 then 1 else -1
  have h : ∀ x y, F x y * s (x * y) = s x * s y := by
    have dec : ∀ x y : Multiplicative (Fin 2 → ZMod 2),
        (x = 1) ∨ (y = 1) ∨ (x = y ∧ x * y = 1 ∧ x ≠ 1 ∧ y ≠ 1) ∨
          (x ≠ y ∧ x * y ≠ 1 ∧ x ≠ 1 ∧ y ≠ 1) :=
      (by decide : ∀ x y : Fin 2 → ZMod 2,
        (x = 0) ∨ (y = 0) ∨ (x = y ∧ x + y = 0 ∧ x ≠ 0 ∧ y ≠ 0) ∨
          (x ≠ y ∧ x + y ≠ 0 ∧ x ≠ 0 ∧ y ≠ 0))
    intro x y
    rcases dec x y with rfl | rfl | ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩
    · simp [F, s]
    · simp [F, s]
    · subst h1
      simp [F, offDiagSign, s, h2, h4]
    · simp [F, offDiagSign, s, h1, h2, h3, h4]
  refine ⟨assoc_of_coboundary s h, comm_iff.2 fun x y => ?_, not_isSimpleRing_of_coboundary s h⟩
  simp only [F, offDiagSign, eq_comm (a := x) (b := y)]
  congr 1
  exact propext ⟨by tauto, by tauto⟩

/-! ### Skew-symmetric Hadamard matrices -/

section Skew
variable [CommGroup G] {F : UnitCochain G R}

theorem not_comm_of_isAltercommutative (hF : F.IsAltercommutative) (h2 : (2 : R) ≠ 0)
    {x y : G} (hx : x ≠ 1) (hy : y ≠ 1) (hxy : x ≠ y) :
    ¬ ∀ a b : TwistedGroupAlgebra F, a * b = b * a := by
  intro h
  have h1 := F.isAltercommutative_iff.1 hF x y hx hy hxy
  rw [comm_iff.1 h x y] at h1
  apply h2
  have h3 : (2 : R) * F y x = 0 := by linear_combination h1
  exact (Units.mul_left_eq_zero (F y x)).1 h3

end Skew

/-- The sign `1` on squares and `-1` on non-squares of a ring. -/
def squareSign (K R : Type*) [CommRing K] [DecidablePred (IsSquare : K → Prop)] [CommRing R]
    (a : K) : Rˣ :=
  if IsSquare a then 1 else -1

/-- In a finite field with `q ≡ 3 (mod 4)` elements, exactly one of `a`, `-a` is a square, for
`a ≠ 0`. -/
theorem isSquare_neg_iff_of_card {K : Type*} [CommRing K] [DecidableEq K] [Fintype K] (hK : IsField K)
    (hq : Fintype.card K % 4 = 3) (a : K) (ha : a ≠ 0) : IsSquare (-a) ↔ ¬ IsSquare a := by
  letI := hK.toField
  have hc : ringChar K ≠ 2 := fun h => by
    have := FiniteField.even_card_iff_char_two.1 h
    omega
  have h1 : quadraticChar K (-1) = -1 := by
    rw [quadraticChar_neg_one_iff_not_isSquare, FiniteField.isSquare_neg_one_iff]
    simp [hq]
  have h2 : quadraticChar K (-a) = -quadraticChar K a := by
    rw [← neg_one_mul a, map_mul, h1, neg_one_mul]
  rw [← quadraticChar_neg_one_iff_not_isSquare, ← quadraticChar_one_iff_isSquare (neg_ne_zero.2 ha),
    h2, neg_eq_iff_eq_neg]

/-- In an ordered commutative ring in which nonnegative elements are squares, for example the real
numbers, exactly one of `a`, `-a` is a square, for `a ≠ 0`. -/
theorem isSquare_neg_iff_of_order {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (hK : ∀ a : K, 0 ≤ a → IsSquare a) (a : K) (ha : a ≠ 0) : IsSquare (-a) ↔ ¬ IsSquare a := by
  constructor
  · intro h h'
    exact ha (le_antisymm (neg_nonneg.1 h.nonneg) h'.nonneg)
  · intro h
    exact hK _ (neg_nonneg.2 (le_of_not_ge fun h' => h (hK a h')))

theorem squareSign_neg {K : Type*} [CommRing K] [DecidablePred (IsSquare : K → Prop)]
    (hK : ∀ a : K, a ≠ 0 → (IsSquare (-a) ↔ ¬ IsSquare a)) {a : K} (ha : a ≠ 0) :
    squareSign K R (-a) = -squareSign K R a := by
  unfold squareSign
  by_cases h : IsSquare a
  · rw [if_neg (fun h' => (hK a ha).1 h' h), if_pos h]
  · rw [if_pos ((hK a ha).2 h), if_neg h, neg_neg]

/-- The Paley cochain. Let the elements of `G` other than `1` be labelled by a commutative ring `K`
through `e`, in the source a finite field. Then `F(x, x) = -1` and `F(x, y) = -χ(e(x) - e(y))` for distinct `x, y ≠ 1`, where `χ`
is the quadratic character of `K`. -/
def paleyCochain {G K : Type*} (R : Type*) [MulOneClass G] [DecidableEq G] [CommRing K]
    [DecidablePred (IsSquare : K → Prop)] [CommRing R]
    (e : G → K) : UnitCochain G R where
  toFun x y :=
    if x = 1 ∨ y = 1 then 1 else if x = y then -1 else -squareSign K R (e x - e y)
  one_left' y := by simp
  one_right' x := by simp

/-- **Albuquerque–Majid, Proposition 5.2.** Let `K` be a commutative ring in which exactly one of
`a`, `-a` is a square for `a ≠ 0`: a finite field with `q ≡ 3 (mod 4)` elements
(`isSquare_neg_iff_of_card`), as in the source, or the real numbers (`isSquare_neg_iff_of_order`).
Let the elements of `G` other than `1` be labelled by `K`, injectively. The Paley cochain is
altercommutative with `F(x, x) = -1` for `x ≠ 1`.

Cited result: arxiv-math-9802116v1#proposition:5.2 -/
theorem paley_isAltercommutative [DecidableEq G] {K : Type*} [CommGroup G] [CommRing K]
    [DecidablePred (IsSquare : K → Prop)] (hK : ∀ a : K, a ≠ 0 → (IsSquare (-a) ↔ ¬ IsSquare a))
    (e : G → K) (he : ∀ x y, x ≠ 1 → y ≠ 1 → e x = e y → x = y) :
    (paleyCochain R e).IsAltercommutative ∧ ∀ x, x ≠ 1 → paleyCochain R e x x = -1 := by
  refine ⟨fun x y hx hy hxy => ?_, fun x hx => by simp [paleyCochain, hx]⟩
  rw [UnitCochain.braid, div_eq_iff_eq_mul]
  have hne : e x - e y ≠ 0 := fun h => hxy (he x y hx hy (sub_eq_zero.1 h))
  simp only [paleyCochain, hx, hy, hxy, hxy.symm, or_self, if_false]
  rw [← neg_sub (e x) (e y), squareSign_neg hK hne]
  simp

/-- **Albuquerque–Majid, Proposition 5.2**, over a commutative ring in which `2` and `|G| - 2` are
invertible: the two-sided ideals of the Paley algebra are the ideals of the ring, and it is simple if
and only if the ring is a field. It is not commutative as soon as `G` has two distinct elements other
than `1`. The paper does not mention the hypothesis `|G| ≠ 2` in the field, which its proof uses.

Cited result: arxiv-math-9802116v1#proposition:5.2 -/
theorem paley_isSimpleRing_iff [DecidableEq G] [Nontrivial R] {K : Type*} [CommGroup G] [CommRing K]
    [DecidablePred (IsSquare : K → Prop)] (hK : ∀ a : K, a ≠ 0 → (IsSquare (-a) ↔ ¬ IsSquare a))
    (e : G → K) (he : ∀ x y, x ≠ 1 → y ≠ 1 → e x = e y → x = y) (sq : ∀ x : G, x * x = 1)
    (h2 : IsUnit (2 : R)) (hG : IsUnit ((Nat.card G : R) - 2))
    {x y : G} (hx : x ≠ 1) (hy : y ≠ 1) (hxy : x ≠ y) :
    Function.Bijective (coeffIdeal (paleyCochain R e)) ∧
      (IsSimpleRing (TwistedGroupAlgebra (paleyCochain R e)) ↔ IsField R) ∧
      ¬ ∀ a b : TwistedGroupAlgebra (paleyCochain R e), a * b = b * a := by
  obtain ⟨hF, -⟩ := paley_isAltercommutative (R := R) hK e he
  obtain ⟨h3, h4⟩ := isSimpleRing_iff_of_isStrongInvolution (fun x => if x = 1 then 1 else -1)
    (isStrongInvolution_diag_of _ sq (if_pos rfl) (fun x hx => if_neg hx) hF) h2 hG
  exact ⟨h3, h4, not_comm_of_isAltercommutative hF h2.ne_zero hx hy hxy⟩

/-! ### The sign on the diagonal -/

/-- The cochain with `F(x, x) = -1` for `x ≠ 1` and `F(x, y) = 1` otherwise. -/
def diagSign (G R : Type*) [MulOneClass G] [DecidableEq G] [CommRing R] : UnitCochain G R where
  toFun x y := if x = y ∧ x ≠ 1 then -1 else 1
  one_left' y := by simp
  one_right' x := by
    rw [if_neg]
    rintro ⟨h, h'⟩
    exact h' h

section DiagSign
variable [Group G] [DecidableEq G]

theorem diagSign_self {x : G} (hx : x ≠ 1) : diagSign G R x x = -1 := if_pos ⟨rfl, hx⟩

theorem diagSign_ne {x y : G} (h : x ≠ y) : diagSign G R x y = 1 := if_neg fun e => h e.1

/-- Left multiplication by `x ≠ 1`, compared with the untwisted one. -/
theorem of_mul_diagSign (x z : G) (hx : x ≠ 1) (a : TwistedGroupAlgebra (diagSign G R)) :
    (of (diagSign G R) x 1 * a) z = if z = x * x then -a x else a (x⁻¹ * z) := by
  rw [of_mul_apply, one_mul]
  split_ifs with h
  · rw [h, inv_mul_cancel_left, diagSign_self hx]; simp
  · rw [diagSign_ne fun e => h (by rw [eq_inv_mul_iff_mul_eq] at e; exact e.symm)]; simp

/-- Let `y² ≠ 1` and `y³ ≠ 1`. If `2` is a unit, every two-sided ideal contains the constant term of
each of its members. -/
theorem diagSign_const_mem {y : G} (h2 : IsUnit (2 : R)) (hy2 : y * y ≠ 1) (hy3 : y * y * y ≠ 1)
    (I : TwoSidedIdeal (TwistedGroupAlgebra (diagSign G R)))
    (a : TwistedGroupAlgebra (diagSign G R)) (ha : a ∈ I) : of (diagSign G R) 1 (a 1) ∈ I := by
  obtain ⟨u, hu⟩ := h2
  have hy : y ≠ 1 := by rintro rfl; exact hy2 (mul_one 1)
  -- first extract the coefficient at `w = (y³)⁻²`
  have step : ∀ b ∈ I, of (diagSign G R) ((y * y * y)⁻¹ * (y * y * y)⁻¹)
      (2 * b ((y * y * y)⁻¹ * (y * y * y)⁻¹)) ∈ I := by
    intro b hb
    set v := (y * y * y)⁻¹ with hv
    have hv1 : v ≠ 1 := inv_ne_one.2 hy3
    have m := I.sub_mem hb (I.mul_mem_left (of (diagSign G R) v 1) _ (I.mul_mem_left (of (diagSign G R) (y * y) 1) _
      (I.mul_mem_left (of (diagSign G R) y 1) _ hb)))
    convert m using 1
    ext z
    rw [sub_apply, of_mul_diagSign _ _ hv1]
    -- the double product by `y` and `y²` is the untwisted product by `y³`
    have dbl : ∀ t, (of (diagSign G R) (y * y) 1 * (of (diagSign G R) y 1 * b)) t = b (v * t) := by
      intro t
      rw [of_mul_diagSign _ _ hy2, of_mul_diagSign _ _ hy, of_mul_diagSign _ _ hy, if_pos rfl]
      split_ifs with h h'
      · rw [neg_neg, h, hv]; congr 1; group
      · exfalso
        apply h
        rw [inv_mul_eq_iff_eq_mul] at h'
        exact h'
      · rw [hv]; congr 1; group
    rw [dbl, dbl]
    split_ifs with h
    · rw [h, of_self]; ring
    · rw [of_ne h, mul_inv_cancel_left, sub_self]
  -- then shift
  set w := (y * y * y)⁻¹ * (y * y * y)⁻¹ with hw
  have m := step _ (I.mul_mem_left (of (diagSign G R) w 1) a ha)
  have e : (of (diagSign G R) w 1 * a) w = a 1 := by
    rw [of_mul_apply, inv_mul_cancel, UnitCochain.one_right]; simp
  rw [e] at m
  have m2 := I.mul_mem_left
    (of (diagSign G R) w⁻¹ (((diagSign G R w⁻¹ w)⁻¹ : Rˣ) * ((u⁻¹ : Rˣ) : R))) _ m
  convert m2 using 1
  rw [of_mul_of, inv_mul_cancel]
  congr 1
  have e1 : (diagSign G R w⁻¹ w : R) * ((diagSign G R w⁻¹ w)⁻¹ : Rˣ) = 1 := Units.mul_inv _
  have e2 : (2 : R) * ((u⁻¹ : Rˣ) : R) = 1 := by rw [← hu]; exact Units.mul_inv _
  linear_combination -(2 * ((u⁻¹ : Rˣ) : R) * a 1) * e1 - a 1 * e2

/-- **Albuquerque–Majid, Propositions 5.4 and 5.5, simplicity.** Let `G` have an element with
`y² ≠ 1` and `y³ ≠ 1`, for example `G = ℤ/n` with `n ≥ 4`, and let `2` be invertible in the
commutative ring `R`. The two-sided ideals of the algebra of the cochain `F(x, x) = -1` for `x ≠ 1`,
`F = 1` otherwise, are the ideals of `R`, and the algebra is simple if and only if `R` is a field.

Cited result: arxiv-math-9802116v1#proposition:5.5 -/
theorem diagSign_isSimpleRing_iff (h2 : IsUnit (2 : R)) {y : G} (hy2 : y * y ≠ 1)
    (hy3 : y * y * y ≠ 1) : Function.Bijective (coeffIdeal (diagSign G R)) ∧
      (IsSimpleRing (TwistedGroupAlgebra (diagSign G R)) ↔ IsField R) :=
  isSimpleRing_iff_of_const (diagSign_const_mem h2 hy2 hy3)

/-- **Albuquerque–Majid, Propositions 5.4 and 5.5, non-associativity.**

Cited result: arxiv-math-9802116v1#proposition:5.5 -/
theorem diagSign_not_assoc (h2 : (2 : R) ≠ 0) {y : G} (hy2 : y * y ≠ 1) (hy3 : y * y * y ≠ 1) :
    ¬ ∀ a b c : TwistedGroupAlgebra (diagSign G R), a * b * c = a * (b * c) := by
  intro h
  have hy : y ≠ 1 := by rintro rfl; exact hy2 (mul_one 1)
  have := assoc_iff.1 h y y (y * y * y)
  rw [UnitCochain.assoc, div_eq_one, diagSign_self hy, diagSign_ne (x := y * y) (y := y * y * y),
    diagSign_ne (x := y) (y := y * y * y), diagSign_ne (x := y) (y := y * (y * y * y))] at this
  · have e := congrArg Units.val this
    push_cast at e
    exact h2 (by linear_combination -e)
  · intro e
    exact hy3 (mul_left_cancel (a := y) (by rw [mul_one]; exact e.symm))
  · intro e
    exact hy2 (mul_right_cancel (b := y) (by rw [one_mul]; exact e.symm))
  · intro e
    exact hy (mul_left_cancel (a := y * y) (by rw [mul_one]; exact e.symm))

end DiagSign

/-- **Albuquerque–Majid, Propositions 5.4 and 5.5, commutativity.**

Cited result: arxiv-math-9802116v1#proposition:5.5 -/
theorem diagSign_comm [CommGroup G] [DecidableEq G] (a b : TwistedGroupAlgebra (diagSign G R)) :
    a * b = b * a := by
  refine comm_iff.2 (fun x y => ?_) a b
  rcases eq_or_ne x y with rfl | h
  · rfl
  · rw [diagSign_ne h, diagSign_ne h.symm]

/-- **Albuquerque–Majid, Proposition 5.5.** For `n ≥ 4` and a commutative ring `R ≠ 0` in which `2`
is invertible, the cochain `F(x, y) = (-1)^δ(x, y)` for `x, y ≠ 1` on the cyclic group `ℤ/n` gives a
commutative, non-associative algebra whose two-sided ideals are the ideals of `R`; it is simple if
and only if `R` is a field. The case `n = 5` is Proposition 5.4.

Cited result: arxiv-math-9802116v1#proposition:5.5
Cited result: arxiv-math-9802116v1#proposition:5.4 -/
theorem diagSign_zmod [Nontrivial R] (h2 : IsUnit (2 : R)) {n : ℕ} (hn : 4 ≤ n) :
    let A := TwistedGroupAlgebra (diagSign (Multiplicative (ZMod n)) R)
    Function.Bijective (coeffIdeal (diagSign (Multiplicative (ZMod n)) R)) ∧
      (IsSimpleRing A ↔ IsField R) ∧ (∀ a b : A, a * b = b * a) ∧
      ¬ ∀ a b c : A, a * b * c = a * (b * c) := by
  have hy2 : Multiplicative.ofAdd (1 : ZMod n) * Multiplicative.ofAdd 1 ≠ 1 := by
    intro h
    have h : ((2 : ℕ) : ZMod n) = 0 := by
      have : (1 : ZMod n) + 1 = 0 := h
      push_cast; linear_combination this
    rw [ZMod.natCast_eq_zero_iff] at h
    exact absurd (Nat.le_of_dvd (by norm_num) h) (by omega)
  have hy3 : Multiplicative.ofAdd (1 : ZMod n) * Multiplicative.ofAdd 1 * Multiplicative.ofAdd 1 ≠
      1 := by
    intro h
    have h : ((3 : ℕ) : ZMod n) = 0 := by
      have : (1 : ZMod n) + 1 + 1 = 0 := h
      push_cast; linear_combination this
    rw [ZMod.natCast_eq_zero_iff] at h
    exact absurd (Nat.le_of_dvd (by norm_num) h) (by omega)
  obtain ⟨h3, h4⟩ := diagSign_isSimpleRing_iff (R := R) h2 hy2 hy3
  exact ⟨h3, h4, diagSign_comm, diagSign_not_assoc h2.ne_zero hy2 hy3⟩

end TwistedGroupAlgebra
