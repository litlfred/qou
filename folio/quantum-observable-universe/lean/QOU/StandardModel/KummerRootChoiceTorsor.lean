import Mathlib.Tactic
import Mathlib.Algebra.Ring.Defs

/-!
# The primitive cube root of unity is a Z/2-torsor, not a canonical label

Companion to the Kummer sequence `1 → μ₃ → G_m → G_m → 1` reading of the Prym
3-torsion class (audit addendum 8, `docs/audits/2026-12-05-generation-label-on-su2-bring-pair.md`).
Identifying `μ₃ ≅ Z/3` requires choosing a primitive root; over any integral domain
the two primitive roots are exchanged by `x ↦ x²`, so the choice is a sign.
Pure algebra, generic ring (§7c); no claim about the Prym class.
-/

namespace QOU.StandardModel.KummerRootChoiceTorsor

variable {R : Type*} [CommRing R] [IsDomain R]

/-- A primitive cube root of unity satisfies `1 + x + x² = 0`. -/
theorem prim_cube_root_sum {x : R} (h3 : x ^ 3 = 1) (h1 : x ≠ 1) : 1 + x + x ^ 2 = 0 := by
  have : (x - 1) * (1 + x + x ^ 2) = 0 := by
    have : (x - 1) * (1 + x + x ^ 2) = x ^ 3 - 1 := by ring
    rw [this, h3, sub_self]
  rcases mul_eq_zero.1 this with h | h
  · exact absurd (sub_eq_zero.1 h) h1
  · exact h

/-- The other primitive root is `x²`: it is again a cube root of unity, `≠ 1`, and `≠ x`. -/
theorem sq_is_other_root {x : R} (h3 : x ^ 3 = 1) (h1 : x ≠ 1) :
    (x ^ 2) ^ 3 = 1 ∧ x ^ 2 ≠ 1 ∧ x ^ 2 ≠ x := by
  refine ⟨?_, ?_, ?_⟩
  · calc (x ^ 2) ^ 3 = (x ^ 3) ^ 2 := by ring
      _ = 1 := by rw [h3]; ring
  · intro h
    apply h1
    have : x * x ^ 2 = 1 := by
      calc x * x ^ 2 = x ^ 3 := by ring
        _ = 1 := h3
    rw [h, mul_one] at this
    exact this
  · intro h
    apply h1
    have hx0 : x ≠ 0 := by rintro rfl; simp at h3
    have : x * (x - 1) = 0 := by linear_combination h
    rcases mul_eq_zero.1 this with h' | h'
    · exact absurd h' hx0
    · exact sub_eq_zero.1 h'

end QOU.StandardModel.KummerRootChoiceTorsor
