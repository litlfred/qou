import QOU.Transcendental.MathlibExt.AveragedConeOp.ContDiffOnIntegralCone

/-!
# The average of the cone operators over a compact set of vertices, step 6 of 9: `avgCone_apply`

The overview is in `QOU.Transcendental.MathlibExt.AveragedConeOp`.

Archimedean step: T3 `SmoothForms.avgCone_apply`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory CompactParameter
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E} {n : ℕ}

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]
  (μ : Measure P) [IsFiniteMeasureOnCompacts μ] {K : Set P} (v : P →L[ℝ] E)

/-- The average over `p ∈ K` of the cone operators with vertex `v(p)`. -/
noncomputable def avgCone (hU : Convex ℝ (U : Set E)) (hK : IsCompact K) (hKU : MapsTo v K U) :
    smoothForms F U (n + 1) →ₗ[ℝ] smoothForms F U n where
  toFun η := ofFun (fun x => ∫ p in K, cone (v p) η.1 x ∂μ)
    (contDiffOn_integral_cone μ v hU hK hKU η)
  map_add' η ζ := by
    ext1 x hx
    rw [ofFun_apply _ hx, Submodule.coe_add, Submodule.coe_add, Pi.add_apply, ofFun_apply _ hx, ofFun_apply _ hx,
      ← integral_add (integrableOn_cone μ v hU hK hKU η hx) (integrableOn_cone μ v hU hK hKU ζ hx)]
    refine setIntegral_congr_fun hK.measurableSet fun p hp => ?_
    have h (θ : smoothForms F U (n + 1)) := coneOp_apply hU ⟨v p, hKU hp⟩ θ hx
    exact (h (η + ζ)).symm.trans ((congrArg (fun θ : smoothForms F U n => θ.1 x)
      (map_add (coneOp hU ⟨v p, hKU hp⟩) η ζ)).trans (congrArg₂ (· + ·) (h η) (h ζ)))
  map_smul' c η := by
    ext1 x hx
    rw [ofFun_apply _ hx, Submodule.coe_smul, Submodule.coe_smul, Pi.smul_apply, ofFun_apply _ hx,
      RingHom.id_apply,
      ← integral_smul]
    refine setIntegral_congr_fun hK.measurableSet fun p hp => ?_
    have h (θ : smoothForms F U (n + 1)) := coneOp_apply hU ⟨v p, hKU hp⟩ θ hx
    exact (h (c • η)).symm.trans ((congrArg (fun θ : smoothForms F U n => θ.1 x)
      (map_smul (coneOp hU ⟨v p, hKU hp⟩) c η)).trans (congrArg (c • ·) (h η)))

omit [CompleteSpace F] in
theorem avgCone_apply (hU : Convex ℝ (U : Set E)) (hK : IsCompact K) (hKU : MapsTo v K U)
    (η : smoothForms F U (n + 1)) {x : E} (hx : x ∈ U) :
    (avgCone μ v hU hK hKU η).1 x = ∫ p in K, cone (v p) η.1 x ∂μ :=
  ofFun_apply (contDiffOn_integral_cone μ v hU hK hKU η) hx

end MathlibExt.SmoothForms
