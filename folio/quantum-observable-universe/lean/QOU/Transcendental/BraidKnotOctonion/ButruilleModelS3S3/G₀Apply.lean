import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3.FderivMoveOne

/-!
# The homogeneous nearly Kähler manifold `S³ × S³`, step 8 of 16: `g₀_apply`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.g₀_apply`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.SquareNK MathlibExt.DotCross

/-- A bilinear map on `E6` is continuous. -/
noncomputable def toBi {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (f : E6 →ₗ[ℝ] E6 →ₗ[ℝ] F) : E6 →L[ℝ] E6 →L[ℝ] F :=
  LinearMap.toContinuousLinearMap
    ((LinearMap.toContinuousLinearMap : (E6 →ₗ[ℝ] F) ≃ₗ[ℝ] _).toLinearMap ∘ₗ f)

/-- The scalar product. -/
noncomputable abbrev B : V3 →ₗ[ℝ] V3 →ₗ[ℝ] ℝ := form ℝ (Fin 3)

/-- The invariant metric. -/
noncomputable def g₀ : E6 →L[ℝ] E6 →L[ℝ] ℝ :=
  toBi (LinearMap.mk₂ ℝ (fun v w => met B (blocks v) (blocks w))
    (fun _ _ _ => by
      simp only [met, map_add, Prod.fst_add, Prod.snd_add, LinearMap.add_apply]
      ring)
    (fun _ _ _ => by
      simp only [met, map_smul, Prod.smul_fst, Prod.smul_snd, LinearMap.smul_apply, smul_eq_mul]
      ring)
    (fun _ _ _ => by
      simp only [met, map_add, Prod.fst_add, Prod.snd_add]
      ring)
    (fun _ _ _ => by
      simp only [met, map_smul, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
      ring))

theorem g₀_apply (v w : E6) : g₀ v w = met B (blocks v) (blocks w) := rfl

end QOU.Eightfold.ButruilleNK.SU2
