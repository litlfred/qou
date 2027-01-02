/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.IntegralSplitting

set_option autoImplicit false

/-!
# The product of a group that splits over the integers with a group of two elements

`signed`: if `W_r` are the representations of an `IntegralSplitting` of `G`, then `W_r⁺` and `W_r⁻` are those of `G × {1, -1}`. The element
`-1` acts by `1` and by `-1`.
-/

namespace MathlibExt.IntegralSplitting

variable {G : Type*} [Group G] [Fintype G] {ι : Type*} [Fintype ι] (S : IntegralSplitting G ι)

/-- The two characters of `{1, -1}`. -/
def par (ε : Fin 2) (s : ℤˣ) : ℤ := if ε = 0 then 1 else (s : ℤ)

theorem par_mul (ε : Fin 2) (s t : ℤˣ) : par ε (s * t) = par ε s * par ε t := by
  unfold par; split_ifs <;> simp

/-- **The splitting of `G × {1, -1}`.** -/
def signed : IntegralSplitting (G × ℤˣ) (ι × Fin 2) where
  d := fun r => S.d r.1
  c := fun r g i j => par r.2 g.2 * S.c r.1 g.1 i j
  c_one := fun r i j => by
    have h : par r.2 (1 : ℤˣ) = 1 := by unfold par; simp
    change par r.2 (1 : ℤˣ) * S.c r.1 1 i j = _
    rw [h, one_mul, S.c_one]
  c_mul := fun r g h i k => by
    change par r.2 (g.2 * h.2) * S.c r.1 (g.1 * h.1) i k = _
    rw [par_mul, S.c_mul, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring
  sum_sq := by
    rw [Fintype.sum_prod_type, Fintype.card_prod, ← S.sum_sq, Finset.sum_mul]
    exact Finset.sum_congr rfl fun r _ => by rw [Fin.sum_univ_two]; change _ = _ * 2; ring
  char_eq_zero := fun g hg => by
    have h1 : ∑ r : ι × Fin 2, (S.d r.1 : ℤ) * ∑ i, par r.2 g.2 * S.c r.1 g.1 i i =
        (1 + (g.2 : ℤ)) * ∑ r, (S.d r : ℤ) * ∑ i, S.c r g.1 i i := by
      rw [Fintype.sum_prod_type, Finset.mul_sum]
      refine Finset.sum_congr rfl fun r _ => ?_
      simp only [Fin.sum_univ_two, ← Finset.mul_sum, par]
      simp only [if_true, if_neg (show (1 : Fin 2) ≠ 0 by decide)]
      ring
    rw [h1]
    rcases Int.units_eq_one_or g.2 with h | h
    · rw [S.char_eq_zero g.1 fun h2 => hg (Prod.ext h2 h), mul_zero]
    · rw [h]; simp

theorem signed_chi (r : ι × Fin 2) (g : G × ℤˣ) : S.signed.chi r g = par r.2 g.2 * S.chi r.1 g.1 := (Finset.mul_sum _ _ _).symm

end MathlibExt.IntegralSplitting
