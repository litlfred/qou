import QOU.Transcendental.HyperbolicVolume.Isometry.IsometryClassification
import QOU.Core.HyperbolicVolume.HoroForm
import QOU.Core.HyperbolicVolume.LorentzVectors

/-!
# Isometries of `ℍ³` are linear on Hermitian matrices

Archimedean step: T3 exists_linear_of_isometry
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.HyperbolicVolume QOU.FluidDynamics
open scoped ComplexConjugate

/-- **An isometry of `ℍ³` comes from a linear map** of Hermitian `2 × 2` matrices that preserves the
Lorentz form. -/
theorem exists_linear_of_isometry {φ : H3 → H3} (hφ : Isometry φ) :
    ∃ A : ℝ × ℂ × ℝ →ₗ[ℝ] ℝ × ℂ × ℝ, (∀ X Y, Bf (A X) (A Y) = Bf X Y) ∧
      ∀ p, ∃ r : ℝ, 0 < r ∧ A (liftH p) = r • liftH (φ p) := by
  obtain ⟨g, hg⟩ := isometry_classification hφ
  let G : ℝ × ℂ × ℝ →ₗ[ℝ] ℝ × ℂ × ℝ :=
    { toFun := hermAct (ent g), map_add' := hermAct_add _, map_smul' := hermAct_smul _ }
  have hG : ∀ X Y, Bf (G X) (G Y) = Bf X Y := fun X Y => by
    rw [Bf_polar, Bf_polar X, ← map_add]
    change (Q (hermAct (ent g) _) - Q (hermAct (ent g) _) - Q (hermAct (ent g) _)) / 2 = _
    rw [Q_hermAct_SL, Q_hermAct_SL, Q_hermAct_SL]
  have hl : ∀ p, ∃ r : ℝ, 0 < r ∧ G (liftH p) = r • liftH (smulH g p) := fun p => by
    obtain ⟨r, hr, h⟩ := liftH_smulH g p
    exact ⟨r⁻¹, inv_pos.2 hr, by rw [h, inv_smul_smul₀ hr.ne']; rfl⟩
  rcases hg with hg | hg
  · exact ⟨G, hG, fun p => by rw [hg]; exact hl p⟩
  · let C : ℝ × ℂ × ℝ →ₗ[ℝ] ℝ × ℂ × ℝ :=
      { toFun := fun X => (X.1, conj X.2.1, X.2.2)
        map_add' := fun X Y => by simp
        map_smul' := fun r X => by simp }
    refine ⟨G ∘ₗ C, fun X Y => (hG _ _).trans (by simp [C, Bf]), fun p => ?_⟩
    have hC : C (liftH p) = liftH (conjH p) := by simp [C, liftH, conjH]
    rw [LinearMap.comp_apply, hC, hg]
    exact hl _

end QOU.HyperbolicVolume.Angled
