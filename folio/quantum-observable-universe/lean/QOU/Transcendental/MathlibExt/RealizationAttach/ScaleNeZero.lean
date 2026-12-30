import QOU.Transcendental.MathlibExt.RealizationAttach.ContinuousScale

/-!
# RealizationAttach: `scale_ne_zero`

* `scale_ne_zero`

Archimedean step: T3 `scale_ne_zero`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

theorem scale_ne_zero {t : simplex.{u} m} (h : t ≠ bary m) : scale t ≠ 0 := by
  intro h0
  rw [scale, Finset.sum_eq_zero_iff_of_nonneg fun i _ => sub_nonneg.mpr (minCoord_le t i)] at h0
  have e (i : Fin (m + 1)) : t.down.1 i = minCoord t :=
    sub_eq_zero.mp (h0 i (Finset.mem_univ i))
  exact h (eq_bary t fun i j => (e i).trans (e j).symm)

end SSet
