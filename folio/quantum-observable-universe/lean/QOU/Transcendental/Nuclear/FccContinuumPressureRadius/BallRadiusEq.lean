import QOU.Transcendental.Nuclear.FccContinuumPressureRadius.RadialModePos
import QOU.Transcendental.Nuclear.FccContinuumPressureRadius

/-!
# `FccContinuumPressureRadius`, step 9 of 10: `ballRadius_eq`

Split from `QOU.Transcendental.Nuclear.FccContinuumPressureRadius` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ballRadius_eq
-/

namespace QOU.Nuclear.FccContinuumPressureRadius

variable {R : Type*} [CommRing R]

/-- **Algebra.** If `λ = 2 d² (π/R_b)²` then `R_b = π √2 · d / √λ`. A plain lemma: it carries no
claim about any site set. (This replaces the earlier class `BallMatching`, whose fields were free
reals tied only by this equation, so it had a trivial instance and asserted nothing.) -/
theorem ballRadius_eq {d lam Rb : ℝ} (hd : 0 < d) (hR : 0 < Rb)
    (hlam : lam = 2 * d ^ 2 * (Real.pi / Rb) ^ 2) :
    Rb = Real.pi * Real.sqrt 2 * d * (1 / Real.sqrt lam) := by
  have hs : Real.sqrt lam = Real.sqrt 2 * d * (Real.pi / Rb) := by
    rw [hlam, Real.sqrt_eq_iff_mul_self_eq_of_pos (by positivity)]
    have h2 : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
    linear_combination (d * (Real.pi / Rb)) ^ 2 * h2
  rw [hs]
  have h2 : 0 < Real.sqrt 2 := by positivity
  field_simp

end QOU.Nuclear.FccContinuumPressureRadius
