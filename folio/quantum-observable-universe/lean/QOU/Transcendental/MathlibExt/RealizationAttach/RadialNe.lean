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
      tsub_lt_tsub_right_of_le (minCoord_le t.1 i) hij
    have h2 : 0 < (scale t.1)⁻¹ := pos_iff_ne_zero.mpr (inv_ne_zero (scale_ne_zero t.2))
    have h3 := mul_lt_mul_of_pos_right h1 h2
    by_cases hs : toNNReal s = 0
    · have : toNNReal (σ s) = 1 := by
        have h0 : (s : ℝ) = 0 := congrArg NNReal.toReal hs
        ext; simp [h0]
      rw [hs, this]; simpa using hij
    · exact add_lt_add_of_le_of_lt (mul_le_mul_left' hij.le _)
        (mul_lt_mul_of_pos_left h3 (pos_iff_ne_zero.mpr hs))
  have e (i j : Fin (m + 1)) : (radial s t).down.1 i = (radial s t).down.1 j := by
    rw [h, bary_apply, bary_apply]
  intro i j
  rcases lt_trichotomy (t.1.down.1 i) (t.1.down.1 j) with hij | hij | hij
  · exact absurd (e i j) (mono i j hij).ne
  · exact hij
  · exact absurd (e j i) (mono j i hij).ne

end SSet
