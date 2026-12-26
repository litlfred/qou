import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.Defs

/-!
# The linking numbers of a loop as additive functions: `eq_of_iHtp`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals`.

Archimedean step: T2 `eq_of_iHtp`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Homotopic maps have the same degrees. -/
lemma HasDegs.eq_of_iHtp {G G' : E3 → ℍ[ℝ]} {p p' : Fin 3 → ℤ} (h : HasDegs G p) (h' : HasDegs G' p') (H : IHtp G G') : p = p' := by
  obtain ⟨D, hD⟩ := exists_isDegree
  obtain ⟨H, cH, pH, uH, H0, H1⟩ := H
  have key : ∀ a : Fin 3 → ℤ, 2 * ∑ i, a i * p i = 2 * ∑ i, a i * p' i := fun a => by
    rw [← h.degree hD a, ← h'.degree hD a]
    refine hD.htp ⟨fun q => circ (cos (linAng a q.2)) (sin (linAng a q.2)) (H q), continuous_expMap a continuous_snd cH, fun t => ?_, fun q => ?_, fun x => ?_,
      fun x => ?_⟩
    · exact (uMap_expMap a (cH.comp (continuous_const.prodMk continuous_id : Continuous fun x : E3 => (t, x))) (pH t) fun x => uH _).per
    · exact norm_circ (uH q).im (uH q).unit (cos_sq_add_sin_sq _)
    · show circ _ _ (H (0, x)) = _; rw [H0]; rfl
    · show circ _ _ (H (1, x)) = _; rw [H1]; rfl
  ext i
  have := key (Pi.single i 1)
  simpa [Pi.single_apply] using this

end QOU.TripleLinking
