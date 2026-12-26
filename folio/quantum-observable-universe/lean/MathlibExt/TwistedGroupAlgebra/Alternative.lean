import MathlibExt.TwistedGroupAlgebra.Basic

/-!
# When a twisted group algebra is alternative

`R_F[G]` is alternative, `(a a) b = a (a b)` and `(a b) b = a (b b)`, exactly when two linear
relations hold between the associativity cocycle `φ` and the commutativity factor `R` of `F`,
together with `φ(x, x, y) = 1 = φ(x, y, y)`. When `2` is not a zero divisor the last two follow from
the first two, which is the criterion of Albuquerque and Majid; without that hypothesis they have to
be asked for.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 3
(arXiv:math/9802116).
-/

set_option autoImplicit false

namespace TwistedGroupAlgebra

variable {G R : Type*} [CommRing R]

section Monoid
variable [Monoid G] {F : UnitCochain G R}

theorem associator_of (x y z : G) (r s t : R) :
    associator (of F x r) (of F y s) (of F z t) =
      of F (x * y * z) (r * s * t * (F x y * F (x * y) z - F y z * F x (y * z))) := by
  rw [associator]
  simp only [of_mul_of, mul_assoc x y z, ← of_sub]
  congr 1; ring

/-- The polarised left alternative law, on all elements, from the basis. -/
theorem associator_add_swap_left
    (h : ∀ x y z : G, associator (of F x 1) (of F y 1) (of F z 1) +
      associator (of F y 1) (of F x 1) (of F z 1) = 0) (a a' b : TwistedGroupAlgebra F) :
    associator a a' b + associator a' a b = 0 := by
  induction a using induction_linear with
  | zero => simp [associator]
  | add a c ha hc =>
    have : associator (a + c) a' b + associator a' (a + c) b =
        (associator a a' b + associator a' a b) + (associator c a' b + associator a' c b) := by
      simp only [associator, add_mul, mul_add]; abel
    rw [this, ha, hc, add_zero]
  | of x r =>
  induction a' using induction_linear with
  | zero => simp [associator]
  | add a c ha hc =>
    have : associator (of F x r) (a + c) b + associator (a + c) (of F x r) b =
        (associator (of F x r) a b + associator a (of F x r) b) +
          (associator (of F x r) c b + associator c (of F x r) b) := by
      simp only [associator, add_mul, mul_add]; abel
    rw [this, ha, hc, add_zero]
  | of y s =>
  induction b using induction_linear with
  | zero => simp [associator]
  | add a c ha hc =>
    have : associator (of F x r) (of F y s) (a + c) + associator (of F y s) (of F x r) (a + c) =
        (associator (of F x r) (of F y s) a + associator (of F y s) (of F x r) a) +
          (associator (of F x r) (of F y s) c + associator (of F y s) (of F x r) c) := by
      simp only [associator, mul_add]; abel
    rw [this, ha, hc, add_zero]
  | of z t =>
    have e : associator (of F x r) (of F y s) (of F z t) +
        associator (of F y s) (of F x r) (of F z t) =
        (r * s * t) • (associator (of F x 1) (of F y 1) (of F z 1) +
          associator (of F y 1) (of F x 1) (of F z 1)) := by
      simp only [associator_of, smul_add, smul_of]
      congr 2 <;> ring
    rw [e, h, smul_zero]

/-- The polarised right alternative law, on all elements, from the basis. -/
theorem associator_add_swap_right
    (h : ∀ x y z : G, associator (of F x 1) (of F y 1) (of F z 1) +
      associator (of F x 1) (of F z 1) (of F y 1) = 0) (a b b' : TwistedGroupAlgebra F) :
    associator a b b' + associator a b' b = 0 := by
  induction a using induction_linear with
  | zero => simp [associator]
  | add a c ha hc =>
    have : associator (a + c) b b' + associator (a + c) b' b =
        (associator a b b' + associator a b' b) + (associator c b b' + associator c b' b) := by
      simp only [associator, add_mul]; abel
    rw [this, ha, hc, add_zero]
  | of x r =>
  induction b using induction_linear with
  | zero => simp [associator]
  | add a c ha hc =>
    have : associator (of F x r) (a + c) b' + associator (of F x r) b' (a + c) =
        (associator (of F x r) a b' + associator (of F x r) b' a) +
          (associator (of F x r) c b' + associator (of F x r) b' c) := by
      simp only [associator, add_mul, mul_add]; abel
    rw [this, ha, hc, add_zero]
  | of y s =>
  induction b' using induction_linear with
  | zero => simp [associator]
  | add a c ha hc =>
    have : associator (of F x r) (of F y s) (a + c) + associator (of F x r) (a + c) (of F y s) =
        (associator (of F x r) (of F y s) a + associator (of F x r) a (of F y s)) +
          (associator (of F x r) (of F y s) c + associator (of F x r) c (of F y s)) := by
      simp only [associator, add_mul, mul_add]; abel
    rw [this, ha, hc, add_zero]
  | of z t =>
    have e : associator (of F x r) (of F y s) (of F z t) +
        associator (of F x r) (of F z t) (of F y s) =
        (r * s * t) • (associator (of F x 1) (of F y 1) (of F z 1) +
          associator (of F x 1) (of F z 1) (of F y 1)) := by
      simp only [associator_of, smul_add, smul_of]
      congr 2 <;> ring
    rw [e, h, smul_zero]

theorem associator_basis_eq_zero_iff (x y z : G) :
    associator (of F x 1) (of F y 1) (of F z 1) = 0 ↔ F.assoc x y z = 1 := by
  rw [associator_of, ← of_zero (F := F) (x * y * z), of_inj, UnitCochain.assoc, div_eq_one,
    Units.ext_iff]
  push_cast
  constructor <;> intro h <;> linear_combination h

/-- The left alternative law in terms of the basis. -/
theorem leftAlternative_iff_basis :
    (∀ a b : TwistedGroupAlgebra F, a * a * b = a * (a * b)) ↔
      (∀ x y, F.assoc x x y = 1) ∧
      ∀ x y z : G, associator (of F x 1) (of F y 1) (of F z 1) +
        associator (of F y 1) (of F x 1) (of F z 1) = 0 := by
  have key : ∀ a a' b : TwistedGroupAlgebra F, associator (a + a') (a + a') b =
      associator a a b + associator a' a' b + (associator a a' b + associator a' a b) := by
    intro a a' b
    simp only [associator, add_mul, mul_add]; abel
  constructor
  · intro h
    have h' : ∀ a b : TwistedGroupAlgebra F, associator a a b = 0 := fun a b =>
      sub_eq_zero.2 (h a b)
    refine ⟨fun x y => (associator_basis_eq_zero_iff x x y).1 (h' _ _), fun x y z => ?_⟩
    have := key (of F x 1) (of F y 1) (of F z 1)
    rwa [h', h', h', zero_add, zero_add, eq_comm] at this
  · rintro ⟨h1, h2⟩ a b
    refine sub_eq_zero.1 (?_ : associator a a b = 0)
    induction a using induction_linear with
    | zero => simp [associator]
    | add a a' ha ha' => rw [key, ha, ha', associator_add_swap_left h2, add_zero, add_zero]
    | of x r =>
    induction b using induction_linear with
    | zero => simp [associator]
    | add b c hb hc =>
      have : associator (of F x r) (of F x r) (b + c) =
          associator (of F x r) (of F x r) b + associator (of F x r) (of F x r) c := by
        simp only [associator, mul_add]; abel
      rw [this, hb, hc, add_zero]
    | of y s =>
      have e : associator (of F x r) (of F x r) (of F y s) =
          (r * r * s) • associator (of F x 1) (of F x 1) (of F y 1) := by
        simp only [associator_of, smul_of]
        congr 1; ring
      rw [e, (associator_basis_eq_zero_iff x x y).2 (h1 x y), smul_zero]

/-- The right alternative law in terms of the basis. -/
theorem rightAlternative_iff_basis :
    (∀ a b : TwistedGroupAlgebra F, a * b * b = a * (b * b)) ↔
      (∀ x y, F.assoc x y y = 1) ∧
      ∀ x y z : G, associator (of F x 1) (of F y 1) (of F z 1) +
        associator (of F x 1) (of F z 1) (of F y 1) = 0 := by
  have key : ∀ a b b' : TwistedGroupAlgebra F, associator a (b + b') (b + b') =
      associator a b b + associator a b' b' + (associator a b b' + associator a b' b) := by
    intro a b b'
    simp only [associator, add_mul, mul_add]; abel
  constructor
  · intro h
    have h' : ∀ a b : TwistedGroupAlgebra F, associator a b b = 0 := fun a b =>
      sub_eq_zero.2 (h a b)
    refine ⟨fun x y => (associator_basis_eq_zero_iff x y y).1 (h' _ _), fun x y z => ?_⟩
    have := key (of F x 1) (of F y 1) (of F z 1)
    rwa [h', h', h', zero_add, zero_add, eq_comm] at this
  · rintro ⟨h1, h2⟩ a b
    refine sub_eq_zero.1 (?_ : associator a b b = 0)
    induction b using induction_linear with
    | zero => simp [associator]
    | add b b' hb hb' => rw [key, hb, hb', associator_add_swap_right h2, add_zero, add_zero]
    | of y s =>
    induction a using induction_linear with
    | zero => simp [associator]
    | add b c hb hc =>
      have : associator (b + c) (of F y s) (of F y s) =
          associator b (of F y s) (of F y s) + associator c (of F y s) (of F y s) := by
        simp only [associator, add_mul]; abel
      rw [this, hb, hc, add_zero]
    | of x r =>
      have e : associator (of F x r) (of F y s) (of F y s) =
          (r * s * s) • associator (of F x 1) (of F y 1) (of F y 1) := by
        simp only [associator_of, smul_of]
        congr 1; ring
      rw [e, (associator_basis_eq_zero_iff x y y).2 (h1 x y), smul_zero]

end Monoid

section Comm
variable [CommMonoid G] {F : UnitCochain G R}

theorem associator_swap_left_eq_zero_iff (x y z : G) :
    associator (of F x 1) (of F y 1) (of F z 1) +
      associator (of F y 1) (of F x 1) (of F z 1) = 0 ↔
    (((F.assoc y x z)⁻¹ : Rˣ) : R) + F.braid x y * ((F.assoc x y z)⁻¹ : Rˣ) = 1 + F.braid x y := by
  have h1 : ((F.assoc y x z)⁻¹ : Rˣ) * (F y x * F (x * y) z) = F x z * F y (x * z) := by
    rw [inv_mul_eq_iff_eq_mul, F.assoc_mul, mul_comm y x]
  have h2 : ((F.assoc x y z)⁻¹ : Rˣ) * (F x y * F (x * y) z) = F y z * F x (y * z) := by
    rw [inv_mul_eq_iff_eq_mul, F.assoc_mul]
  have h3 := F.braid_mul x y
  rw [associator_of, associator_of, mul_comm y x, ← of_add, ← of_zero (F := F) (x * y * z), of_inj]
  have h1' := congrArg Units.val h1
  have h2' := congrArg Units.val h2
  have h3' := congrArg Units.val h3
  simp only [Units.val_mul] at h1' h2' h3'
  constructor
  · intro h
    refine (F y x * F (x * y) z).isUnit.mul_left_inj.1 ?_
    rw [Units.val_mul]
    linear_combination h1' + (((F.assoc x y z)⁻¹ : Rˣ) - 1 : R) * F (x * y) z * h3' + h2' - h
  · intro h
    linear_combination h1' + (((F.assoc x y z)⁻¹ : Rˣ) - 1 : R) * F (x * y) z * h3' + h2' -
      F y x * F (x * y) z * h

theorem associator_swap_right_eq_zero_iff (x y z : G) :
    associator (of F x 1) (of F y 1) (of F z 1) +
      associator (of F x 1) (of F z 1) (of F y 1) = 0 ↔
    (F.assoc x y z : R) + F.braid z y * F.assoc x z y = 1 + F.braid z y := by
  have h1' := congrArg Units.val (F.assoc_mul x y z)
  have h2' := congrArg Units.val (F.assoc_mul x z y)
  have h3' := congrArg Units.val (F.braid_mul z y)
  rw [mul_comm z y] at h2'
  simp only [Units.val_mul] at h1' h2' h3'
  rw [associator_of, associator_of, mul_assoc x y z, mul_assoc x z y, mul_comm z y, ← of_add,
    ← of_zero (F := F) (x * (y * z)), of_inj]
  constructor
  · intro h
    refine (F y z * F x (y * z)).isUnit.mul_left_inj.1 ?_
    rw [Units.val_mul]
    linear_combination h1' + ((F.assoc x z y : R) - 1) * F x (y * z) * h3' + h2' + h
  · intro h
    linear_combination F y z * F x (y * z) * h - h1' - ((F.assoc x z y : R) - 1) * F x (y * z) * h3' - h2'

/-- **Albuquerque–Majid, Proposition 3.3, over any commutative ring.** `R_F[G]` is alternative if
and only if `φ(x, x, y) = 1 = φ(x, y, y)` and the two displayed relations hold. -/
theorem alternative_iff :
    ((∀ a b : TwistedGroupAlgebra F, a * a * b = a * (a * b)) ∧
      ∀ a b : TwistedGroupAlgebra F, a * b * b = a * (b * b)) ↔
    ((∀ x y, F.assoc x x y = 1) ∧ ∀ x y, F.assoc x y y = 1) ∧
      (∀ x y z, (((F.assoc y x z)⁻¹ : Rˣ) : R) + F.braid x y * ((F.assoc x y z)⁻¹ : Rˣ) =
        1 + F.braid x y) ∧
      ∀ x y z, (F.assoc x y z : R) + F.braid z y * F.assoc x z y = 1 + F.braid z y := by
  rw [leftAlternative_iff_basis, rightAlternative_iff_basis]
  simp only [associator_swap_left_eq_zero_iff, associator_swap_right_eq_zero_iff]
  tauto

/-- **Albuquerque–Majid, Proposition 3.3.** If `2` is not a zero divisor, `R_F[G]` is alternative if
and only if the two displayed relations between `φ` and `R` hold.

Cited result: arxiv-math-9802116v1#proposition:3.3 -/
theorem alternative_iff_of_two (h2 : ∀ r : R, 2 * r = 0 → r = 0) :
    ((∀ a b : TwistedGroupAlgebra F, a * a * b = a * (a * b)) ∧
      ∀ a b : TwistedGroupAlgebra F, a * b * b = a * (b * b)) ↔
      (∀ x y z, (((F.assoc y x z)⁻¹ : Rˣ) : R) + F.braid x y * ((F.assoc x y z)⁻¹ : Rˣ) =
        1 + F.braid x y) ∧
      ∀ x y z, (F.assoc x y z : R) + F.braid z y * F.assoc x z y = 1 + F.braid z y := by
  rw [alternative_iff]
  refine ⟨fun h => h.2, fun h => ⟨⟨fun x y => ?_, fun x y => ?_⟩, h⟩⟩
  · have e := h.1 x x y
    rw [F.braid_self, Units.val_one, one_mul] at e
    rw [← inv_eq_one, Units.ext_iff, Units.val_one]
    exact sub_eq_zero.1 (h2 _ (by linear_combination e))
  · have e := h.2 x y y
    rw [F.braid_self, Units.val_one, one_mul] at e
    rw [Units.ext_iff, Units.val_one]
    exact sub_eq_zero.1 (h2 _ (by linear_combination e))

/-- **Albuquerque–Majid, Proposition 3.3, last part.** If `R_F[G]` is alternative then
`φ(x, x, y) = φ(x, y, y) = φ(x, y, x) = 1`. -/
theorem assoc_eq_one_of_alternative
    (h : (∀ a b : TwistedGroupAlgebra F, a * a * b = a * (a * b)) ∧
      ∀ a b : TwistedGroupAlgebra F, a * b * b = a * (b * b)) (x y : G) :
    F.assoc x x y = 1 ∧ F.assoc x y y = 1 ∧ F.assoc x y x = 1 := by
  obtain ⟨⟨h1, h2⟩, -, h4⟩ := alternative_iff.1 h
  refine ⟨h1 x y, h2 x y, ?_⟩
  have e := h4 x y x
  rw [h1, Units.val_one, mul_one] at e
  exact Units.ext (by rw [Units.val_one]; linear_combination e)

end Comm

end TwistedGroupAlgebra
