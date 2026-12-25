import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Convex.Star
import Mathlib.Analysis.Normed.Module.Alternating.Curry
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import QOU.Transcendental.MathlibExt.ParametricIntegralSmooth

/-!
# The Poincaré lemma on an open star-shaped set, step 1 of 18: `isBoundedBilinearMap_curryLeft`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.isBoundedBilinearMap_curryLeft`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

/-- Contraction is a bounded bilinear map in the form and the vector. -/
theorem isBoundedBilinearMap_curryLeft : IsBoundedBilinearMap ℝ
    (fun q : (E [⋀^Fin (n + 1)]→L[ℝ] F) × E => q.1.curryLeft q.2) where
  add_left f g e := by rw [curryLeft_add]; rfl
  smul_left c f e := by rw [curryLeft_smul]; rfl
  add_right f e e' := map_add _ _ _
  smul_right c f e := map_smul _ _ _
  bound := ⟨1, one_pos, fun f e => by
    rw [one_mul, ← norm_curryLeft f]
    exact f.curryLeft.le_opNorm e⟩

end MathlibExt.Poincare
