import MathlibExt.CurvePieces.Times
import Mathlib.Algebra.Module.Pi
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic.Module

/-!
# Edges with one corner

The path of two segments through a middle point (`bent`), and the two break points of a chord.
-/

set_option autoImplicit false

open Set

namespace MathlibExt.KhesinClosed

section

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- The segment from `p` to `m`, then the segment from `m` to `q`. -/
noncomputable def bent (p m q : V) (t : ℝ) : V :=
  if t ≤ 1 / 2 then p + (2 * t) • (m - p) else q + (2 - 2 * t) • (m - q)

lemma bent_of_le {p m q : V} {t : ℝ} (h : t ≤ 1 / 2) : bent p m q t = p + (2 * t) • (m - p) :=
  if_pos h

lemma bent_of_ge {p m q : V} {t : ℝ} (h : 1 / 2 ≤ t) :
    bent p m q t = q + (2 - 2 * t) • (m - q) := by
  rcases h.lt_or_eq with h | rfl
  · exact if_neg (not_le.2 h)
  · rw [bent_of_le le_rfl]; norm_num

lemma bent_zero (p m q : V) : bent p m q 0 = p := by
  rw [bent_of_le (by norm_num)]; simp

lemma bent_half (p m q : V) : bent p m q (1 / 2) = m := by
  rw [bent_of_le le_rfl]; norm_num

lemma bent_one (p m q : V) : bent p m q 1 = q := by
  rw [bent_of_ge (by norm_num)]; norm_num

end

section


/-- The two break points `(a + s b, a + s' b)`, as a function of `(a, b)`. -/
noncomputable def breakPoints (s s' : ℝ) :
    ((Fin 3 → ℝ) × (Fin 3 → ℝ)) →ₗ[ℝ] (Fin 3 → ℝ) × (Fin 3 → ℝ) :=
  (LinearMap.fst ℝ (Fin 3 → ℝ) (Fin 3 → ℝ) + s • LinearMap.snd ℝ (Fin 3 → ℝ) (Fin 3 → ℝ)).prod
    (LinearMap.fst ℝ (Fin 3 → ℝ) (Fin 3 → ℝ) + s' • LinearMap.snd ℝ (Fin 3 → ℝ) (Fin 3 → ℝ))

lemma breakPoints_injective {s s' : ℝ} (h : s ≠ s') : Function.Injective (breakPoints s s') := by
  rw [injective_iff_map_eq_zero]
  rintro ⟨a, b⟩ e
  have e1 : a + s • b = 0 := congrArg Prod.fst e
  have e2 : a + s' • b = 0 := congrArg Prod.snd e
  have e3 : (s - s') • b = 0 := by
    rw [sub_smul, ← add_sub_add_left_eq_sub _ _ a, e1, e2, sub_zero]
  have hb : b = 0 := (smul_eq_zero.1 e3).resolve_left (sub_ne_zero.2 h)
  subst hb
  simpa using e1

end

end MathlibExt.KhesinClosed
