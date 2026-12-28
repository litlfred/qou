import QOU.BringsSurface.CurveTriangulation.ChamberGroup
import QOU.BringsSurface.CurveTriangulation.TriangleSides

/-!
# Crossing the sides of the chambers

`nb e i` is the chamber on the other side of the side `e` of the chamber `i`. Crossing a side multiplies
the permutation of the chamber by the standard involution of that side, reverses the orientation, and
keeps the corners on that side.
-/

set_option autoImplicit false

namespace QOU.Brings.ChamberTable

open Equiv

/-- The three standard involutions, one for each side. -/
def std : Fin 3 → Perm (Fin 5) := ![s5, s4, s2]

theorem std_sq (e : Fin 3) : std e * std e = 1 := by fin_cases e <;> decide

/-- The chamber across a side. -/
def nb : Fin 3 → Fin 240 → Fin 240 := ![n5, n4, n2]

theorem pm_nb (e : Fin 3) (i : Fin 240) : pm (nb e i) = pm i * std e := by
  fin_cases e
  · exact pm_n5 i
  · exact pm_n4 i
  · exact pm_n2 i

theorem sg_nb (e : Fin 3) (i : Fin 240) : sg (nb e i) = !sg i := by
  fin_cases e
  · exact sg_n5 i
  · exact sg_n4 i
  · exact sg_n2 i

/-- The numbers of the corners. -/
def wt : Fin 3 → Fin 240 → ℕ := ![w5, w4, w2]

theorem wt_nb (e k : Fin 3) (hk : k ≠ e) (i : Fin 240) : wt k (nb e i) = wt k i := by
  fin_cases e <;> fin_cases k <;> first | exact absurd rfl hk | skip
  · exact w4_n5 i
  · exact w2_n5 i
  · exact w5_n4 i
  · exact w2_n4 i
  · exact w5_n2 i
  · exact w4_n2 i

/-- Repeated crossing of two sides. -/
theorem pm_iterate (e f : Fin 3) (m : ℕ) (j : Fin 240) :
    pm ((nb f ∘ nb e)^[m] j) = pm j * (std e * std f) ^ m ∧ sg ((nb f ∘ nb e)^[m] j) = sg j ∧
      ∀ k, k ≠ e → k ≠ f → wt k ((nb f ∘ nb e)^[m] j) = wt k j := by
  induction m with
  | zero => simp
  | succ m ih =>
    obtain ⟨a, b, c⟩ := ih
    rw [Function.iterate_succ_apply', Function.comp_apply]
    refine ⟨?_, ?_, fun k hk hk' => ?_⟩
    · rw [pm_nb, pm_nb, a, pow_succ]; group
    · rw [sg_nb, sg_nb, b, Bool.not_not]
    · rw [wt_nb f k hk', wt_nb e k hk, c k hk hk']

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Functions unchanged across the sides that contain a point agree on chambers with the same corners.** -/
theorem eq_of_wt {α : Type*} (f : Fin 240 → α) {t : Fin 3 → R} (ht : t ∈ stdSimplex R (Fin 3))
    (hf : ∀ e, t e = 0 → ∀ i, f (nb e i) = f i) {i j : Fin 240} (hw : ∀ k, 0 < t k → wt k i = wt k j) :
    f i = f j := by
  have c : ∀ k, t k = 0 ∨ 0 < t k := fun k => (ht.1 k).eq_or_lt.imp Eq.symm id
  have hsum := ht.2
  rw [Fin.sum_univ_three] at hsum
  rcases c 0 with h0 | h0 <;> rcases c 1 with h1 | h1 <;> rcases c 2 with h2 | h2
  · rw [h0, h1, h2] at hsum; norm_num at hsum
  · exact eq_of_w2 f (hf 0 h0) (hf 1 h1) (hw 2 h2)
  · exact eq_of_w4 f (hf 0 h0) (hf 2 h2) (hw 1 h1)
  · exact eq_of_w4_w2 f (hf 0 h0) (hw 1 h1) (hw 2 h2)
  · exact eq_of_w5 f (hf 1 h1) (hf 2 h2) (hw 0 h0)
  · exact eq_of_w5_w2 f (hf 1 h1) (hw 0 h0) (hw 2 h2)
  · exact eq_of_w5_w4 f (hf 2 h2) (hw 0 h0) (hw 1 h1)
  · rw [eq_of_all (hw 0 h0) (hw 1 h1) (hw 2 h2)]

end QOU.Brings.ChamberTable
