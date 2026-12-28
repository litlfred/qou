import QOU.Transcendental.MathlibExt.QAlien.Unique
import QOU.Transcendental.MathlibExt.QAlien.ExistsJoint
import QOU.Transcendental.MathlibExt.QAlien.MeroTools


/-!
# The summation at a fixed point is meromorphic in the direction: `exists_rescaled_family`

A step of `Meromorphic`.

Archimedean step: T1 exists_rescaled_family
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

variable (A : QModule)

/-- Near each direction the rescaled solutions depend holomorphically on the direction, up to a
denominator which vanishes only at resonant directions. -/
theorem exists_rescaled_family {q : ℂ} (hq : 1 < ‖q‖) {Θ : ℂ → ℂ} (h : IsTheta q Θ) {c₀ : ℂ}
    (hc₀ : c₀ ≠ 0) :
    ∃ D, IsOpen D ∧ c₀ ∈ D ∧ (0 : ℂ) ∉ D ∧ ∃ (p : ℂ → ℂ) (Y : ℂ → ℂ → A.E →L[ℂ] A.E),
      DifferentiableOn ℂ p D ∧ Joint D Y ∧
      (∀ c ∈ D, p c ≠ 0 → A.IsRescaled q Θ c fun z => 1 + (p c)⁻¹ • Y c z) ∧
      (∀ c ∈ D, p c = 0 → ¬ NonResonant q c A A) ∧ ∀ᶠ c in 𝓝[≠] c₀, p c ≠ 0 := by
  obtain ⟨D, hD, hcD, h0, p, Y, hp, hY, hY1, hYe, hpr, hpe⟩ :=
    A.exists_joint_summation hq h.holo hc₀
  refine ⟨D, hD, hcD, h0, p, Y, hp, hY, fun c hc hpc => ⟨?_, fun z => ?_, fun z hz => ?_⟩, hpr,
    hpe⟩
  · exact ((hY.right c hc).const_smul (p c)⁻¹).const_add 1
  · rw [add_sub_cancel_left]; exact (hY1 c z).smul _
  · have h1 := hYe c hc z hz
    have h2 : (1 : A.E →L[ℂ] A.E) + (p c)⁻¹ • Y c z = (p c)⁻¹ • (p c • 1 + Y c z) := by
      rw [smul_add, smul_smul, inv_mul_cancel₀ hpc, one_smul]
    calc (1 + (p c)⁻¹ • Y c (q * z)) * A.gr c =
          (p c)⁻¹ • (p c • A.gr c + (A.gr c * Y c z + A.W Θ c z * (p c • 1 + Y c z))) := by
          rw [smul_add, smul_smul, inv_mul_cancel₀ hpc, one_smul, add_mul, one_mul,
            smul_mul_assoc, h1]
      _ = (A.gr c + A.W Θ c z) * ((p c)⁻¹ • (p c • 1 + Y c z)) := by
          rw [mul_smul_comm, add_mul (A.gr c), mul_add (A.gr c), mul_smul_comm, mul_one, add_assoc]
      _ = _ := by rw [h2]

end QModule

end MathlibExt.QAlien
