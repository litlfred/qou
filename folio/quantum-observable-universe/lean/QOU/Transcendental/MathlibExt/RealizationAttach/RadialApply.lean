import QOU.Transcendental.MathlibExt.RealizationAttach.ScaleNeZero

/-!
# RealizationAttach: `radial_apply`

* `radial`: the straight homotopy to the radial projection from the centre to the boundary.
* `radial_apply`

Archimedean step: T3 `radial_apply`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

/-- The straight homotopy to the radial projection from the centre to the boundary. -/
noncomputable def radial (s : I) (t : {t : simplex.{u} m // t ≠ bary m}) : simplex.{u} m :=
  ofCoords (fun i => (σ s : ℝ) * t.1.down.1 i +
      (s : ℝ) * ((t.1.down.1 i - minCoord t.1) * (scale t.1)⁻¹))
    (fun i => add_nonneg (mul_nonneg (σ s).2.1 (t.1.down.2 i))
      (mul_nonneg s.2.1 (mul_nonneg (sub_nonneg.mpr (minCoord_le t.1 i)) (inv_nonneg.mpr
        (Finset.sum_nonneg fun j _ => sub_nonneg.mpr (minCoord_le t.1 j)))))) <| by
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.sum_mul, sum_eq_one]
    change _ + _ * (scale t.1 * _) = _
    rw [mul_inv_cancel₀ (scale_ne_zero t.2), mul_one, mul_one]
    simp

theorem radial_apply (s : I) (t : {t : simplex.{u} m // t ≠ bary m}) (i : Fin (m + 1)) :
    (radial s t).down.1 i = (σ s : ℝ) * t.1.down.1 i +
      (s : ℝ) * ((t.1.down.1 i - minCoord t.1) * (scale t.1)⁻¹) := rfl

end SSet
