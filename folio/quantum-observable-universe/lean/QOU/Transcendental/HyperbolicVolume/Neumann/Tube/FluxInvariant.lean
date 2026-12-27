import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.TubeForm
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.DivInvariant
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriFluxComp
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.ImageSmul

/-!
# The flux of an invariant 2-form through straight triangles

Archimedean step: T1 InvariantField.triFlux_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.CornerSimplex QOU.Core.StraightPoint
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

/-- **The flux of an invariant 2-form** through a straight triangle and through its image agree. -/
theorem InvariantField.triFlux_smul {Γ : Subgroup SL2C} {T : Set (Fin 3 → ℝ)} (hT : IsOpen T) (hTu : T ⊆ upperHalfSpace)
    (hTg : ∀ γ : Γ, ∀ p ∈ T, γ • p ∈ T) {V : (Fin 3 → ℝ) → Fin 3 → ℂ} (hVs : ∀ p ∈ T, ∀ i, ContDiffAt ℝ 1 (fun q => V q i) p) (hV : InvariantField Γ T V)
    (g : SL2) (hg : toSL2C g ∈ Γ) {v v' : Fin 3 → Fin 3 → ℝ} {w : Fin 3 → ℝ} (hw : ∀ i, 0 < w i)
    (h : ∀ i, hermAct (ent g) (hermVec (v i)) = w i • hermVec (v' i)) (hr : ∀ r ∈ corner ℝ 2, 0 < rad v r) (hm : ∀ r ∈ corner ℝ 2, straightPt v r ∈ T) :
    triFlux V (straightPt v') = triFlux V (straightPt v) := by
  obtain ⟨hD, hs⟩ := smul_straightPt g hw h
  have hr' := fun r hr1 => (straightPt_smul_mem g hw h hr r hr1).1
  have hd : ∀ {v : Fin 3 → Fin 3 → ℝ} {r}, 0 < rad v r → DifferentiableAt ℝ (straightPt v) r := fun {v r} h1 => by
    obtain ⟨a, b, -⟩ := contDiffOn_straightPt v
    exact (b.contDiffAt (a.mem_nhds h1)).differentiableAt (by simp)
  refine triFlux_comp (φ := fun q => toSL2C g • q) hw (fun r hr1 => hd (hr r hr1)) (fun r hr1 => hd (hr' r hr1))
    (fun r hr1 => (det_fderiv_smul _ (hTu (hm r hr1))).1.differentiableAt) (fun r hr1 => (det_fderiv_smul _ (hTu (hm r hr1))).2.2.ne') (fun r hr1 => ?_)
    fun r hr1 => ?_
  · have h1 : ∀ᶠ q in 𝓝 r, 0 < projDen w q :=
      (show Continuous (projDen w) by unfold projDen; fun_prop).continuousAt.eventually (lt_mem_nhds (hD r hr1))
    filter_upwards [h1, (contDiffOn_straightPt v).1.mem_nhds (hr r hr1)] with q a b using hs q a b
  · have hp := hm r hr1
    refine (div_of_invariant (toSL2C g) (hTu hp) (hVs _ (hTg ⟨_, hg⟩ _ hp)) ?_).1.self_of_nhds
    filter_upwards [hT.mem_nhds hp] with q hq i using hV ⟨_, hg⟩ q hq i

end QOU.HyperbolicVolume.Neumann
