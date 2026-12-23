import QOU.Core.HyperbolicVolume.SL2

set_option autoImplicit false

/-!
# The entries of an element of `SL₂(ℂ)`

An element of `SL₂(ℂ)` is determined by its four entries (`entries_injective`), which are the solutions of
`ad - bc = 1` (`range_entries`). Products and inverses are polynomial in the entries (`entries_mul`,
`entries_inv`).
-/

noncomputable section

namespace QOU.HyperbolicVolume

/-- The four entries of an element of `SL₂(ℂ)`. -/
def entries (g : SL2) : ℂ × ℂ × ℂ × ℂ := (e00 (ent g), e01 (ent g), e10 (ent g), e11 (ent g))

theorem entries_injective : Function.Injective entries := fun g h e => by
  simp only [entries, Prod.mk.injEq] at e
  exact SL_ext e.1 e.2.1 e.2.2.1 e.2.2.2

theorem range_entries :
    Set.range entries = {x : ℂ × ℂ × ℂ × ℂ | x.1 * x.2.2.2 - x.2.1 * x.2.2.1 = 1} := by
  ext x
  constructor
  · rintro ⟨g, rfl⟩; exact det_SL g
  · intro hx
    exact ⟨mkSL _ _ _ _ hx, by simp [entries, ent_mkSL]⟩

theorem entries_mul (g h : SL2) : entries (g * h) =
    ((entries g).1 * (entries h).1 + (entries g).2.1 * (entries h).2.2.1,
      (entries g).1 * (entries h).2.1 + (entries g).2.1 * (entries h).2.2.2,
      (entries g).2.2.1 * (entries h).1 + (entries g).2.2.2 * (entries h).2.2.1,
      (entries g).2.2.1 * (entries h).2.1 + (entries g).2.2.2 * (entries h).2.2.2) := by
  simp [entries, ent_mul, e00_mul, e01_mul, e10_mul, e11_mul]

theorem entries_inv (g : SL2) : entries g⁻¹ =
    ((entries g).2.2.2, -(entries g).2.1, -(entries g).2.2.1, (entries g).1) := by
  have hi : g⁻¹ = mkSL (e11 (ent g)) (-e01 (ent g)) (-e10 (ent g)) (e00 (ent g))
      (by linear_combination det_SL g) := inv_eq_of_mul_eq_one_right (by
    have hd := det_SL g
    refine SL_ext ?_ ?_ ?_ ?_ <;>
      simp only [ent_mul, ent_mkSL, ent_one, e00_mul, e01_mul, e10_mul, e11_mul, e00_ofE, e01_ofE,
        e10_ofE, e11_ofE, e00_one, e01_one, e10_one, e11_one]
    · linear_combination hd
    · ring
    · ring
    · linear_combination hd)
  rw [hi]; simp [entries, ent_mkSL]

end QOU.HyperbolicVolume
