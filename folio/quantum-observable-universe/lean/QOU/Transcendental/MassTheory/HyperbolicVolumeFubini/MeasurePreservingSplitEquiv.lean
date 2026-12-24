import QOU.Transcendental.MassTheory.HyperbolicVolumeFubini.SplitEquivSymmApplyTwo

/-!
# `HyperbolicVolumeFubini`, step 4 of 9: `measurePreserving_splitEquiv`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeFubini` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicVolumeFubini.lean`.

Archimedean step: T1 measurePreserving_splitEquiv
-/

namespace QOU.Archimedean.HyperbolicVolume
open MeasureTheory Set

/-- The split is measure-preserving: Lebesgue on `Fin 3 → ℝ` goes to Lebesgue
on `ℝ × (ℝ × ℝ)`.  Both halves are standard. -/
theorem measurePreserving_splitEquiv :
    MeasurePreserving splitEquiv (volume : Measure (Fin 3 → ℝ))
      (volume : Measure (ℝ × (ℝ × ℝ))) :=
  (volume_preserving_piFinSuccAbove (fun _ : Fin 3 => ℝ) 2).trans
    ((MeasurePreserving.id volume).prod (volume_preserving_finTwoArrow ℝ))

end QOU.Archimedean.HyperbolicVolume
