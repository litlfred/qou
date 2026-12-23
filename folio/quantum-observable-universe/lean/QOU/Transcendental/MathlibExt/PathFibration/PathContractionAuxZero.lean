import QOU.Transcendental.MathlibExt.PathFibration.LoopToFibreBijective

/-!
# PathFibration: `pathContractionAux_zero`

* `pathContractionAux`: the paths `r ↦ γ (s * r)` for the paths `γ` of a family.
* `pathContractionAux_zero`

Archimedean step: T3 `pathContractionAux_zero`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (Y : TopCat.{u}) (y : Y)

variable {Y y}

/-- The paths `r ↦ γ (s * r)` for the paths `γ` of a family. -/
def pathContractionAux {Z : Type u} [TopologicalSpace Z] (a : C(Z, pathSpace Y y)) :
    C((I × Z) × I, Y) :=
  ⟨fun w => (a w.1.2).1 (w.1.1 * w.2), ContinuousEval.continuous_eval.comp
    ((continuous_subtype_val.comp (a.continuous.comp (continuous_snd.comp continuous_fst))).prodMk
      (Continuous.subtype_mk ((continuous_subtype_val.comp (continuous_fst.comp continuous_fst)).mul
        (continuous_subtype_val.comp continuous_snd)) _))⟩

theorem pathContractionAux_zero {Z : Type u} [TopologicalSpace Z] (a : C(Z, pathSpace Y y))
    (w : I × Z) : (pathContractionAux a).curry w 0 = y := by
  change (a w.2).1 (w.1 * 0) = y
  rw [mul_zero]; exact (a w.2).2

end TopCat
