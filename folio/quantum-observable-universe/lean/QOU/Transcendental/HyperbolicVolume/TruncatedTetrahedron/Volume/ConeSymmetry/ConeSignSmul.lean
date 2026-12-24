import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.ConeSign
import QOU.Core.HyperbolicVolume.Det4Perm

/-!
# Signed cones: symmetry and scaling: `coneSign_smul`

A step of `ConeSymmetry.lean`.

Archimedean step: T3 coneSign_smul
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- Positive multiples of the vectors span the same cone. -/
theorem coneSign_smul (X : Fin 4 → ℝ × ℂ × ℝ) {r : Fin 4 → ℝ} (hr : ∀ i, 0 < r i) (p : H3) :
    coneSign (fun i => r i • X i) p = coneSign X p := by
  have h : cone (fun i => r i • X i) = cone X := by
    ext p; constructor
    · rintro ⟨μ, hμ, h⟩
      exact ⟨fun i => μ i * r i, fun i => mul_nonneg (hμ i) (hr i).le, by simp only [h, smul_smul]⟩
    · rintro ⟨μ, hμ, h⟩
      refine ⟨fun i => μ i / r i, fun i => div_nonneg (hμ i) (hr i).le, ?_⟩
      simp only [h, smul_smul, div_mul_cancel₀ _ (hr _).ne']
  rw [coneSign, coneSign, h, det4_smul, sign_mul, sign_pos (Finset.prod_pos fun i _ => hr i),
    one_mul]

end QOU.HyperbolicVolume
