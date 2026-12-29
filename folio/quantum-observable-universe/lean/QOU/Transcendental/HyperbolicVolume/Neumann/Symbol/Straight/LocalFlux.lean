import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.ExistsLocal
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriFlux
import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity

/-!
# The local formula for a density that is changed by a divergence

Archimedean step: T3 LabelSystem.exists_local_flux
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.FluidDynamics

variable {u : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- **The local formula with a divergence.** The divergence of a smooth 2-form `V` adds the flux of `V` to the terms of the faces. -/
theorem LabelSystem.exists_local_flux (L : LabelSystem u A) {W : Set (Fin 3 → ℝ)} (hWo : IsOpen W) (hWU : W ⊆ upperHalfSpace)
    (hW : ∀ p ∈ W, ∃ U β, p ∈ U ∧ U ⊆ W ∧ IsSheet u U β) {V : (Fin 3 → ℝ) → Fin 3 → ℂ} (hV : ∀ p ∈ W, ∀ i, ContDiffAt ℝ 1 (fun q => V q i) p)
    {κ : (Fin 3 → ℝ) → ℂ} (hκ : ∀ U β, U ⊆ W → IsSheet u U β → ∀ p ∈ U, κ p = density β p + div V p)
    (hc : ∀ a b, L.pos a ≠ L.pos b → IsLogPair (labelP L.x) L.c a b) {y : Fin 3 → ℝ} (hy : y ∈ W) :
    ∃ B : Set (Fin 3 → ℝ), IsOpen B ∧ y ∈ B ∧ B ⊆ W ∧ ∀ a : Fin 4 → A, (∀ i, L.IsPoint W (a i) ∧ L.pos (a i) ∈ B) → Function.Injective (L.pos ∘ a) →
      ∃ U β, (∀ i : Fin 4, L.Good W U β (a ∘ i.succAbove)) ∧
        cls (-∫ y, (deg Hyperbolic.volForm (hermVec ∘ L.pos ∘ a) (liftH y) : ℂ) * (κ (coordPt y) * (coordPt y 2 : ℂ) ^ 3) ∂H3.vol) +
          rogQuad (labelP L.x) L.c (a 0) (a 1) (a 2) (a 3) =
        (L.triTerm β (a ∘ Fin.succAbove 0) + cls (triFlux V (straightPt (L.pos ∘ a ∘ Fin.succAbove 0)))) -
          (L.triTerm β (a ∘ Fin.succAbove 1) + cls (triFlux V (straightPt (L.pos ∘ a ∘ Fin.succAbove 1)))) +
          (L.triTerm β (a ∘ Fin.succAbove 2) + cls (triFlux V (straightPt (L.pos ∘ a ∘ Fin.succAbove 2)))) -
          (L.triTerm β (a ∘ Fin.succAbove 3) + cls (triFlux V (straightPt (L.pos ∘ a ∘ Fin.succAbove 3)))) := by
  let κ₀ : (Fin 3 → ℝ) → ℂ := fun p => κ p - div V p
  obtain ⟨B, hB, hyB, hBW, h⟩ := L.exists_local hWU hW (κ := κ₀) (fun U β hU hs p hp => by simp only [κ₀, hκ U β hU hs p hp, add_sub_cancel_right]) hc hy
  obtain ⟨U₀, β₀, hy0, hUW0, hs0⟩ := hW y hy
  obtain ⟨B3, o3, y3, s3, h3⟩ := straightPt_near 3 (hWU hy) (hs0.isOpen.mem_nhds hy0)
  refine ⟨B ∩ B3, hB.inter o3, ⟨hyB, y3⟩, fun p hp => hBW hp.1, fun a ha hinj => ?_⟩
  obtain ⟨U, β, h1, h2⟩ := h a (fun i => ⟨(ha i).1, (ha i).2.1⟩) hinj
  refine ⟨U, β, h1, ?_⟩
  have hn := h3 (L.pos ∘ a) fun i => (ha i).2.2
  have hr : ∀ q ∈ corner ℝ 3, 0 < rad (L.pos ∘ a) q := fun q hq => (hn q hq).1
  let P := straightPt (L.pos ∘ a)
  obtain ⟨hVo, hP, hf⟩ := contDiffOn_straightPt (L.pos ∘ a)
  have hP2 : ContDiffOn ℝ 2 P {q | 0 < rad (L.pos ∘ a) q} := hP.of_le (by exact WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤))
  -- the integrals over the simplex
  have hi : ∀ F : (Fin 3 → ℝ) → ℂ, -∫ y, (deg Hyperbolic.volForm (hermVec ∘ L.pos ∘ a) (liftH y) : ℂ) * (F (coordPt y) * (coordPt y 2 : ℂ) ^ 3) ∂H3.vol =
      ∫ q in corner ℝ 3, ((fderiv ℝ P q).det : ℂ) * F (P q) := fun F => by
    rw [(integral_det_straightPt (fun q hq => hr q hq.1) F).2, ← (vol_integral_straightPt.2.1 fun p => (deg Hyperbolic.volForm (hermVec ∘ L.pos ∘ a) (hermVec p) : ℂ) * F p).2]
    simp only [vol_integral_straightPt.1, mul_assoc]
  have hdet : ContinuousOn (fun q => ((fderiv ℝ P q).det : ℂ)) (corner ℝ 3) := by
    have c1 : ContinuousOn (fderiv ℝ P) (corner ℝ 3) := (hP2.continuousOn_fderiv_of_isOpen hVo (by norm_num)).mono hr
    exact Complex.continuous_ofReal.comp_continuousOn (ContinuousLinearMap.continuous_det.comp_continuousOn c1)
  have hPc : ContinuousOn P (corner ℝ 3) := hP.continuousOn.mono hr
  have hci : ∀ F : (Fin 3 → ℝ) → ℂ, (∀ p ∈ U₀, ContinuousAt F p) → IntegrableOn (fun q => ((fderiv ℝ P q).det : ℂ) * F (P q)) (corner ℝ 3) := fun F hF =>
    (hdet.mul fun q hq => (hF _ (hn q hq).2).comp_continuousWithinAt (hPc q hq)).integrableOn_compact (isCompact_corner 3)
  have hdv : ∀ p ∈ U₀, ContinuousAt (div V) p := fun p hp => by
    show ContinuousAt (fun p => ∑ i, fderiv ℝ (fun q => V q i) p (Pi.single i 1)) p
    exact tendsto_finset_sum _ fun i _ => (((hV p (hUW0 hp) i).fderiv_right (m := 0) (by norm_num)).clm_apply contDiffAt_const).continuousAt
  have hd0 : ∀ p ∈ U₀, ContinuousAt κ₀ p := fun p hp => by
    refine (continuousAt_density fun i j => (hs0.smooth i j).contDiffAt (hs0.isOpen.mem_nhds hp)).congr ?_
    filter_upwards [hs0.isOpen.mem_nhds hp] with q hq
    simp only [κ₀, hκ U₀ β₀ hUW0 hs0 q hq, add_sub_cancel_right]
  have hsum : ∫ q in corner ℝ 3, ((fderiv ℝ P q).det : ℂ) * κ (P q) =
      (∫ q in corner ℝ 3, ((fderiv ℝ P q).det : ℂ) * κ₀ (P q)) + ∫ q in corner ℝ 3, ((fderiv ℝ P q).det : ℂ) * div V (P q) := by
    rw [← integral_add (hci κ₀ hd0) (hci _ hdv)]
    refine setIntegral_congr_fun (isCompact_corner 3).isClosed.measurableSet fun q _ => ?_
    simp only [κ₀]; ring
  have hst := integral_div_cell (W := V) (U := W) hWo hVo hr hP2 (fun i p hp => (hV p hp i).contDiffWithinAt) fun q hq => hUW0 (hn q hq).2
  have hfa : ∀ i : Fin 4, triFlux V (fun r => P (face i r)) = triFlux V (straightPt (L.pos ∘ a ∘ i.succAbove)) := fun i =>
    congrArg (triFlux V) (funext fun r => hf (L.pos ∘ a) i r)
  rw [hfa, hfa, hfa, hfa] at hst
  rw [hi κ₀] at h2
  rw [hi κ, hsum, hst, map_add, map_sub, map_add, map_sub, add_right_comm, h2]
  abel

end QOU.HyperbolicVolume.Neumann
