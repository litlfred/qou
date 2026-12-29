import QOU.Transcendental.MathlibExt.RealizationAttach.NotInteriorRadialOne

/-!
# RealizationAttach: `radial_ne`

* `radial_ne`

Archimedean step: T3 `radial_ne`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

theorem radial_ne (s : I) (t : {t : simplex.{u} m // t ≠ bary m}) : radial s t ≠ bary m := by
  intro h
  refine t.2 (eq_bary t.1 ?_)
  have mono (i j : Fin (m + 1)) (hij : t.1.down.1 i < t.1.down.1 j) :
      (radial s t).down.1 i < (radial s t).down.1 j := by
    rw [radial_apply, radial_apply]
    have h1 : t.1.down.1 i - minCoord t.1 < t.1.down.1 j - minCoord t.1 :=
      sub_lt_sub_right hij _
    have h2 : 0 < (scale t.1)⁻¹ := inv_pos.mpr (lt_of_le_of_ne
      (Finset.sum_nonneg fun j _ => sub_nonneg.mpr (minCoord_le t.1 j)) (scale_ne_zero t.2).symm)
    have h3 := mul_lt_mul_of_pos_right h1 h2
    by_cases hs : (s : ℝ) = 0
    · have : (σ s : ℝ) = 1 := by simp [hs]
      rw [hs, this]; simpa using hij
    · exact add_lt_add_of_le_of_lt (mul_le_mul_of_nonneg_left hij.le (σ s).2.1)
        (mul_lt_mul_of_pos_left h3 (lt_of_le_of_ne s.2.1 (Ne.symm hs)))
  have e (i j : Fin (m + 1)) : (radial s t).down.1 i = (radial s t).down.1 j := by
    rw [h, bary_apply, bary_apply]
  intro i j
  rcases lt_trichotomy (t.1.down.1 i) (t.1.down.1 j) with hij | hij | hij
  · exact absurd (e i j) (mono i j hij).ne
  · exact hij
  · exact absurd (e j i) (mono j i hij).ne

end SSet
