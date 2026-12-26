import QOU.Core.HyperbolicVolume.SL2

set_option autoImplicit false

/-!
# The entries of an element of `SL₂`

Over a commutative ring, an element of `SL₂` is determined by its four entries (`entries_injective`), which are the solutions of
`ad - bc = 1` (`range_entries`). Products and inverses are polynomial in the entries (`entries_mul`,
`entries_inv`).
-/

namespace QOU.HyperbolicVolume

variable {R : Type*} [CommRing R]

/-- The four entries of an element of `SL₂(R)`. -/
def entries (g : SLtwo R) : R × R × R × R := (e00 (ent g), e01 (ent g), e10 (ent g), e11 (ent g))

theorem entries_injective : Function.Injective (entries (R := R)) := fun g h e => by
  simp only [entries, Prod.mk.injEq] at e
  exact SL_ext e.1 e.2.1 e.2.2.1 e.2.2.2

theorem range_entries :
    Set.range (entries (R := R)) = {x : R × R × R × R | x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1} := by
  ext x
  constructor
  · rintro ⟨g, rfl⟩; exact det_SL g
  · intro hx
    exact ⟨mkSL _ _ _ _ hx, by simp [entries, ent_mkSL]⟩

theorem entries_mul (g h : SLtwo R) : entries (g * h) =
    ((entries g).1 * (entries h).1 + (entries g).2.1 * (entries h).2.2.1,
      (entries g).1 * (entries h).2.1 + (entries g).2.1 * (entries h).2.2.2,
      (entries g).2.2.1 * (entries h).1 + (entries g).2.2.2 * (entries h).2.2.1,
      (entries g).2.2.1 * (entries h).2.1 + (entries g).2.2.2 * (entries h).2.2.2) := by
  simp [entries, ent_mul, e00_mul, e01_mul, e10_mul, e11_mul]

theorem entries_inv (g : SLtwo R) : entries g⁻¹ =
    ((entries g).2.2.2, -(entries g).2.1, -(entries g).2.2.1, (entries g).1) := rfl

end QOU.HyperbolicVolume
