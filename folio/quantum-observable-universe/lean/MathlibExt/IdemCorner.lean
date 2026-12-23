import Mathlib.RingTheory.Idempotents
import Mathlib.GroupTheory.Submonoid.Centralizer

/-!
# The corner of an idempotent of a monoid, and restricting a representation to it

Mathlib's `IsIdempotentElem.Corner` (`Mathlib.RingTheory.Idempotents`) is the corner `e R e` of an
idempotent, with semiring and ring structures. This file adds what holds over any **monoid** `R`:

* `instMonoidCorner`: the corner is a monoid with identity `e` and the multiplication of `R`
  (over a ring it is the monoid of Mathlib's ring structure, definitionally);
* `toCorner`: `x ↦ x e` is a monoid homomorphism from the centraliser of `e` to the corner;
* `cornerHom`: a monoid homomorphism `f : G →* R` whose values commute with `e` restricts to
  `g ↦ f(g) e`, a homomorphism into the corner, for any monoid `G`;
* `cornerUnitsHom`: for a group `G` and `f : G →* Rˣ`, the same into the units of the corner.

So a representation that commutes with an idempotent gives a representation of `G` on the
corner algebra `e R e` (which is `End(e V)` when `R = End V`).

Any monoid; no ring structure, no division, no analysis.
-/

set_option autoImplicit false

namespace IsIdempotentElem

variable {R : Type*} [Monoid R] {e : R} (he : IsIdempotentElem e)

/-- The corner of an idempotent of a monoid is a monoid with identity `e`. -/
instance instMonoidCorner : Monoid he.Corner where
  mul x y := ⟨x.1 * y.1, (Subsemigroup.corner e).mul_mem x.2 y.2⟩
  one := ⟨e, (Subsemigroup.mem_corner_iff he).2 ⟨he.eq, he.eq⟩⟩
  mul_assoc x y z := Subtype.ext (mul_assoc x.1 y.1 z.1)
  one_mul x := Subtype.ext ((Subsemigroup.mem_corner_iff he).1 x.2).1
  mul_one x := Subtype.ext ((Subsemigroup.mem_corner_iff he).1 x.2).2

/-- `x ↦ x e` from the centraliser of `e` to its corner is a monoid homomorphism. -/
def toCorner : Submonoid.centralizer ({e} : Set R) →* he.Corner where
  toFun x := ⟨x.1 * e, (Subsemigroup.mem_corner_iff he).2
    ⟨by rw [← mul_assoc, (Submonoid.mem_centralizer_iff.1 x.2 e rfl), mul_assoc, he.eq],
     by rw [mul_assoc, he.eq]⟩⟩
  map_one' := Subtype.ext (one_mul e)
  map_mul' x y := Subtype.ext <| by
    show x.1 * y.1 * e = x.1 * e * (y.1 * e)
    rw [mul_assoc x.1 e, ← mul_assoc e, Submonoid.mem_centralizer_iff.1 y.2 e rfl,
      mul_assoc y.1, he.eq, mul_assoc]

/-- **Restriction to the corner** of any monoid hom whose values commute with `e`:
`g ↦ f(g) e`. -/
def cornerHom {G : Type*} [Monoid G] (f : G →* R) (hf : ∀ g, Commute e (f g)) :
    G →* he.Corner :=
  he.toCorner.comp
    (f.codRestrict _ fun g => Submonoid.mem_centralizer_iff.2 fun _ h => h ▸ (hf g).eq)

@[simp] theorem cornerHom_apply {G : Type*} [Monoid G] (f : G →* R)
    (hf : ∀ g, Commute e (f g)) (g : G) : (he.cornerHom f hf g).1 = f g * e := rfl

/-- **Restriction of a group representation to the corner**, into the corner's units. -/
def cornerUnitsHom {G : Type*} [Group G] (f : G →* Rˣ) (hf : ∀ g, Commute e (f g : R)) :
    G →* he.Cornerˣ :=
  (Units.map (he.cornerHom ((Units.coeHom R).comp f) hf)).comp (toUnits : G ≃* Gˣ).toMonoidHom

end IsIdempotentElem
