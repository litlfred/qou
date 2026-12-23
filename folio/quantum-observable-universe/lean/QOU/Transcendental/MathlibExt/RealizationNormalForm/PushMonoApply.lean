import QOU.Transcendental.MathlibExt.RealizationNormalForm.PushNeZeroIff

/-!
# RealizationNormalForm: `push_mono_apply`

* `push_mono_apply`

Archimedean step: T3 `push_mono_apply`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

theorem push_mono_apply (θ : ⦋m⦌ ⟶ ⦋n⦌) (h : Function.Injective θ.toOrderHom) (t : simplex.{u} m)
    (j : Fin (m + 1)) : (push θ t).down.1 (θ.toOrderHom j) = t.down.1 j := by
  rw [push_apply, Finset.sum_eq_single j]
  · intro b hb hbj
    exact absurd (h (Finset.mem_filter.mp hb).2) hbj
  · intro hj
    exact absurd (Finset.mem_filter.mpr ⟨Finset.mem_univ j, (rfl : θ.toOrderHom j = _)⟩) hj

end SSet
