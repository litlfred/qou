import QOU.Transcendental.MathlibExt.PoincareLemma.IsBoundedBilinearMapCurryLeft

/-!
# The Poincaré lemma on an open star-shaped set, step 2 of 18: `contDiffOn_curryLeft`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.contDiffOn_curryLeft`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

/-- The contraction of a form of class `Cᵐ` with a vector field of class `Cᵐ` is of class
`Cᵐ`. -/
theorem contDiffOn_curryLeft {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    {m : WithTop ℕ∞} {S : Set X} {g : X → E [⋀^Fin (n + 1)]→L[ℝ] F} {e : X → E}
    (hg : ContDiffOn ℝ m g S) (he : ContDiffOn ℝ m e S) :
    ContDiffOn ℝ m (fun x => (g x).curryLeft (e x)) S :=
  ContDiff.comp_contDiffOn (g := fun q : (E [⋀^Fin (n + 1)]→L[ℝ] F) × E => q.1.curryLeft q.2)
    (f := fun x => (g x, e x)) isBoundedBilinearMap_curryLeft.contDiff (hg.prodMk he)

end MathlibExt.Poincare
