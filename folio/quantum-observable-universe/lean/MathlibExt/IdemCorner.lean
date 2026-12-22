import Mathlib.Algebra.Ring.Idempotent
import Mathlib.Algebra.Group.Units.Hom
import Mathlib.Algebra.Group.Commute.Units

/-!
# The corner `e R e` of an idempotent, and restricting a representation to it

For an idempotent `e` of any monoid `R`, the **corner**
`IdemCorner e = {x | e x = x = x e}` is a monoid with identity `e` and the multiplication of `R`.
A homomorphism `f : G →* Rˣ` from a group whose values commute with `e` restricts to it:
`cornerHom f hf : G →* (IdemCorner e)ˣ`, `g ↦ f(g) e`. This is how a representation that commutes
with a projection gives a representation on the projection's image, stated once for any monoid.

Used for the Drinfeld–Kohno spin-`j` comparison (bean `qou-86jb`): the spin-`j` KZ braid
representation commutes with the block symmetriser (`kzBraidRepBlock_comm_innerSym`), whose
normalisation is an idempotent wherever `(bl!)^m` is invertible (`innerSym_mul_self`).

Any monoid; no ring structure, no division, no analysis.
-/

set_option autoImplicit false

variable {R : Type*} [Monoid R]

/-- The corner of `e`: elements absorbed by `e` on both sides. -/
def IdemCorner (e : R) : Type _ := {x : R // e * x = x ∧ x * e = x}

namespace IdemCorner

variable {e : R}

instance [he : Fact (IsIdempotentElem e)] : Monoid (IdemCorner e) where
  mul x y := ⟨x.1 * y.1, by rw [← mul_assoc, x.2.1], by rw [mul_assoc, y.2.2]⟩
  one := ⟨e, he.out, he.out⟩
  mul_assoc x y z := Subtype.ext (mul_assoc x.1 y.1 z.1)
  one_mul x := Subtype.ext x.2.1
  mul_one x := Subtype.ext x.2.2

variable [Fact (IsIdempotentElem e)]

@[simp] theorem val_mul (x y : IdemCorner e) : (x * y).1 = x.1 * y.1 := rfl
@[simp] theorem val_one : (1 : IdemCorner e).1 = e := rfl

/-- `x e` lies in the corner when `x` commutes with `e`. -/
def ofCommute (x : R) (hx : Commute e x) : IdemCorner e :=
  ⟨x * e, by rw [← mul_assoc, hx.eq, mul_assoc, (Fact.out : IsIdempotentElem e).eq],
    by rw [mul_assoc, (Fact.out : IsIdempotentElem e).eq]⟩

theorem ofCommute_mul (x y : R) (hx : Commute e x) (hy : Commute e y) :
    ofCommute x hx * ofCommute y hy = ofCommute (x * y) (hx.mul_right hy) := by
  apply Subtype.ext
  show x * e * (y * e) = x * y * e
  rw [← mul_assoc, mul_assoc x e y, hy.eq, ← mul_assoc, mul_assoc (x * y) e e,
    (Fact.out : IsIdempotentElem e).eq]

/-- **Restriction of a representation to the corner of an idempotent it commutes with**:
`g ↦ f(g) e`, a homomorphism into the units of `e R e`. -/
def cornerHom {G : Type*} [Group G] (f : G →* Rˣ) (hf : ∀ g, Commute e (f g : R)) :
    G →* (IdemCorner e)ˣ where
  toFun g :=
    { val := ofCommute (f g) (hf g)
      inv := ofCommute (f g⁻¹) (hf g⁻¹)
      val_inv := by
        rw [ofCommute_mul]; apply Subtype.ext
        show (f g : R) * (f g⁻¹ : R) * e = e
        rw [← Units.val_mul, ← map_mul, mul_inv_cancel, map_one, Units.val_one, one_mul]
      inv_val := by
        rw [ofCommute_mul]; apply Subtype.ext
        show (f g⁻¹ : R) * (f g : R) * e = e
        rw [← Units.val_mul, ← map_mul, inv_mul_cancel, map_one, Units.val_one, one_mul] }
  map_one' := by
    apply Units.ext; apply Subtype.ext
    show (f 1 : R) * e = e
    rw [map_one, Units.val_one, one_mul]
  map_mul' g h := by
    apply Units.ext
    refine (ofCommute_mul (e := e) (f g) (f h) (hf g) (hf h)).trans ?_ |>.symm
    apply Subtype.ext
    show (f g : R) * (f h : R) * e = (f (g * h) : R) * e
    rw [map_mul, Units.val_mul]

@[simp] theorem cornerHom_apply {G : Type*} [Group G] (f : G →* Rˣ)
    (hf : ∀ g, Commute e (f g : R)) (g : G) : ((cornerHom f hf g : (IdemCorner e)ˣ) : IdemCorner e).1 =
      (f g : R) * e := rfl

end IdemCorner
