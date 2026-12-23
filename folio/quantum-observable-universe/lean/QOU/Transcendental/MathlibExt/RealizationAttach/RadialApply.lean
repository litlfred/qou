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
  ⟨⟨fun i => toNNReal (σ s) * t.1.down.1 i +
      toNNReal s * ((t.1.down.1 i - minCoord t.1) * (scale t.1)⁻¹), by
    change ∑ i : Fin (m + 1), _ = _
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.sum_mul, sum_eq_one]
    change _ + _ * (scale t.1 * _) = _
    rw [mul_inv_cancel₀ (scale_ne_zero t.2), mul_one, mul_one]
    ext; simp⟩⟩

theorem radial_apply (s : I) (t : {t : simplex.{u} m // t ≠ bary m}) (i : Fin (m + 1)) :
    (radial s t).down.1 i = toNNReal (σ s) * t.1.down.1 i +
      toNNReal s * ((t.1.down.1 i - minCoord t.1) * (scale t.1)⁻¹) := rfl

end SSet
