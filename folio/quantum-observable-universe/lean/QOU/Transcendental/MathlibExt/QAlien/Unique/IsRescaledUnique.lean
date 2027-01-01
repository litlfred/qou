import QOU.Transcendental.MathlibExt.QAlien.Unique.RigidTriangular

/-!
# Uniqueness of strictly triangular solutions: `IsRescaled.unique`

A step of `Unique`.

Archimedean step: T1 IsRescaled.unique
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

variable {A B : QModule}

/-- The rescaled solution is unique. -/
theorem IsRescaled.unique {q : ℂ} {Θ : ℂ → ℂ} (hq : q ≠ 0) {c : ℂ} (hc : c ≠ 0)
    (hr : NonResonant q c A A) {F F' : ℂ → A.E →L[ℂ] A.E} (hF : A.IsRescaled q Θ c F)
    (hF' : A.IsRescaled q Θ c F') {z : ℂ} (hz : z ≠ 0) : F z = F' z := by
  refine sub_eq_zero.1 (rigid_triangular (K := A.W Θ c) hq hc hr
    (T := fun z => F z - F' z)
    (hF.holo.sub hF'.holo) (fun z _ => ?_)
    (fun z => ((Up.dg _).comp ((A.U_up z).low _)).mono (by norm_num)) (fun z hz => ?_) hz)
  · have h := (hF.unipotent z).sub (hF'.unipotent z)
    rwa [sub_sub_sub_cancel_right] at h
  · change (F (q * z) - F' (q * z)) * A.gr c = (A.gr c + A.W Θ c z) * (F z - F' z)
    rw [sub_mul, mul_sub, hF.gauge z hz, hF'.gauge z hz]

end QModule

end MathlibExt.QAlien
