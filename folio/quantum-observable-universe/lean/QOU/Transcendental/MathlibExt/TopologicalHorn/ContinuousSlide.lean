import QOU.Transcendental.MathlibExt.TopologicalHorn.SlideSuccAbove

/-!
# TopologicalHorn: `continuous_slide`

* `continuous_slide`

Archimedean step: T3 `continuous_slide`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

theorem continuous_slide : Continuous fun w : simplex.{u} (n + 1) × ℝ≥0 => slide k w.1 w.2 := by
  refine continuous_simplex_iff.mpr fun i => ?_
  have hm : Continuous fun w : simplex.{u} (n + 1) × ℝ≥0 =>
      ((min w.2 (hornDist k w.1) : ℝ≥0) : ℝ) :=
    NNReal.continuous_coe.comp <| continuous_snd.min ((continuous_hornDist k).comp continuous_fst)
  rcases Fin.eq_self_or_eq_succAbove k i with rfl | ⟨j, rfl⟩
  · exact (((continuous_coord _).comp continuous_fst).add (continuous_const.mul hm)).congr
      fun w => (slide_same _ w.1 w.2).symm
  · exact (((continuous_coord _).comp continuous_fst).sub hm).congr
      fun w => (slide_succAbove k w.1 w.2 j).symm

end TopCat
