import Mathlib.Algebra.Ring.Associator
import Mathlib.Data.Finsupp.SMul
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Algebra.Module.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

set_option backward.isDefEq.respectTransparency false

/-!
# Twisted group algebras `R_F[G]`

For a group `G` and a 2-cochain `F : G × G → Rˣ` with `F(1, x) = 1 = F(x, 1)`, the twisted group
algebra is the free module on `G` with the product `x · y = F(x, y) xy`. It is unital, but in general
neither associative nor commutative. The failure of associativity is the coboundary
`φ(x, y, z) = F(x, y) F(xy, z) / (F(y, z) F(x, yz))`, and for commutative `G` the failure of
commutativity is `R(x, y) = F(x, y) / F(y, x)`.

Everything here holds over an arbitrary commutative ring `R`.

* `TwistedGroupAlgebra.mul_assoc_of_homogeneous` : `(a b) c = φ(|a|, |b|, |c|) a (b c)`;
* `UnitCochain.assoc_cocycle` : `φ` is a 3-cocycle;
* `TwistedGroupAlgebra.assoc_iff`, `TwistedGroupAlgebra.comm_iff` : the algebra is associative iff
  `φ = 1`, and commutative iff `F` is symmetric.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 2
(arXiv:math/9802116).
-/

set_option autoImplicit false

/-- A normalised 2-cochain on `G` with values in the units of `R`. -/
structure UnitCochain (G R : Type*) [MulOneClass G] [Monoid R] where
  /-- The values. -/
  toFun : G → G → Rˣ
  one_left' : ∀ x, toFun 1 x = 1
  one_right' : ∀ x, toFun x 1 = 1

namespace UnitCochain

variable {G R : Type*}

instance [MulOneClass G] [Monoid R] : CoeFun (UnitCochain G R) (fun _ => G → G → Rˣ) :=
  ⟨UnitCochain.toFun⟩

@[simp] theorem one_left [MulOneClass G] [Monoid R] (F : UnitCochain G R) (x : G) : F 1 x = 1 :=
  F.one_left' x

@[simp] theorem one_right [MulOneClass G] [Monoid R] (F : UnitCochain G R) (x : G) : F x 1 = 1 :=
  F.one_right' x

