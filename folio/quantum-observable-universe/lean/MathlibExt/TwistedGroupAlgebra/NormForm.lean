import MathlibExt.TwistedGroupAlgebra.Alternative
import MathlibExt.TwistedGroupAlgebra.Simple

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# When a twisted group algebra is a composition algebra

For a weight `w : G → R` let `N(a) = ∑ₓ w(x) aₓ²` be the diagonal quadratic form on `R_F[G]`. For any
group `G`, and `2` not a zero divisor, `N(a b) = N(a) N(b)` holds for all `a, b` exactly when

* `w(xy) F(x, y)² = w(x) w(y)`, and
* for `x ≠ y` and `u ≠ v` the contributions of `(x u)(y v)` and `(x v)(y u)` to `N` cancel.

When every element of `G` has square `1` the second condition is one equation for each `x ≠ y` and
`z`. The weight `1` is the Euclidean norm (Proposition 3.7 of Albuquerque and Majid), and the weight
`s(x) F(x, x)` is the norm `a σ(a)` of a strong diagonal involution (Proposition 3.9).

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 3
(arXiv:math/9802116).
-/

set_option autoImplicit false

namespace TwistedGroupAlgebra

variable {G R : Type*} [CommRing R]

section Magma
variable [MulOneClass G] {F : UnitCochain G R}

variable (F) in
/-- The bilinear form `∑ₓ w(x) aₓ bₓ`. -/
noncomputable def diagForm (w : G → R) (a b : TwistedGroupAlgebra F) : R :=
  Finsupp.sum (α := G) (M := R) a fun x r => w x * r * b x

variable (w : G → R)

