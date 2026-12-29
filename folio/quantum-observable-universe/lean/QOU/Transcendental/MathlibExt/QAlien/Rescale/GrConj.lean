import QOU.Transcendental.MathlibExt.QAlien.Theta
import QOU.Transcendental.MathlibExt.QAlien.Rigid
import QOU.Transcendental.MathlibExt.QDiffSummation.PoleBoundOf


/-!
# The summation and the rescaled holomorphic gauge transformation: `gr_conj`

A step of `Rescale`.

Archimedean step: T1 gr_conj
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

variable (A : QModule)

/-- The rescaled gauge transformation: holomorphic, unipotent, with a constant graded part. -/
structure IsRescaled (q : ℂ) (Θ : ℂ → ℂ) (c : ℂ) (F : ℂ → A.E →L[ℂ] A.E) : Prop where
  holo : DifferentiableOn ℂ F {0}ᶜ
  unipotent : ∀ z, Up A.σ A.σ 1 (F z - 1)
  gauge : ∀ z, z ≠ 0 → F (q * z) * A.gr c = (A.gr c + A.W Θ c z) * F z

end QModule

end MathlibExt.QAlien

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

variable (A : QModule)

variable {A}

/-- The rescaled graded part is constant. -/
theorem gr_conj {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ) {c z : ℂ} (hc : c ≠ 0) (hz : z ≠ 0)
    (ho : OffSpiral q c z) :
    A.σ.w (z / c * Θ (z / c))⁻¹ * A.gr z * A.σ.w (Θ (z / c)) = A.gr c := by
  have ht := (h.ne_iff hc hz).2 ho
  rw [gr, gr, mul_assoc, mul_assoc, comm_dg (fun μ x => (A.G_comm μ x)), ← mul_assoc (A.σ.w z),
    dg_mul, ← mul_assoc, dg_mul]
  congr 2
  funext μ
  rw [← mul_zpow, ← mul_zpow]
  congr 1
  field_simp

end QModule

end MathlibExt.QAlien
