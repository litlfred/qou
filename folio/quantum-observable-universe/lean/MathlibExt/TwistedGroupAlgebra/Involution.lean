import MathlibExt.TwistedGroupAlgebra.Basic
import Mathlib.Algebra.BigOperators.Finsupp.Basic

/-!
# Diagonal involutions of a twisted group algebra

For `s : G → R` let `σ(x) = s(x) x` on the basis `G` of `R_F[G]`. This file says when `σ` is an
involution (an anti-automorphism with `σ² = 1`), and when it is *strong*: `a + σ(a)` and `a σ(a)` are
multiples of `1` for every `a`.

* `isInvolution_diag_iff`, `exists_diag_involution_iff` : `σ` is an involution iff `s² = 1` and the
  commutativity factor `R(x, y) = F(x, y) / F(y, x)` is the coboundary of `s`;
* `isStrongInvolution_diag_iff` : `σ` is strong iff every element of `G` has square `1`,
  `s = -1` away from the identity, and `F(x, y) = -F(y, x)` for distinct `x, y ≠ 1`.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 3
(arXiv:math/9802116).
-/

set_option autoImplicit false

namespace UnitCochain

variable {G R : Type*} [CommRing R]

/-- `F` is altercommutative: `R(x, y) = -1` for distinct `x, y ≠ 1` (Definition 3.2). -/
def IsAltercommutative [MulOneClass G] (F : UnitCochain G R) : Prop :=
  ∀ x y : G, x ≠ 1 → y ≠ 1 → x ≠ y → F.braid x y = -1

theorem isAltercommutative_iff [MulOneClass G] (F : UnitCochain G R) :
    F.IsAltercommutative ↔
      ∀ x y : G, x ≠ 1 → y ≠ 1 → x ≠ y → (F x y : R) = -F y x := by
  refine forall₂_congr fun x y => forall₃_congr fun _ _ _ => ?_
  rw [braid, div_eq_iff_eq_mul, Units.ext_iff]
  simp

/-- **Albuquerque–Majid, Lemma 3.4, second part.** If the braiding is the coboundary of a function
with square `1`, it is symmetric.

Cited result: arxiv-math-9802116v1#lemma:3.4 -/
theorem braid_symm_of_coboundary [CommMonoid G] (F : UnitCochain G R) (s : G → Rˣ)
    (h : ∀ x y, F.braid x y = s x * s y / s (x * y)) (x y : G) : F.braid x y = F.braid y x := by
  rw [h, h, mul_comm x y, mul_comm (s x)]

/-- **Albuquerque–Majid, Lemma 3.4, last part.** If the braiding is the coboundary of a function with
square `1`, then `φ(x, y, z) = φ(z, y, x)⁻¹`.

Cited result: arxiv-math-9802116v1#lemma:3.4 -/
theorem assoc_eq_inv_of_coboundary [CommMonoid G] (F : UnitCochain G R) (s : G → Rˣ)
    (hs : ∀ x, s x * s x = 1) (h : ∀ x y, F.braid x y = s x * s y / s (x * y)) (x y z : G) :
    F.assoc x y z = (F.assoc z y x)⁻¹ := by
  rw [eq_inv_iff_mul_eq_one]
  have e1 : F.assoc x y z * F.assoc z y x =
      F.braid x y * F.braid z y * (F.braid (x * y) z * F.braid (z * y) x) := by
    simp only [assoc, braid, div_eq_mul_inv, mul_inv]
    rw [mul_comm z y, mul_comm y x]
    ac_rfl
  have inv : ∀ x, (s x)⁻¹ = s x := fun x => inv_eq_of_mul_eq_one_left (hs x)
  have p : x * y * z = z * y * x := by ac_rfl
  rw [e1, h, h, h, h, p]
  simp only [div_eq_mul_inv, inv]
  calc _ = (s x * s x) * (s y * s y) * (s z * s z) * (s (x * y) * s (x * y)) *
        (s (z * y) * s (z * y)) * (s (z * y * x) * s (z * y * x)) := by ac_rfl
    _ = 1 := by simp only [hs, mul_one]

