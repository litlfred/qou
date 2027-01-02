import MathlibExt.TwistedGroupAlgebra.Involution
import Mathlib.RingTheory.SimpleRing.Basic
import Mathlib.RingTheory.TwoSidedIdeal.Basic
import Mathlib.RingTheory.Ideal.Basic
import Mathlib.SetTheory.Cardinal.Finite

/-!
# Two-sided ideals of an altercommutative twisted group algebra

Let every element of `G` have square `1` and let `F` be altercommutative, `F(x, y) = -F(y, x)` for
distinct `x, y ≠ 1`. If `2` and `|G| - 2` are units of `R` (with `|G| = 0` when `G` is infinite),
then the two-sided ideals of `R_F[G]` are exactly the ideals of the base ring `R`. So `R_F[G]`
is simple if and only if `R` is a field; Proposition 3.6 of Albuquerque and Majid is the case of a
field.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 3
(arXiv:math/9802116).
-/

set_option autoImplicit false

namespace TwistedGroupAlgebra

variable {G R : Type*} [CommRing R]

section Group
variable [Group G] {F : UnitCochain G R}

theorem eq_sum_of [Fintype G] (a : TwistedGroupAlgebra F) : a = ∑ x, of F x (a x) := by
  exact (Finsupp.univ_sum_single (α := G) (M := R) a).symm

theorem mem_of_coeff_mem (I : TwoSidedIdeal (TwistedGroupAlgebra F)) (a : TwistedGroupAlgebra F)
    (h : ∀ x, of F 1 (a x) ∈ I) : a ∈ I := by
  have e : a = Finsupp.sum (α := G) (M := R) a fun x r => of F x r :=
    (Finsupp.sum_single (α := G) (M := R) a).symm
  rw [e]
  refine sum_mem fun x _ => ?_
  have := I.mul_mem_right _ (of F x 1) (h x)
  first | exact this | (simp at this; exact this) | (convert this using 2) | simpa using this

/-- If every ideal contains the constant term of each of its members, it contains all their
coefficients. -/
theorem coeff_mem_of_const (I : TwoSidedIdeal (TwistedGroupAlgebra F))
    (h : ∀ a ∈ I, of F 1 (a 1) ∈ I) (a : TwistedGroupAlgebra F) (ha : a ∈ I) (x : G) :
    of F 1 (a x) ∈ I := by
  have h1 := h _ (I.mul_mem_right _ (of F x⁻¹ (((F x x⁻¹)⁻¹ : Rˣ) : R)) ha)
  rw [mul_of_apply, inv_inv, one_mul, mul_assoc, Units.inv_mul, mul_one] at h1
  exact h1

variable (F) in
/-- The ideal of elements with all coefficients in `J`. -/
noncomputable def coeffIdeal (J : Ideal R) : TwoSidedIdeal (TwistedGroupAlgebra F) :=
  .mk' {a | ∀ x, a x ∈ J} (fun _ => J.zero_mem)
    (fun ha hb x => J.add_mem (ha x) (hb x)) (fun ha x => J.neg_mem (ha x))
    (fun {a b} hb z => by
      induction a using induction_linear with
      | zero => rw [zero_mul]; exact J.zero_mem
      | add a a' h h' => rw [add_mul]; exact J.add_mem h h'
      | of x r =>
        rw [of_mul_apply]
        exact J.mul_mem_right _ (J.mul_mem_left _ (hb _)))
    (fun {a b} ha z => by
      induction b using induction_linear with
      | zero => rw [mul_zero]; exact J.zero_mem
      | add a a' h h' => rw [mul_add]; exact J.add_mem h h'
      | of x r =>
        rw [mul_of_apply]
        exact J.mul_mem_right _ (J.mul_mem_right _ (ha _)))

