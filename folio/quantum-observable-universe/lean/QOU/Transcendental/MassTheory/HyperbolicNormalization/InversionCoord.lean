import QOU.Transcendental.MassTheory.HyperbolicNormalization.DistSqCoords

/-!
# `HyperbolicNormalization`, step 2 of 8: `inversion_coord`

Split from `QOU.Transcendental.MassTheory.HyperbolicNormalization` so that each module carries one archimedean step.
The file's overview is in `HyperbolicNormalization.lean`. Statement and proof unchanged.

Archimedean step: T3 inversion_coord
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped ENNReal

/-- **The `j`-th coordinate of a boundary inversion.**  `EuclideanGeometry.inversion
c R p = (R/dist p c)²·(p − c) + c`, so coordinatewise
`(inversion c R p)ⱼ = (R/dist p c)²·(pⱼ − cⱼ) + cⱼ`.  Same extraction as
`boundaryInversionIsom.hheight`, but for a general coordinate `j` rather than the
height. -/
theorem inversion_coord (c : E) (R : ℝ) (p : E) (j : Fin 3) :
    (inversion c R p) j = (R / dist p c) ^ 2 * (p j - c j) + c j := by
  have hexp : inversion c R p = (R / dist p c) ^ 2 • (p - c) + c := by
    rw [show inversion c R p = (R / dist p c) ^ 2 • (p -ᵥ c) +ᵥ c from rfl,
      vsub_eq_sub, vadd_eq_add]
  rw [hexp, PiLp.add_apply, PiLp.smul_apply, PiLp.sub_apply, smul_eq_mul]

end QOU.Archimedean