end UnitCochain

namespace TwistedGroupAlgebra

variable {G R : Type*} [CommRing R]

/-- An involution of a ring: additive, of square one, and reversing products. -/
structure IsInvolution {A : Type*} [NonUnitalNonAssocRing A] (σ : A →+ A) : Prop where
  invol : ∀ a, σ (σ a) = a
  anti : ∀ a b, σ (a * b) = σ b * σ a

section Magma
variable [MulOneClass G] {F : UnitCochain G R}

/-- A strong involution: `a + σ(a)` and `a σ(a)` are multiples of `1`. -/
structure IsStrongInvolution (σ : TwistedGroupAlgebra F →+ TwistedGroupAlgebra F) : Prop
    extends IsInvolution σ where
  trace : ∀ a, ∃ r, a + σ a = of F 1 r
  norm : ∀ a, ∃ r, a * σ a = of F 1 r

variable (F) in
/-- The diagonal map `x ↦ s(x) x`. -/
noncomputable def diag (s : G → R) : TwistedGroupAlgebra F →+ TwistedGroupAlgebra F :=
  Finsupp.liftAddHom (α := G) (M := R) (N := TwistedGroupAlgebra F) fun x =>
    { toFun := fun r => of F x (s x * r)
      map_zero' := by simp
      map_add' := fun r t => by rw [mul_add, of_add] }

@[simp] theorem diag_of (s : G → R) (x : G) (r : R) : diag F s (of F x r) = of F x (s x * r) :=
  Finsupp.liftAddHom_apply_single _ _ _

theorem diag_apply (s : G → R) (a : TwistedGroupAlgebra F) (x : G) :
    diag F s a x = s x * a x := by
  induction a using induction_linear with
  | zero => simp
  | add a b ha hb => rw [map_add, add_apply, ha, hb, add_apply, mul_add]
  | of y r =>
    rw [diag_of]
    rcases eq_or_ne x y with rfl | h
    · simp
    · rw [of_ne h, of_ne h, mul_zero]

end Magma

section Comm
variable [CommMonoid G] {F : UnitCochain G R}

theorem isInvolution_diag_iff (s : G → R) :
    IsInvolution (diag F s) ↔
      (∀ x, s x * s x = 1) ∧ ∀ x y, s x * s y * F y x = s (x * y) * F x y := by
  constructor
  · intro h
    refine ⟨fun x => ?_, fun x y => ?_⟩
    · have := h.invol (of F x 1)
      simpa only [diag_of, of_inj, mul_one] using this
    · have := h.anti (of F x 1) (of F y 1)
      simp only [diag_of, of_mul_of, mul_comm y x, of_inj, one_mul, mul_one] at this
      rw [this, mul_comm (s x)]
  · rintro ⟨h1, h2⟩
    refine ⟨fun a => ?_, fun a b => ?_⟩
    · ext x
      rw [diag_apply, diag_apply, ← mul_assoc, h1, one_mul]
    · induction a using induction_linear with
      | zero => simp
      | add a c ha hc => simp only [add_mul, mul_add, map_add, ha, hc]
      | of x r =>
      induction b using induction_linear with
      | zero => simp
      | add b c hb hc => simp only [add_mul, mul_add, map_add, hb, hc]
      | of y t =>
        simp only [diag_of, of_mul_of, mul_comm y x]
        congr 1
        linear_combination -(r * t) * h2 x y

/-- **Albuquerque–Majid, Lemma 3.4, first part.** `R_F[G]` has an involution that is diagonal in the
basis `G` if and only if the braiding is the coboundary of some `s : G → Rˣ` with `s² = 1`.

Cited result: arxiv-math-9802116v1#lemma:3.4 -/
theorem exists_diag_involution_iff :
    (∃ s : G → R, IsInvolution (diag F s)) ↔
      ∃ s : G → Rˣ, (∀ x, s x * s x = 1) ∧ ∀ x y, F.braid x y = s x * s y / s (x * y) := by
  constructor
  · rintro ⟨s, h⟩
    obtain ⟨h1, h2⟩ := (isInvolution_diag_iff s).1 h
    refine ⟨fun x => ⟨s x, s x, h1 x, h1 x⟩, fun x => Units.ext (h1 x), fun x y => ?_⟩
    rw [UnitCochain.braid, div_eq_div_iff_mul_eq_mul, Units.ext_iff]
    simp only [Units.val_mul]
    rw [mul_comm, h2]
  · rintro ⟨s, h1, h2⟩
    refine ⟨fun x => s x, (isInvolution_diag_iff _).2 ⟨fun x => ?_, fun x y => ?_⟩⟩
    · simpa only [Units.val_mul, Units.val_one] using congrArg Units.val (h1 x)
    · have := h2 x y
      rw [UnitCochain.braid, div_eq_div_iff_mul_eq_mul, Units.ext_iff] at this
      simp only [Units.val_mul] at this
      rw [← this, mul_comm]

end Comm

section Strong
variable [CommGroup G] {F : UnitCochain G R}

theorem isStrongInvolution_diag_of (s : G → R) (h1 : ∀ x : G, x * x = 1) (h2 : s 1 = 1)
    (h3 : ∀ x, x ≠ 1 → s x = -1) (h4 : F.IsAltercommutative) :
    IsStrongInvolution (diag F s) := by
  rw [F.isAltercommutative_iff] at h4
  have pol : ∀ x y : G, x ≠ y → s y * F x y + s x * F y x = 0 := by
    intro x y hxy
    rcases eq_or_ne x 1 with rfl | hx
    · simp [h2, h3 y hxy.symm]
    rcases eq_or_ne y 1 with rfl | hy
    · simp [h2, h3 x hx]
    rw [h3 x hx, h3 y hy, h4 x y hx hy hxy]; ring
  have inv : IsInvolution (diag F s) := by
    refine (isInvolution_diag_iff s).2 ⟨fun x => ?_, fun x y => ?_⟩
    · rcases eq_or_ne x 1 with rfl | hx
      · rw [h2, one_mul]
      · rw [h3 x hx]; ring
    · rcases eq_or_ne x y with rfl | hxy
      · rw [h1, h2]
        rcases eq_or_ne x 1 with rfl | hx
        · rw [h2, one_mul]
        · rw [h3 x hx]; ring
      · have hxy' : x * y ≠ 1 := fun h => hxy (mul_right_cancel (h.trans (h1 y).symm))
        rcases eq_or_ne x 1 with rfl | hx
        · simp [h2]
        rcases eq_or_ne y 1 with rfl | hy
        · simp [h2]
        rw [h3 x hx, h3 y hy, h3 _ hxy', h4 x y hx hy hxy]; ring
  have tr : ∀ a, ∃ r, a + diag F s a = of F 1 r := by
    intro a
    induction a using induction_linear with
    | zero => exact ⟨0, by simp⟩
    | add a b ha hb =>
      obtain ⟨r, hr⟩ := ha
      obtain ⟨t, ht⟩ := hb
      exact ⟨r + t, by rw [of_add, ← hr, ← ht, map_add]; abel⟩
    | of x r =>
      rcases eq_or_ne x 1 with rfl | hx
      · exact ⟨r + s 1 * r, by rw [diag_of, ← of_add]⟩
      · exact ⟨0, by rw [diag_of, ← of_add, h3 x hx, of_zero]; rw [← of_zero x]; congr 1; ring⟩
  have bil : ∀ a b, ∃ r, a * diag F s b + b * diag F s a = of F 1 r := by
    intro a b
    induction a using induction_linear with
    | zero => exact ⟨0, by simp⟩
    | add a c ha hc =>
      obtain ⟨r, hr⟩ := ha
      obtain ⟨t, ht⟩ := hc
      exact ⟨r + t, by rw [of_add, ← hr, ← ht, map_add, add_mul, mul_add]; abel⟩
    | of x r =>
    induction b using induction_linear with
    | zero => exact ⟨0, by simp⟩
    | add a c ha hc =>
      obtain ⟨t, ht⟩ := ha
      obtain ⟨u, hu⟩ := hc
      exact ⟨t + u, by rw [of_add, ← ht, ← hu, map_add, add_mul, mul_add]; abel⟩
    | of y t =>
      simp only [diag_of, of_mul_of]
      rcases eq_or_ne x y with rfl | hxy
      · rw [h1, ← of_add]; exact ⟨_, rfl⟩
      · refine ⟨0, ?_⟩
        rw [mul_comm y x, ← of_add, of_zero, ← of_zero (x * y)]
        congr 1
        linear_combination (r * t) * pol x y hxy
  refine { inv with trace := tr, norm := fun a => ?_ }
  induction a using induction_linear with
  | zero => exact ⟨0, by simp⟩
  | add a b ha hb =>
    obtain ⟨r, hr⟩ := ha
    obtain ⟨t, ht⟩ := hb
    obtain ⟨u, hu⟩ := bil a b
    exact ⟨r + t + u, by
      rw [of_add, of_add, ← hr, ← ht, ← hu, map_add, add_mul, mul_add, mul_add]; abel⟩
  | of x r => exact ⟨_, by rw [diag_of, of_mul_of, h1]⟩

/-- **Albuquerque–Majid, Proposition 3.5**, over any nonzero commutative ring and for any
commutative group. The diagonal map `x ↦ s(x) x` is a strong involution of `R_F[G]` if and only if
every element of `G` has square `1`, `s(1) = 1`, `s(x) = -1` for `x ≠ 1`, and `F` is
altercommutative.

Cited result: arxiv-math-9802116v1#proposition:3.5 -/
theorem isStrongInvolution_diag_iff [Nontrivial R] (s : G → R) :
    IsStrongInvolution (diag F s) ↔
      (∀ x : G, x * x = 1) ∧ (s 1 = 1 ∧ ∀ x, x ≠ 1 → s x = -1) ∧ F.IsAltercommutative := by
  constructor
  · intro h
    obtain ⟨h1, h2⟩ := (isInvolution_diag_iff s).1 h.toIsInvolution
    have s1 : s 1 = 1 := by
      have := h2 1 1
      simp only [mul_one, UnitCochain.one_left, Units.val_one] at this
      rw [← this, h1]
    have sx : ∀ x, x ≠ 1 → s x = -1 := by
      intro x hx
      obtain ⟨r, hr⟩ := h.trace (of F x 1)
      have := congrArg (fun a => a x) hr
      simp only [diag_of, ← of_add, of_self, of_ne hx, mul_one] at this
      linear_combination this
    have sq : ∀ x : G, x * x = 1 := by
      intro x
      by_contra hx
      have hx1 : x ≠ 1 := by rintro rfl; exact hx (mul_one 1)
      obtain ⟨r, hr⟩ := h.norm (of F x 1)
      have := congrArg (fun a => a (x * x)) hr
      simp only [diag_of, of_mul_of, of_self, of_ne hx, sx x hx1] at this
      have h0 : (F x x : R) = 0 := by linear_combination -this
      exact (F x x).ne_zero h0
    refine ⟨sq, ⟨s1, sx⟩, (F.isAltercommutative_iff).2 fun x y hx hy hxy => ?_⟩
    have hxy' : x * y ≠ 1 := fun h => hxy (mul_right_cancel (h.trans (sq y).symm))
    have := h2 x y
    rw [sx x hx, sx y hy, sx _ hxy'] at this
    linear_combination this
  · rintro ⟨h1, ⟨h2, h3⟩, h4⟩
    exact isStrongInvolution_diag_of s h1 h2 h3 h4

/-- Under a strong diagonal involution, `x · x = -1` or `x = 1` exactly records `F(x, x)`; here is
the norm: `a σ(a) = (∑ₓ s(x) F(x, x) aₓ²) 1`, read on the coefficient of `1`. -/
theorem mul_diag_eq (s : G → R) (h : IsStrongInvolution (diag F s)) (a : TwistedGroupAlgebra F) :
    a * diag F s a = of F 1 ((a * diag F s a) 1) := by
  obtain ⟨r, hr⟩ := h.norm a
  rw [hr, of_self]

end Strong

end TwistedGroupAlgebra