theorem mem_coeffIdeal (J : Ideal R) (a : TwistedGroupAlgebra F) :
    a ∈ coeffIdeal F J ↔ ∀ x, a x ∈ J := by
  first | (rw [coeffIdeal]; rfl) | (rw [coeffIdeal]; erw [TwoSidedIdeal.mem_mk']; rfl) | simp [coeffIdeal]

/-- If every two-sided ideal contains the constant term of each of its members, the two-sided ideals
of `R_F[G]` are the ideals of `R`. -/
noncomputable def idealEquiv (h : ∀ I : TwoSidedIdeal (TwistedGroupAlgebra F), ∀ a ∈ I, of F 1 (a 1) ∈ I) :
    Ideal R ≃o TwoSidedIdeal (TwistedGroupAlgebra F) where
  toFun := coeffIdeal F
  invFun I :=
    { carrier := {r | of F 1 r ∈ I}
      add_mem' := fun ha hb => by
        change of F 1 _ ∈ I
        rw [of_add]; exact I.add_mem ha hb
      zero_mem' := by change of F 1 0 ∈ I; rw [of_zero]; exact I.zero_mem
      smul_mem' := fun c r hr => by
        have := I.mul_mem_left (of F 1 c) _ hr
        rwa [of_one_mul, smul_of] at this }
  left_inv J := by
    ext r
    change of F 1 r ∈ coeffIdeal F J ↔ _
    rw [mem_coeffIdeal]
    refine ⟨fun hr => by simpa using hr 1, fun hr x => ?_⟩
    rcases eq_or_ne x 1 with rfl | hx
    · rwa [of_self]
    · rw [of_ne hx]; exact J.zero_mem
  right_inv I := by
    ext a
    rw [mem_coeffIdeal]
    exact ⟨mem_of_coeff_mem I a, fun ha x => coeff_mem_of_const I (h I) a ha x⟩
  map_rel_iff' {J K} := by
    refine ⟨fun hJK r hr => ?_, fun hJK a ha => ?_⟩
    · have : of F 1 r ∈ coeffIdeal F K := hJK ((mem_coeffIdeal J _).2 fun x => by
        rcases eq_or_ne x 1 with rfl | hx
        · rwa [of_self]
        · rw [of_ne hx]; exact J.zero_mem)
      simpa using (mem_coeffIdeal K _).1 this 1
    · exact (mem_coeffIdeal K a).2 fun x => hJK ((mem_coeffIdeal J a).1 ha x)

/-- If every two-sided ideal contains the constant term of each of its members, then the two-sided
ideals of `R_F[G]` are those with coefficients in an ideal of `R`, for exactly one ideal of `R`. In
particular `R_F[G]` is simple if and only if `R` is a field. -/
theorem isSimpleRing_iff_of_const
    (h : ∀ I : TwoSidedIdeal (TwistedGroupAlgebra F), ∀ a ∈ I, of F 1 (a 1) ∈ I) :
    Function.Bijective (coeffIdeal F) ∧ (IsSimpleRing (TwistedGroupAlgebra F) ↔ IsField R) := by
  refine ⟨(idealEquiv h).bijective, ?_⟩
  rw [Ring.isField_iff_isSimpleOrder_ideal, (idealEquiv h).isSimpleOrder_iff]
  exact ⟨fun h => h.simple, fun h => ⟨h⟩⟩

end Group

section Comm
variable [CommGroup G] {F : UnitCochain G R}

theorem const_mem_of_isAltercommutative [DecidableEq G] (sq : ∀ x : G, x * x = 1) (hF : F.IsAltercommutative)
    (h2 : IsUnit (2 : R)) (hG : IsUnit ((Nat.card G : R) - 2))
    (I : TwoSidedIdeal (TwistedGroupAlgebra F)) (a : TwistedGroupAlgebra F) (ha : a ∈ I) :
    of F 1 (a 1) ∈ I := by
  rw [F.isAltercommutative_iff] at hF
  have inv : ∀ x : G, x⁻¹ = x := fun x => inv_eq_of_mul_eq_one_left (sq x)
  obtain ⟨u, hu⟩ := h2
  -- the key step: `a(y) y + a(1) 1` lies in `I`
  have key : ∀ y : G, y ≠ 1 → of F y (a y) + of F 1 (a 1) ∈ I := by
    intro y hy
    have h1 : (a * of F y 1 + of F y 1 * a) * of F y (((F y y)⁻¹ : Rˣ) * ((u⁻¹ : Rˣ) : R)) ∈ I :=
      I.mul_mem_right _ _ (I.add_mem (I.mul_mem_right _ _ ha) (I.mul_mem_left _ _ ha))
    convert h1 using 1
    have e : a * of F y 1 + of F y 1 * a = of F 1 (2 * a y * F y y) + of F y (2 * a 1) := by
      ext z
      rw [add_apply, add_apply, mul_of_apply, of_mul_apply, inv, mul_comm y z]
      rcases eq_or_ne z 1 with rfl | hz
      · rw [one_mul, of_self, of_ne hy.symm]; ring
      rcases eq_or_ne z y with rfl | hzy
      · rw [sq, of_self, of_ne hz]; simp; ring
      · rw [of_ne hz, of_ne hzy, hF (z * y) y
          (fun h => hzy (mul_right_cancel (h.trans (sq y).symm))) hy
          (fun h => hz (mul_right_cancel (h.trans (one_mul y).symm)))]
        ring
    rw [e, add_mul, of_mul_of, of_mul_of, sq, one_mul, UnitCochain.one_left, Units.val_one]
    have e1 : (F y y : R) * ((F y y)⁻¹ : Rˣ) = 1 := Units.mul_inv _
    have e2 : (2 : R) * ((u⁻¹ : Rˣ) : R) = 1 := by rw [← hu]; exact Units.mul_inv _
    congr 2
    · linear_combination -(a y * 2 * ((u⁻¹ : Rˣ) : R)) * e1 - a y * e2
    · linear_combination -(a 1 * 2 * ((u⁻¹ : Rˣ) : R)) * e1 - a 1 * e2
  by_cases h : ∃ y : G, y ≠ 1 ∧ a y = 0
  · obtain ⟨y, hy, h0⟩ := h
    simpa [h0] using key y hy
  · push_neg at h
    have fin : (Set.univ : Set G).Finite := by
      refine (((Finsupp.fun_support_eq (α := G) (M := R) a) ▸ (Finsupp.support (α := G) (M := R) a).finite_toSet).insert 1).subset fun x _ => ?_
      rcases eq_or_ne x 1 with rfl | hx
      · exact Set.mem_insert _ _
      · exact Set.mem_insert_of_mem _ (h x hx)
    have : Finite G := Set.finite_univ_iff.1 fin
    have := Fintype.ofFinite G
    have s1 : ∑ y ∈ Finset.univ.erase (1 : G), (of F y (a y) + of F 1 (a 1)) ∈ I :=
      sum_mem fun y hy => key y (Finset.ne_of_mem_erase hy)
    have s2 : ∑ y ∈ Finset.univ.erase (1 : G), of F y (a y) = a - of F 1 (a 1) := by
      rw [eq_sub_iff_add_eq, Finset.sum_erase_add _ _ (Finset.mem_univ _), ← eq_sum_of]
    rw [Finset.sum_add_distrib, s2, Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ _),
      Finset.card_univ, ← Nat.card_eq_fintype_card] at s1
    have s3 := I.sub_mem s1 ha
    obtain ⟨v, hv⟩ := hG
    have s4 := I.mul_mem_left (of F 1 ((v⁻¹ : Rˣ) : R)) _ s3
    convert s4 using 1
    have hpos : 1 ≤ Nat.card G := Nat.card_pos
    rw [of_one_mul, ← Nat.cast_smul_eq_nsmul R, Nat.cast_sub hpos, Nat.cast_one]
    have e : a - of F 1 (a 1) + ((Nat.card G : R) - 1) • of F 1 (a 1) - a =
        of F 1 (((Nat.card G : R) - 2) * a 1) := by
      rw [smul_of, sub_mul, sub_mul, of_sub, of_sub, two_mul, of_add, one_mul]; abel
    rw [e, smul_of, ← hv, Units.inv_mul_cancel_left]

/-- **The ideals of an altercommutative twisted group algebra**, for `2` and `|G| - 2` invertible:
they are the ideals of the base ring. -/
noncomputable def idealEquivOfAltercommutative [DecidableEq G] (sq : ∀ x : G, x * x = 1) (hF : F.IsAltercommutative)
    (h2 : IsUnit (2 : R)) (hG : IsUnit ((Nat.card G : R) - 2)) :
    Ideal R ≃o TwoSidedIdeal (TwistedGroupAlgebra F) :=
  idealEquiv fun I a ha => const_mem_of_isAltercommutative sq hF h2 hG I a ha

/-- **Albuquerque–Majid, Proposition 3.6**, for any diagonal strong involution, for finite or
infinite `G`, and over a commutative ring in which `2` and `|G| - 2` are invertible: the two-sided
ideals of `R_F[G]` are the ideals of `R`, and `R_F[G]` is simple if and only if `R` is a field.

Cited result: arxiv-math-9802116v1#proposition:3.6 -/
theorem isSimpleRing_iff_of_isStrongInvolution [DecidableEq G] [Nontrivial R] (s : G → R)
    (h : IsStrongInvolution (diag F s)) (h2 : IsUnit (2 : R))
    (hG : IsUnit ((Nat.card G : R) - 2)) :
    Function.Bijective (coeffIdeal F) ∧ (IsSimpleRing (TwistedGroupAlgebra F) ↔ IsField R) := by
  obtain ⟨sq, -, hF⟩ := (isStrongInvolution_diag_iff s).1 h
  exact isSimpleRing_iff_of_const (const_mem_of_isAltercommutative sq hF h2 hG)

end Comm

end TwistedGroupAlgebra