@[ext] theorem ext [MulOneClass G] [Monoid R] {F F' : UnitCochain G R}
    (h : ∀ x y, F x y = F' x y) : F = F' := by
  cases F; cases F'; congr; funext x y; exact h x y

/-- The associativity cocycle `φ(x, y, z) = F(x, y) F(xy, z) / (F(y, z) F(x, yz))`. -/
def assoc [Monoid G] [CommMonoid R] (F : UnitCochain G R) (x y z : G) : Rˣ :=
  F x y * F (x * y) z / (F y z * F x (y * z))

/-- The commutativity factor `R(x, y) = F(x, y) / F(y, x)`. -/
def braid [MulOneClass G] [CommMonoid R] (F : UnitCochain G R) (x y : G) : Rˣ := F x y / F y x

section
variable [Monoid G] [CommMonoid R] (F : UnitCochain G R)

theorem assoc_mul (x y z : G) : F.assoc x y z * (F y z * F x (y * z)) = F x y * F (x * y) z :=
  div_mul_cancel _ _

@[simp] theorem assoc_one_left (y z : G) : F.assoc 1 y z = 1 := by simp [assoc]
@[simp] theorem assoc_one_mid (x z : G) : F.assoc x 1 z = 1 := by simp [assoc]
@[simp] theorem assoc_one_right (x y : G) : F.assoc x y 1 = 1 := by simp [assoc]

/-- `φ` is a 3-cocycle: equation (9) of the paper. -/
theorem assoc_cocycle (x y z w : G) :
    F.assoc y z w * F.assoc x (y * z) w * F.assoc x y z =
      F.assoc x y (z * w) * F.assoc (x * y) z w := by
  simp only [assoc, mul_assoc, div_eq_mul_inv, mul_inv]
  have h : ∀ a b c d e f g h i j : Rˣ,
      a * (b * (c⁻¹ * d⁻¹)) * (e * (f * (b⁻¹ * g⁻¹)) * (h * (i * (a⁻¹ * e⁻¹)))) =
      h * (j * (d⁻¹ * g⁻¹)) * (i * (f * (c⁻¹ * j⁻¹))) := by
    intro a b c d e f g h i j
    have : ∀ u v : Rˣ, u * v⁻¹ = u / v := fun u v => (div_eq_mul_inv u v).symm
    apply mul_right_cancel (b := a * b * c * d * e * g * j)
    calc _ = (a * a⁻¹) * (b * b⁻¹) * (c * c⁻¹) * (d * d⁻¹) * (e * e⁻¹) * (g * g⁻¹)
          * (a * b * e * f * h * i * j) := by ac_rfl
      _ = (c * c⁻¹) * (d * d⁻¹) * (g * g⁻¹) * (j * j⁻¹) * (a * b * e * f * h * i * j) := by simp
      _ = _ := by ac_rfl
  simpa only [mul_assoc] using h (F y z) (F (y * z) w) (F z w) (F y (z * w)) (F x (y * z))
    (F (x * (y * z)) w) (F x (y * (z * w))) (F x y) (F (x * y) z) (F (x * y) (z * w))

end

section
variable [MulOneClass G] [CommMonoid R] (F : UnitCochain G R)

theorem braid_mul (x y : G) : F.braid x y * F y x = F x y := div_mul_cancel _ _
@[simp] theorem braid_self (x : G) : F.braid x x = 1 := div_self' _
@[simp] theorem braid_one_left (x : G) : F.braid 1 x = 1 := by simp [braid]
@[simp] theorem braid_one_right (x : G) : F.braid x 1 = 1 := by simp [braid]

/-- The braiding is symmetric: `R(x, y) R(y, x) = 1`. -/
theorem braid_mul_braid (x y : G) : F.braid x y * F.braid y x = 1 := by simp [braid]

theorem braid_eq_one_iff (x y : G) : F.braid x y = 1 ↔ F x y = F y x := div_eq_one

end

/-- The first hexagon identity, equation (10) of the paper. -/
theorem braid_mul_left [CommMonoid G] [CommMonoid R] (F : UnitCochain G R) (x y z : G) :
    F.braid (x * y) z * F.assoc x z y =
      F.braid x z * F.braid y z * (F.assoc z x y * F.assoc x y z) := by
  have h1 := F.assoc_mul x z y
  have h2 := F.assoc_mul z x y
  have h3 := F.assoc_mul x y z
  have r1 := F.braid_mul (x * y) z
  have r2 := F.braid_mul x z
  have r3 := F.braid_mul y z
  rw [mul_comm z y] at h1
  rw [mul_comm z x] at h2
  apply mul_right_cancel (b := F z (x * y) * (F z y * F x (y * z)) * F x y)
  calc _ = (F.braid (x * y) z * F z (x * y)) * (F.assoc x z y * (F z y * F x (y * z))) * F x y := by
        ac_rfl
    _ = F (x * y) z * (F x z * F (x * z) y) * F x y := by rw [r1, h1]
    _ = (F x y * F (x * y) z) * (F x z * F (x * z) y) := by ac_rfl
    _ = (F.assoc x y z * (F y z * F x (y * z))) * ((F.braid x z * F z x) * F (x * z) y) := by
        rw [h3, r2]
    _ = (F.assoc x y z * ((F.braid y z * F z y) * F x (y * z))) *
          (F.braid x z * (F z x * F (x * z) y)) := by rw [r3]; ac_rfl
    _ = (F.assoc x y z * ((F.braid y z * F z y) * F x (y * z))) *
          (F.braid x z * (F.assoc z x y * (F x y * F z (x * y)))) := by rw [h2]
    _ = _ := by ac_rfl

/-- The second hexagon identity, equation (10) of the paper. -/
theorem braid_mul_right [CommMonoid G] [CommMonoid R] (F : UnitCochain G R) (x y z : G) :
    F.braid x (y * z) * (F.assoc y z x * F.assoc x y z) =
      F.braid x z * F.braid x y * F.assoc y x z := by
  have h := F.braid_mul_left y z x
  have e : ∀ u v, F.braid u v = (F.braid v u)⁻¹ := fun u v =>
    eq_inv_of_mul_eq_one_left (F.braid_mul_braid u v)
  rw [e x (y * z), e x z, e x y]
  apply mul_left_cancel (a := F.braid (y * z) x * (F.braid y x * F.braid z x))
  calc _ = (F.braid (y * z) x * (F.braid (y * z) x)⁻¹) *
        (F.braid y x * F.braid z x * (F.assoc x y z * F.assoc y z x)) := by ac_rfl
    _ = F.braid (y * z) x * F.assoc y x z := by rw [mul_inv_cancel, one_mul, ← h]
    _ = (F.braid y x * (F.braid y x)⁻¹) * (F.braid z x * (F.braid z x)⁻¹) *
        (F.braid (y * z) x * F.assoc y x z) := by simp
    _ = _ := by ac_rfl

end UnitCochain

/-- The twisted group algebra: the free module on `G` with the product `x · y = F(x, y) xy`. -/
def TwistedGroupAlgebra {G R : Type*} [MulOneClass G] [CommRing R] (_F : UnitCochain G R) :=
  G →₀ R

namespace TwistedGroupAlgebra

variable {G R : Type*} [CommRing R]

section Magma
variable [MulOneClass G] (F : UnitCochain G R)

noncomputable instance : AddCommGroup (TwistedGroupAlgebra F) := inferInstanceAs (AddCommGroup (G →₀ R))
noncomputable instance : Module R (TwistedGroupAlgebra F) := inferInstanceAs (Module R (G →₀ R))
instance : FunLike (TwistedGroupAlgebra F) G R := inferInstanceAs (FunLike (G →₀ R) G R)

/-- The multiple `r x` of the basis element `x ∈ G`. -/
noncomputable def of (x : G) (r : R) : TwistedGroupAlgebra F := (Finsupp.single x r : G →₀ R)

variable {F}

@[ext] theorem ext {a b : TwistedGroupAlgebra F} (h : ∀ x, a x = b x) : a = b :=
  Finsupp.ext (f := (a : G →₀ R)) (g := b) h

@[simp] theorem add_apply (a b : TwistedGroupAlgebra F) (x : G) : (a + b) x = a x + b x := rfl
@[simp] theorem sub_apply (a b : TwistedGroupAlgebra F) (x : G) : (a - b) x = a x - b x := rfl
@[simp] theorem neg_apply (a : TwistedGroupAlgebra F) (x : G) : (-a) x = -a x := rfl
@[simp] theorem zero_apply (x : G) : (0 : TwistedGroupAlgebra F) x = 0 := rfl
@[simp] theorem smul_apply (r : R) (a : TwistedGroupAlgebra F) (x : G) : (r • a) x = r * a x := rfl

@[simp] theorem of_self (x : G) (r : R) : of F x r x = r := Finsupp.single_eq_same

theorem of_ne {x y : G} (h : y ≠ x) (r : R) : of F x r y = 0 := Finsupp.single_eq_of_ne h

@[simp] theorem of_zero (x : G) : of F x 0 = 0 := Finsupp.single_zero x

theorem of_add (x : G) (r s : R) : of F x (r + s) = of F x r + of F x s := Finsupp.single_add x r s

theorem of_neg (x : G) (r : R) : of F x (-r) = -of F x r := Finsupp.single_neg x r

theorem of_sub (x : G) (r s : R) : of F x (r - s) = of F x r - of F x s := Finsupp.single_sub x r s

@[simp] theorem smul_of (r : R) (x : G) (s : R) : r • of F x s = of F x (r * s) :=
  Finsupp.smul_single' r x s

theorem of_inj {x : G} {r s : R} : of F x r = of F x s ↔ r = s :=
  ⟨fun h => by simpa using congrArg (fun a => a x) h, fun h => h ▸ rfl⟩

/-- To prove a statement for all elements, prove it for `0`, for sums and for multiples of basis
elements. -/
theorem induction_linear {p : TwistedGroupAlgebra F → Prop} (a : TwistedGroupAlgebra F)
    (zero : p 0) (add : ∀ a b, p a → p b → p (a + b)) (of : ∀ x r, p (of F x r)) : p a :=
  Finsupp.induction_linear (motive := p) a zero add of

noncomputable instance : Mul (TwistedGroupAlgebra F) :=
  ⟨fun a b => Finsupp.sum (α := G) (M := R) a fun x r => Finsupp.sum (α := G) (M := R) b fun y s =>
    of F (x * y) (r * s * F x y)⟩

theorem mul_def (a b : TwistedGroupAlgebra F) :
    a * b = Finsupp.sum (α := G) (M := R) a fun x r => Finsupp.sum (α := G) (M := R) b fun y s =>
      of F (x * y) (r * s * F x y) := rfl

@[simp] theorem of_mul_of (x y : G) (r s : R) :
    of F x r * of F y s = of F (x * y) (r * s * F x y) := by
  rw [mul_def, of, of, Finsupp.sum_single_index, Finsupp.sum_single_index] <;> simp

noncomputable instance : NonUnitalNonAssocRing (TwistedGroupAlgebra F) :=
  { (inferInstance : AddCommGroup (TwistedGroupAlgebra F)),
    (inferInstance : Mul (TwistedGroupAlgebra F)) with
    left_distrib := fun a b c => by
      simp only [mul_def]
      rw [← Finsupp.sum_add]
      refine Finsupp.sum_congr fun x _ => ?_
      exact Finsupp.sum_add_index' (fun y => by simp) (fun y s t => by rw [mul_add, add_mul, of_add])
    right_distrib := fun a b c => by
      simp only [mul_def]
      refine Finsupp.sum_add_index' (fun y => by simp) (fun y s t => ?_)
      rw [← Finsupp.sum_add]
      refine Finsupp.sum_congr fun x _ => ?_
      rw [add_mul, add_mul, of_add]
    zero_mul := fun a => by rw [mul_def]; exact Finsupp.sum_zero_index
    mul_zero := fun a => by
      rw [mul_def]
      exact Finset.sum_eq_zero fun x _ => Finsupp.sum_zero_index }

noncomputable instance : One (TwistedGroupAlgebra F) := ⟨of F 1 1⟩

theorem one_def : (1 : TwistedGroupAlgebra F) = of F 1 1 := rfl

noncomputable instance : NonAssocRing (TwistedGroupAlgebra F) :=
  { (inferInstance : NonUnitalNonAssocRing (TwistedGroupAlgebra F)),
    (inferInstance : One (TwistedGroupAlgebra F)) with
    one_mul := fun a => by
      induction a using induction_linear with
      | zero => exact mul_zero _
      | add a b ha hb => rw [mul_add, ha, hb]
      | of x r => simp [one_def]
    mul_one := fun a => by
      induction a using induction_linear with
      | zero => exact zero_mul _
      | add a b ha hb => rw [add_mul, ha, hb]
      | of x r => simp [one_def] }

instance : IsScalarTower R (TwistedGroupAlgebra F) (TwistedGroupAlgebra F) :=
  ⟨fun r a b => by
    simp only [smul_eq_mul]
    induction a using induction_linear with
    | zero => simp
    | add a a' ha ha' => (try simp only [smul_add, add_mul, ha, ha'])
    | of x s =>
      induction b using induction_linear with
      | zero => simp
      | add b b' hb hb' => (try simp only [smul_add, mul_add, hb, hb'])
      | of y t => simp only [smul_of, of_mul_of]; congr 1; ring⟩

instance : SMulCommClass R (TwistedGroupAlgebra F) (TwistedGroupAlgebra F) :=
  ⟨fun r a b => by
    simp only [smul_eq_mul]
    induction a using induction_linear with
    | zero => (try simp)
    | add a a' ha ha' => (try simp only [smul_add, add_mul, ha, ha'])
    | of x s =>
      induction b using induction_linear with
      | zero => simp
      | add b b' hb hb' => (try simp only [smul_add, mul_add, hb, hb'])
      | of y t => simp only [smul_of, of_mul_of]; congr 1; ring⟩

/-- `r · 1` acts as the scalar `r`. -/
theorem of_one_mul (r : R) (a : TwistedGroupAlgebra F) : of F 1 r * a = r • a := by
  rw [← mul_one r, ← smul_of, ← one_def, smul_mul_assoc, one_mul, mul_one]

theorem mul_of_one (r : R) (a : TwistedGroupAlgebra F) : a * of F 1 r = r • a := by
  rw [← mul_one r, ← smul_of, ← one_def, mul_smul_comm, mul_one, mul_one]

variable (F) in
/-- Homogeneous elements of degree `x`: the multiples of `x`. -/
def IsHomogeneous (x : G) (a : TwistedGroupAlgebra F) : Prop := ∃ r, a = of F x r

/-- The product adds degrees. -/
theorem IsHomogeneous.mul {x y : G} {a b : TwistedGroupAlgebra F} (ha : IsHomogeneous F x a)
    (hb : IsHomogeneous F y b) : IsHomogeneous F (x * y) (a * b) := by
  obtain ⟨r, rfl⟩ := ha
  obtain ⟨s, rfl⟩ := hb
  exact ⟨_, of_mul_of ..⟩

end Magma

section Monoid
variable [Monoid G] {F : UnitCochain G R}

theorem of_mul_of_mul_of (x y z : G) (r s t : R) :
    of F x r * of F y s * of F z t =
      (F.assoc x y z : R) • (of F x r * (of F y s * of F z t)) := by
  simp only [of_mul_of, smul_of, mul_assoc x y z]
  congr 1
  have h := congrArg Units.val (F.assoc_mul x y z)
  push_cast at h
  linear_combination -(r * s * t) * h

/-- **Albuquerque–Majid, Corollary 2.4.** `R_F[G]` is a `G`-graded quasialgebra with the coboundary
associator: `(a b) c = φ(|a|, |b|, |c|) a (b c)` for homogeneous `a`, `b`, `c`.

Cited result: arxiv-math-9802116v1#corollary:2.4 -/
theorem mul_assoc_of_homogeneous {x y z : G} {a b c : TwistedGroupAlgebra F}
    (ha : IsHomogeneous F x a) (hb : IsHomogeneous F y b) (hc : IsHomogeneous F z c) :
    a * b * c = (F.assoc x y z : R) • (a * (b * c)) := by
  obtain ⟨r, rfl⟩ := ha
  obtain ⟨s, rfl⟩ := hb
  obtain ⟨t, rfl⟩ := hc
  exact of_mul_of_mul_of ..

/-- `R_F[G]` is associative exactly when `φ = 1`. -/
theorem assoc_iff :
    (∀ a b c : TwistedGroupAlgebra F, a * b * c = a * (b * c)) ↔ ∀ x y z, F.assoc x y z = 1 := by
  constructor
  · intro h x y z
    have h1 := h (of F x 1) (of F y 1) (of F z 1)
    simp only [of_mul_of, mul_assoc x y z, of_inj, one_mul, mul_one] at h1
    rw [UnitCochain.assoc, div_eq_one, Units.ext_iff]
    simpa using h1
  · intro h a b c
    induction a using induction_linear with
    | zero => (try simp)
    | add a a' ha ha' => (try simp only [add_mul, ha, ha'])
    | of x r =>
    induction b using induction_linear with
    | zero => (try simp)
    | add b b' hb hb' => (try simp only [add_mul, mul_add, hb, hb'])
    | of y s =>
    induction c using induction_linear with
    | zero => simp
    | add c c' hc hc' => (try simp only [mul_add, hc, hc'])
    | of z t => rw [of_mul_of_mul_of, h, Units.val_one, one_smul]

end Monoid

section Group
variable [Group G] {F : UnitCochain G R}

theorem mul_of_apply (a : TwistedGroupAlgebra F) (y z : G) (s : R) :
    (a * of F y s) z = a (z * y⁻¹) * s * F (z * y⁻¹) y := by
  induction a using induction_linear with
  | zero => simp
  | add a b ha hb => rw [add_mul, add_apply, ha, hb, add_apply]; ring
  | of x r =>
    rw [of_mul_of]
    rcases eq_or_ne (z * y⁻¹) x with rfl | h
    · rw [inv_mul_cancel_right, of_self, of_self]
    · rw [of_ne h, of_ne (fun e => h (by rw [e, mul_inv_cancel_right])), zero_mul, zero_mul]

theorem of_mul_apply (a : TwistedGroupAlgebra F) (x z : G) (r : R) :
    (of F x r * a) z = r * a (x⁻¹ * z) * F x (x⁻¹ * z) := by
  induction a using induction_linear with
  | zero => simp
  | add a b ha hb => rw [mul_add, add_apply, ha, hb, add_apply]; ring
  | of y s =>
    rw [of_mul_of]
    rcases eq_or_ne (x⁻¹ * z) y with rfl | h
    · rw [mul_inv_cancel_left, of_self, of_self]
    · rw [of_ne h, of_ne (fun e => h (by rw [e, inv_mul_cancel_left])), mul_zero, zero_mul]

end Group

section Comm
variable [CommMonoid G] {F : UnitCochain G R}

/-- **Albuquerque–Majid, Proposition 2.5**, on homogeneous elements: `a b = R(|a|, |b|) b a`. -/
theorem mul_comm_of_homogeneous {x y : G} {a b : TwistedGroupAlgebra F}
    (ha : IsHomogeneous F x a) (hb : IsHomogeneous F y b) :
    a * b = (F.braid x y : R) • (b * a) := by
  obtain ⟨r, rfl⟩ := ha
  obtain ⟨s, rfl⟩ := hb
  simp only [of_mul_of, smul_of, mul_comm y x]
  congr 1
  have h := congrArg Units.val (F.braid_mul x y)
  push_cast at h
  linear_combination -(r * s) * h

/-- `R_F[G]` is commutative exactly when `F` is symmetric. -/
theorem comm_iff :
    (∀ a b : TwistedGroupAlgebra F, a * b = b * a) ↔ ∀ x y, F x y = F y x := by
  constructor
  · intro h x y
    have h1 := h (of F x 1) (of F y 1)
    simp only [of_mul_of, mul_comm y x, of_inj, one_mul] at h1
    exact Units.ext h1
  · intro h a b
    induction a using induction_linear with
    | zero => (try simp)
    | add a a' ha ha' => (try simp only [add_mul, mul_add, ha, ha'])
    | of x r =>
    induction b using induction_linear with
    | zero => (try simp)
    | add b b' hb hb' => (try simp only [add_mul, mul_add, hb, hb'])
    | of y s => simp only [of_mul_of, mul_comm y x, h x y, mul_comm r s]

end Comm

end TwistedGroupAlgebra