theorem diagForm_add_left (a a' b : TwistedGroupAlgebra F) :
    diagForm F w (a + a') b = diagForm F w a b + diagForm F w a' b :=
  Finsupp.sum_add_index' (fun x => by simp) (fun x r s => by ring)

theorem diagForm_add_right (a b b' : TwistedGroupAlgebra F) :
    diagForm F w a (b + b') = diagForm F w a b + diagForm F w a b' := by
  rw [diagForm, diagForm, diagForm, ← Finsupp.sum_add]
  exact Finsupp.sum_congr fun x _ => by rw [add_apply, mul_add]

@[simp] theorem diagForm_zero_left (b : TwistedGroupAlgebra F) : diagForm F w 0 b = 0 :=
  Finsupp.sum_zero_index

@[simp] theorem diagForm_zero_right (a : TwistedGroupAlgebra F) : diagForm F w a 0 = 0 :=
  Finset.sum_eq_zero fun x _ => by simp

theorem diagForm_of_left (x : G) (r : R) (b : TwistedGroupAlgebra F) :
    diagForm F w (of F x r) b = w x * r * b x := Finsupp.sum_single_index (by simp)

theorem diagForm_of_of (x : G) (r s : R) : diagForm F w (of F x r) (of F x s) = w x * r * s := by
  rw [diagForm_of_left, of_self]

theorem diagForm_of_ne {x y : G} (h : x ≠ y) (r s : R) :
    diagForm F w (of F x r) (of F y s) = 0 := by
  rw [diagForm_of_left, of_ne h, mul_zero]

theorem diagForm_comm (a b : TwistedGroupAlgebra F) : diagForm F w a b = diagForm F w b a := by
  induction a using induction_linear with
  | zero => simp
  | add a a' h h' => rw [diagForm_add_left, diagForm_add_right, h, h']
  | of x r =>
  induction b using induction_linear with
  | zero => simp
  | add a a' h h' => rw [diagForm_add_left, diagForm_add_right, h, h']
  | of y s =>
    rcases eq_or_ne x y with rfl | h
    · rw [diagForm_of_of, diagForm_of_of]; ring
    · rw [diagForm_of_ne w h, diagForm_of_ne w h.symm]

variable (F) in
/-- The diagonal quadratic form `N(a) = ∑ₓ w(x) aₓ²`. -/
noncomputable def normForm (a : TwistedGroupAlgebra F) : R := diagForm F w a a

theorem normForm_of (x : G) (r : R) : normForm F w (of F x r) = w x * r ^ 2 := by
  rw [normForm, diagForm_of_of]; ring

theorem normForm_eq_sum (a : TwistedGroupAlgebra F) :
    normForm F w a = Finsupp.sum (α := G) (M := R) a fun x r => w x * r ^ 2 :=
  Finsupp.sum_congr fun x _ => by ring

theorem normForm_add (a b : TwistedGroupAlgebra F) :
    normForm F w (a + b) = normForm F w a + normForm F w b + 2 * diagForm F w a b := by
  simp only [normForm, diagForm_add_left, diagForm_add_right, diagForm_comm w b a]; ring

/-- The fully polarised composition law, on all elements, from the basis. -/
theorem polarised_of_basis
    (h : ∀ x y u v : G,
      diagForm F w (of F x 1 * of F u 1) (of F y 1 * of F v 1) +
        diagForm F w (of F x 1 * of F v 1) (of F y 1 * of F u 1) =
      2 * diagForm F w (of F x 1) (of F y 1) * diagForm F w (of F u 1) (of F v 1))
    (a a' b b' : TwistedGroupAlgebra F) :
    diagForm F w (a * b) (a' * b') + diagForm F w (a * b') (a' * b) =
      2 * diagForm F w a a' * diagForm F w b b' := by
  have sc : ∀ (r s : R) (c d : TwistedGroupAlgebra F),
      diagForm F w (r • c) (s • d) = r * s * diagForm F w c d := by
    intro r s c d
    induction c using induction_linear with
    | zero => simp
    | add c c' hc hc' => rw [smul_add, diagForm_add_left, diagForm_add_left, hc, hc']; ring
    | of x t => rw [smul_of, diagForm_of_left, diagForm_of_left, smul_apply]; ring
  have o : ∀ (x : G) (r : R), of F x r = r • of F x 1 := fun x r => by rw [smul_of, mul_one]
  induction a using induction_linear with
  | zero => simp
  | add a c h1 h2 =>
    simp only [add_mul, diagForm_add_left]; linear_combination h1 + h2
  | of x r =>
  induction a' using induction_linear with
  | zero => simp
  | add a c h1 h2 =>
    simp only [add_mul, diagForm_add_right]; linear_combination h1 + h2
  | of y s =>
  induction b using induction_linear with
  | zero => simp
  | add a c h1 h2 =>
    simp only [mul_add, diagForm_add_left, diagForm_add_right]; linear_combination h1 + h2
  | of u t =>
  induction b' using induction_linear with
  | zero => simp
  | add a c h1 h2 =>
    simp only [mul_add, diagForm_add_left, diagForm_add_right]; linear_combination h1 + h2
  | of v p =>
    rw [o x r, o y s, o u t, o v p]
    simp only [smul_mul_assoc, mul_smul_comm, smul_smul, sc]
    linear_combination (r * s * t * p) * h x y u v

/-- The composition law is equivalent to its full polarisation on the basis, together with the law
on the basis itself. -/
theorem normForm_mul_iff_polarised (h2 : ∀ r : R, 2 * r = 0 → r = 0) :
    (∀ a b, normForm F w (a * b) = normForm F w a * normForm F w b) ↔
    ∀ x y u v : G,
      diagForm F w (of F x 1 * of F u 1) (of F y 1 * of F v 1) +
        diagForm F w (of F x 1 * of F v 1) (of F y 1 * of F u 1) =
      2 * diagForm F w (of F x 1) (of F y 1) * diagForm F w (of F u 1) (of F v 1) := by
  constructor
  · intro h
    have p1 : ∀ a a' b, 2 * diagForm F w (a * b) (a' * b) =
        2 * diagForm F w a a' * normForm F w b := by
      intro a a' b
      have := h (a + a') b
      rw [add_mul, normForm_add, normForm_add, h, h] at this
      linear_combination this
    intro x y u v
    have := p1 (of F x 1) (of F y 1) (of F u 1 + of F v 1)
    simp only [mul_add, normForm_add, diagForm_add_left, diagForm_add_right] at this
    have q1 := p1 (of F x 1) (of F y 1) (of F u 1)
    have q2 := p1 (of F x 1) (of F y 1) (of F v 1)
    exact sub_eq_zero.1 (h2 _ (by linear_combination this - q1 - q2))
  · intro h a b
    have S := polarised_of_basis w h
    have := S a a b b
    rw [← sub_eq_zero]
    refine h2 _ ?_
    simp only [normForm]
    linear_combination this

end Magma

section Group
variable [Group G] {F : UnitCochain G R}

/-- **When `N(a) = ∑ₓ w(x) aₓ²` is multiplicative**, for an arbitrary group and weight. -/
theorem normForm_mul_iff [DecidableEq G] (w : G → R) (h2 : ∀ r : R, 2 * r = 0 → r = 0) :
    (∀ a b, normForm F w (a * b) = normForm F w a * normForm F w b) ↔
    (∀ x y, w (x * y) * (F x y : R) ^ 2 = w x * w y) ∧
    ∀ x y u v, x ≠ y → u ≠ v →
      (if x * u = y * v then w (x * u) * F x u * F y v else 0) +
        (if x * v = y * u then w (x * v) * F x v * F y u else 0) = 0 := by
  have val : ∀ x y u v : G, diagForm F w (of F x 1 * of F u 1) (of F y 1 * of F v 1) =
      if x * u = y * v then w (x * u) * F x u * F y v else 0 := by
    intro x y u v
    rw [of_mul_of, of_mul_of]
    split_ifs with h
    · rw [h, diagForm_of_of]; ring
    · rw [diagForm_of_ne w h]
  have val1 : ∀ x : G, diagForm F w (of F x 1) (of F x 1) = w x := fun x => by
    rw [diagForm_of_of]; ring
  constructor
  · intro h
    refine ⟨fun x y => ?_, fun x y u v hxy huv => ?_⟩
    · have := h (of F x 1) (of F y 1)
      rw [of_mul_of, normForm_of, normForm_of, normForm_of] at this
      linear_combination this
    · have := (normForm_mul_iff_polarised w h2).1 h x y u v
      rw [val, val, diagForm_of_ne w hxy, mul_zero, zero_mul] at this
      exact this
  · rintro ⟨h1, h3⟩
    refine (normForm_mul_iff_polarised w h2).2 fun x y u v => ?_
    rw [val, val]
    rcases eq_or_ne x y with rfl | hxy
    · rcases eq_or_ne u v with rfl | huv
      · rw [if_pos rfl, val1, val1]; linear_combination 2 * h1 x u
      · rw [if_neg (fun h => huv (mul_left_cancel h)),
          if_neg (fun h => huv.symm (mul_left_cancel h)), diagForm_of_ne w huv]; ring
    · rcases eq_or_ne u v with rfl | huv
      · rw [if_neg (fun h => hxy (mul_right_cancel h)), diagForm_of_ne w hxy]; ring
      · rw [h3 x y u v hxy huv, diagForm_of_ne w hxy]; ring

/-- The criterion when every element of `G` has square `1`. -/
theorem normForm_mul_iff_of_sq [DecidableEq G] (w : G → R) (h2 : ∀ r : R, 2 * r = 0 → r = 0)
    (sq : ∀ x : G, x * x = 1) :
    (∀ a b, normForm F w (a * b) = normForm F w a * normForm F w b) ↔
    (∀ x y, w (x * y) * (F x y : R) ^ 2 = w x * w y) ∧
    ∀ x y z, x ≠ y →
      w z * F x (x * z) * F y (y * z) + w (x * y * z) * F x (y * z) * F y (x * z) = 0 := by
  rw [normForm_mul_iff w h2]
  refine and_congr_right fun _ => ?_
  have cancel : ∀ x z : G, x * (x * z) = z := fun x z => by rw [← mul_assoc, sq, one_mul]
  have inv : ∀ x : G, x⁻¹ = x := fun x => inv_eq_of_mul_eq_one_left (sq x)
  have comm : ∀ x y : G, x * y = y * x := fun x y => by
    rw [← inv (x * y), mul_inv_rev, inv, inv]
  constructor
  · intro h x y z hxy
    have := h x y (x * z) (y * z) hxy (fun e => hxy (mul_right_cancel e))
    have e2 : x * (y * z) = y * (x * z) := by rw [← mul_assoc, comm x y, mul_assoc]
    rw [if_pos (by rw [cancel, cancel]), if_pos e2, cancel, ← mul_assoc x y z] at this
    exact this
  · intro h x y u v hxy huv
    by_cases e : x * u = y * v
    · have hu : u = x * (x * u) := (cancel x u).symm
      have hv : v = y * (x * u) := by rw [e, cancel]
      have e2 : x * v = y * u := by
        rw [hv, ← mul_assoc, comm x y, mul_assoc, cancel]
      rw [if_pos e, if_pos e2]
      have := h x y (x * u) hxy
      rw [← hu, ← hv, mul_assoc x y, ← hv] at this
      exact this
    · have e2 : ¬ x * v = y * u := by
        intro e2
        apply e
        have hv : v = x * (y * u) := by rw [← e2, cancel]
        rw [hv, ← mul_assoc y, comm y x, mul_assoc, cancel]
      rw [if_neg e, if_neg e2, add_zero]

/-- **Albuquerque–Majid, Proposition 3.1, over any commutative ring.** Let `q` be a multiplicative
function on `R_F[G]` with `q(r a) = r² q(a)` and `q(1) = 1`, for example a multiplicative quadratic
form. Then `F²` is the coboundary of the units `q(x)`, and `φ² = 1`.

Cited result: arxiv-math-9802116v1#proposition:3.1 -/
theorem sq_eq_coboundary_of_quadraticCharacter (q : TwistedGroupAlgebra F → R)
    (hs : ∀ (r : R) a, q (r • a) = r ^ 2 * q a) (hm : ∀ a b, q (a * b) = q a * q b)
    (h1 : q 1 = 1) :
    (∃ s : G → Rˣ, ∀ x y, F x y ^ 2 = s x * s y / s (x * y)) ∧ ∀ x y z, F.assoc x y z ^ 2 = 1 := by
  have b : ∀ x y : G, q (of F x 1) * q (of F y 1) = (F x y : R) ^ 2 * q (of F (x * y) 1) := by
    intro x y
    rw [← hm, of_mul_of, ← hs, smul_of]
    simp
  have u : ∀ x : G, IsUnit (q (of F x 1)) := by
    intro x
    have := b x x⁻¹
    rw [mul_inv_cancel, ← one_def, h1, mul_one] at this
    exact isUnit_of_mul_isUnit_left (this ▸ (F x x⁻¹).isUnit.pow 2)
  choose s hs' using u
  have key : ∀ x y, F x y ^ 2 = s x * s y / s (x * y) := by
    intro x y
    rw [eq_div_iff_mul_eq', Units.ext_iff]
    push_cast
    rw [hs', hs', hs', b]
  refine ⟨⟨s, key⟩, fun x y z => ?_⟩
  rw [UnitCochain.assoc, div_pow, mul_pow, mul_pow, key, key, key, key, div_eq_one, mul_assoc x y z]
  simp only [div_eq_mul_inv]
  calc _ = (s (x * y) * (s (x * y))⁻¹) * (s x * s y * s z * (s (x * (y * z)))⁻¹) := by ac_rfl
    _ = (s (y * z) * (s (y * z))⁻¹) * (s x * s y * s z * (s (x * (y * z)))⁻¹) := by simp
    _ = _ := by ac_rfl

/-- Over a domain a nonzero multiplicative function with `q(r a) = r² q(a)` has `q(1) = 1`, so the
previous theorem applies to every nonzero one. -/
theorem quadraticCharacter_one [IsDomain R] (q : TwistedGroupAlgebra F → R)
    (hm : ∀ a b, q (a * b) = q a * q b) (h0 : ∃ a, q a ≠ 0) : q 1 = 1 := by
  obtain ⟨a, ha⟩ := h0
  have := hm a 1
  rw [mul_one] at this
  exact (mul_eq_left₀ ha).1 this.symm

/-- **Albuquerque–Majid, Proposition 3.1, second part.** If the Euclidean norm `∑ₓ aₓ²` is
multiplicative then `F² = 1`.

Cited result: arxiv-math-9802116v1#proposition:3.1 -/
theorem sq_eq_one_of_euclidean
    (h : ∀ a b, normForm F (fun _ => 1) (a * b) = normForm F (fun _ => 1) a *
      normForm F (fun _ => 1) b) (x y : G) : F x y ^ 2 = 1 := by
  have := h (of F x 1) (of F y 1)
  rw [of_mul_of, normForm_of, normForm_of, normForm_of] at this
  rw [Units.ext_iff]
  push_cast
  linear_combination this

/-- **Albuquerque–Majid, Proposition 3.7, the criterion.** Let every element of `G` have square `1`.
The Euclidean norm makes `R_F[G]` a composition algebra if and only if `F² = 1` and
`F(x, xz) F(y, yz) + F(x, yz) F(y, xz) = 0` for `x ≠ y`.

Cited result: arxiv-math-9802116v1#proposition:3.7 -/
theorem euclidean_mul_iff [DecidableEq G] (h2 : ∀ r : R, 2 * r = 0 → r = 0) (sq : ∀ x : G, x * x = 1) :
    (∀ a b, normForm F (fun _ => 1) (a * b) = normForm F (fun _ => 1) a *
      normForm F (fun _ => 1) b) ↔
    (∀ x y, F x y ^ 2 = 1) ∧
      ∀ x y z, x ≠ y → (F x (x * z) * F y (y * z) + F x (y * z) * F y (x * z) : R) = 0 := by
  rw [normForm_mul_iff_of_sq _ h2 sq]
  simp only [one_mul, Units.ext_iff, Units.val_pow_eq_pow_val, Units.val_one]

end Group

section Comm
variable [CommGroup G] {F : UnitCochain G R}

/-- The two halves of condition (ii) of Proposition 3.7: `F(x, xy) = -F(x, y)` for `x ≠ 1`, and the
relation for distinct `x, y ≠ 1`. -/
theorem euclidean_split
    (h : ∀ x y z, x ≠ y → (F x (x * z) * F y (y * z) + F x (y * z) * F y (x * z) : R) = 0) :
    (∀ x z, x ≠ 1 → (F x (x * z) : R) = -F x z) ∧
      ∀ x y z, x ≠ 1 → y ≠ 1 → x ≠ y →
        (F x (y * z) * F y (x * z) + F x z * F y z : R) = 0 := by
  have a : ∀ x z, x ≠ 1 → (F x (x * z) : R) = -F x z := by
    intro x z hx
    have := h x 1 z hx
    simp only [one_mul, UnitCochain.one_left, Units.val_one, mul_one] at this
    linear_combination this
  refine ⟨a, fun x y z hx hy hxy => ?_⟩
  have := h x y z hxy
  rw [a x z hx, a y z hy] at this
  linear_combination this

theorem isAltercommutative_of_euclidean (F2 : ∀ x y, F x y ^ 2 = 1)
    (h : ∀ x y z, x ≠ y → (F x (x * z) * F y (y * z) + F x (y * z) * F y (x * z) : R) = 0) :
    (∀ x, x ≠ 1 → (F x x : R) = -1) ∧ F.IsAltercommutative := by
  obtain ⟨a, b⟩ := euclidean_split h
  have d : ∀ x, x ≠ 1 → (F x x : R) = -1 := by
    intro x hx
    have := a x 1 hx
    simpa using this
  refine ⟨d, F.isAltercommutative_iff.2 fun x y hx hy hxy => ?_⟩
  have := b x y 1 hx hy hxy
  simp only [mul_one, UnitCochain.one_right, Units.val_one] at this
  have e := congrArg Units.val (F2 y x)
  push_cast at e
  linear_combination F y x * this - F x y * e

/-- The commutativity factor of an altercommutative cochain with `F² = 1`, and the form that the
alternative law then takes. -/
theorem alternative_iff_of_isAltercommutative [DecidableEq G]
    (sq : ∀ x : G, x * x = 1) (F2 : ∀ x y, F x y ^ 2 = 1) (hF : F.IsAltercommutative)
    (hd : ∀ x, x ≠ 1 → (F x x : R) = -1) :
    ((∀ a b : TwistedGroupAlgebra F, a * a * b = a * (a * b)) ∧
      ∀ a b : TwistedGroupAlgebra F, a * b * b = a * (b * b)) ↔
      ∀ x y z, x ≠ y → (F x (x * z) * F y (y * z) + F x (y * z) * F y (x * z) : R) = 0 := by
  have cancel : ∀ x z : G, x * (x * z) = z := fun x z => by rw [← mul_assoc, sq, one_mul]
  have hF' := F.isAltercommutative_iff.1 hF
  have F2' : ∀ x y, (F x y : R) * F x y = 1 := fun x y => by
    have e := congrArg Units.val (F2 x y)
    push_cast at e
    linear_combination e
  have asc0 : ∀ x y z : G, associator (of F x 1) (of F y 1) (of F z 1) +
      associator (of F y 1) (of F x 1) (of F z 1) = 0 ↔
      (F x y + F y x : R) * F (x * y) z = F y z * F x (y * z) + F x z * F y (x * z) := by
    intro x y z
    rw [associator_of, associator_of, mul_comm y x, ← of_add, ← of_zero (F := F) (x * y * z), of_inj]
    constructor <;> intro h <;> linear_combination h
  constructor
  · rintro ⟨hl, -⟩
    obtain ⟨p1, p2⟩ := leftAlternative_iff_basis.1 hl
    have a : ∀ x z, x ≠ 1 → (F x (x * z) : R) = -F x z := by
      intro x z hx
      have := p1 x z
      rw [UnitCochain.assoc, div_eq_one, sq, UnitCochain.one_left, mul_one, Units.ext_iff,
        hd x hx] at this
      push_cast at this
      linear_combination (-(F x z : R)) * this - F x (x * z) * F2' x z
    have b : ∀ x y z, x ≠ 1 → y ≠ 1 → x ≠ y →
        (F x (y * z) * F y (x * z) + F x z * F y z : R) = 0 := by
      intro x y z hx hy hxy
      have := (asc0 x y z).1 (p2 x y z)
      rw [hF' x y hx hy hxy, neg_add_cancel, zero_mul] at this
      linear_combination (-(F x z : R) * F x (y * z)) * this
        - F x z * F y z * F2' x (y * z) - F x (y * z) * F y (x * z) * F2' x z
    intro x y z hxy
    rcases eq_or_ne x 1 with rfl | hx
    · have := a y z hxy.symm
      simp only [one_mul, UnitCochain.one_left, Units.val_one]
      linear_combination this
    rcases eq_or_ne y 1 with rfl | hy
    · have := a x z hx
      simp only [one_mul, UnitCochain.one_left, Units.val_one]
      linear_combination this
    rw [a x z hx, a y z hy]
    linear_combination b x y z hx hy hxy
  · intro h
    obtain ⟨a, b⟩ := euclidean_split h
    -- the left law on the basis
    have l1 : ∀ x y, F.assoc x x y = 1 := by
      intro x z
      rcases eq_or_ne x 1 with rfl | hx
      · simp
      rw [UnitCochain.assoc, div_eq_one, sq, UnitCochain.one_left, mul_one, Units.ext_iff, hd x hx,
        Units.val_mul, a x z hx]
      linear_combination F2' x z
    have key : ∀ x y z, x ≠ 1 → y ≠ 1 → x ≠ y →
        (F y z * F x (y * z) + F x z * F y (x * z) : R) = 0 := by
      intro x y z hx hy hxy
      linear_combination (F x z * F x (y * z)) * b x y z hx hy hxy
        - F x z * F y (x * z) * F2' x (y * z) - F y z * F x (y * z) * F2' x z
    have l2 : ∀ x y z : G, associator (of F x 1) (of F y 1) (of F z 1) +
        associator (of F y 1) (of F x 1) (of F z 1) = 0 := by
      intro x y z
      rw [asc0]
      rcases eq_or_ne x 1 with rfl | hx
      · simp; ring
      rcases eq_or_ne y 1 with rfl | hy
      · simp; ring
      rcases eq_or_ne x y with rfl | hxy
      · rw [sq, UnitCochain.one_left, Units.val_one, hd x hx, a x z hx]
        linear_combination 2 * F2' x z
      rw [hF' x y hx hy hxy, key x y z hx hy hxy]; ring
    have hl := leftAlternative_iff_basis.2 ⟨l1, l2⟩
    refine ⟨hl, ?_⟩
    -- the right law follows by applying the diagonal involution
    let s : G → R := fun x => if x = 1 then 1 else -1
    have hs := isStrongInvolution_diag_of (F := F) s sq (if_pos rfl) (fun x hx => if_neg hx) hF
    intro p q
    have e := congrArg (diag F s) (hl (diag F s q) (diag F s p))
    simpa only [hs.anti, hs.invol] using e.symm

/-- **Albuquerque–Majid, Proposition 3.7, the consequences.** If the Euclidean norm makes `R_F[G]` a
composition algebra, then `x ↦ F(x, x) x` is a strong involution and `R_F[G]` is alternative.

Cited result: arxiv-math-9802116v1#proposition:3.7 -/
theorem alternative_of_euclidean [DecidableEq G] (h2 : ∀ r : R, 2 * r = 0 → r = 0) (sq : ∀ x : G, x * x = 1)
    (h : ∀ a b, normForm F (fun _ => 1) (a * b) = normForm F (fun _ => 1) a *
      normForm F (fun _ => 1) b) :
    IsStrongInvolution (diag F fun x => F x x) ∧
      (∀ a b : TwistedGroupAlgebra F, a * a * b = a * (a * b)) ∧
      ∀ a b : TwistedGroupAlgebra F, a * b * b = a * (b * b) := by
  obtain ⟨F2, c⟩ := (euclidean_mul_iff h2 sq).1 h
  obtain ⟨d, hF⟩ := isAltercommutative_of_euclidean F2 c
  exact ⟨isStrongInvolution_diag_of _ sq (by simp) d hF,
    (alternative_iff_of_isAltercommutative sq F2 hF d).2 c⟩

/-- **Albuquerque–Majid, Proposition 3.7, simplicity**, over a commutative ring in which `2` and
`|G| - 2` are invertible: if `R_F[G]` is a composition algebra for the Euclidean norm, its two-sided
ideals are the ideals of `R`, and it is simple if and only if `R` is a field.

Cited result: arxiv-math-9802116v1#proposition:3.7 -/
theorem isSimpleRing_iff_of_euclidean [DecidableEq G] [Nontrivial R] (h2 : IsUnit (2 : R))
    (hG : IsUnit ((Nat.card G : R) - 2)) (sq : ∀ x : G, x * x = 1)
    (h : ∀ a b, normForm F (fun _ => 1) (a * b) = normForm F (fun _ => 1) a *
      normForm F (fun _ => 1) b) :
    Function.Bijective (coeffIdeal F) ∧ (IsSimpleRing (TwistedGroupAlgebra F) ↔ IsField R) :=
  isSimpleRing_iff_of_isStrongInvolution _
    (alternative_of_euclidean (fun _ hr => h2.mul_right_eq_zero.mp hr) sq h).1 h2 hG

/-- **Albuquerque–Majid, Corollary 3.8.** If `x ↦ F(x, x) x` is a strong involution and `F² = 1`,
then `R_F[G]` is alternative if and only if it is a composition algebra for the Euclidean norm.

Cited result: arxiv-math-9802116v1#corollary:3.8 -/
theorem alternative_iff_euclidean [DecidableEq G] [Nontrivial R] (h2 : ∀ r : R, 2 * r = 0 → r = 0)
    (hs : IsStrongInvolution (diag F fun x => (F x x : R))) (F2 : ∀ x y, F x y ^ 2 = 1) :
    ((∀ a b : TwistedGroupAlgebra F, a * a * b = a * (a * b)) ∧
      ∀ a b : TwistedGroupAlgebra F, a * b * b = a * (b * b)) ↔
    ∀ a b, normForm F (fun _ => 1) (a * b) = normForm F (fun _ => 1) a *
      normForm F (fun _ => 1) b := by
  obtain ⟨sq, ⟨-, hd⟩, hF⟩ := (isStrongInvolution_diag_iff _).1 hs
  rw [euclidean_mul_iff h2 sq, alternative_iff_of_isAltercommutative sq F2 hF hd]
  exact ⟨fun h => ⟨F2, h⟩, fun h => h.2⟩

/-- For a strong diagonal involution, `a σ(a) = N(a) 1` with `N(a) = ∑ₓ s(x) F(x, x) aₓ²`. -/
theorem mul_diag_eq_normForm [Nontrivial R] (s : G → R) (h : IsStrongInvolution (diag F s))
    (a : TwistedGroupAlgebra F) :
    a * diag F s a = of F 1 (normForm F (fun x => s x * F x x) a) := by
  rw [mul_diag_eq s h]
  congr 1
  obtain ⟨sq, -, -⟩ := (isStrongInvolution_diag_iff s).1 h
  have gen : ∀ a b : TwistedGroupAlgebra F,
      (a * diag F s b) 1 = diagForm F (fun x => s x * F x x) a b := by
    intro a b
    induction a using induction_linear with
    | zero => simp
    | add a c ha hc => rw [add_mul, add_apply, ha, hc, diagForm_add_left]
    | of x r =>
      have inv : x⁻¹ = x := inv_eq_of_mul_eq_one_left (sq x)
      rw [of_mul_apply, diagForm_of_left, mul_one, inv, diag_apply]; ring
  exact gen a a

/-- **Albuquerque–Majid, Proposition 3.9.** Let `σ(x) = s(x) x` be a strong involution. The norm
`a σ(a)` is multiplicative if and only if
`s(xy) F(x, y)² F(xy, xy) = s(x) s(y) F(x, x) F(y, y)` for all `x, y`, and
`F(x, xz) F(y, yz) F(z, z) s(z) + F(x, yz) F(y, xz) F(xyz, xyz) s(xyz) = 0` for all `z` and `x ≠ y`.

Cited result: arxiv-math-9802116v1#proposition:3.9 -/
theorem mul_diag_mul_iff [DecidableEq G] [Nontrivial R] (h2 : ∀ r : R, 2 * r = 0 → r = 0) (s : G → R)
    (h : IsStrongInvolution (diag F s)) :
    (∀ a b : TwistedGroupAlgebra F,
      a * b * diag F s (a * b) = a * diag F s a * (b * diag F s b)) ↔
    (∀ x y, s (x * y) * (F x y : R) ^ 2 * F (x * y) (x * y) = s x * s y * F x x * F y y) ∧
    ∀ x y z, x ≠ y →
      (F x (x * z) * F y (y * z) * F z z * s z +
        F x (y * z) * F y (x * z) * F (x * y * z) (x * y * z) * s (x * y * z) : R) = 0 := by
  obtain ⟨sq, -, -⟩ := (isStrongInvolution_diag_iff s).1 h
  simp only [mul_diag_eq_normForm s h, of_mul_of, mul_one, UnitCochain.one_left, Units.val_one,
    of_inj]
  rw [normForm_mul_iff_of_sq _ h2 sq]
  refine and_congr (forall₂_congr fun x y => ?_) (forall₃_congr fun x y z => imp_congr_right
    fun _ => ?_)
  · constructor <;> intro h <;> linear_combination h
  · constructor <;> intro h <;> linear_combination h

end Comm

end TwistedGroupAlgebra
