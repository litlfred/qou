import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Cusp.Tame
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.SimplexIntegral

/-!
# The local formula for a straight simplex with an ideal vertex

Archimedean step: T3 LabelSystem.local_formula_cusp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree QOU.HyperbolicVolume
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.FluidDynamics

variable {u : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- **The local formula with an ideal vertex.** Let the first vertex `a 0` be a point of the closed upper half space, and let the other three have
positive height. Let the straight simplex without its first vertex lie in the domain of the logarithm of `a 0`, where the frame has a smooth choice
of the sign and bounded forms, and let the other three logarithms be defined on the opposite face. Then the signed integral of the density
converges, and with the Rogers dilogarithm of the labels it is the alternating sum of the terms of the faces. -/
theorem LabelSystem.local_formula_cusp (L : LabelSystem u A) {β : (Fin 3 → ℝ) → SL2C} {U : Set (Fin 3 → ℝ)} (h : IsSheet u U β) {a : Fin 4 → A}
    (hv : ∀ j : Fin 3, 0 < L.pos (a j.succ) 2) (hU : ∀ q ∈ corner ℝ 3 \ {0}, straightPt (L.pos ∘ a) q ∈ U ∩ L.N (a 0))
    (hN : ∀ i, ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ a) (face 0 r) ∈ L.N (a i)) (hc : ∀ i j, i < j → IsLogPair (labelP L.x) L.c (a i) (a j))
    {K : ℝ} (h1 : ∀ p ∈ U ∩ L.N (a 0), ∀ i, ‖diagForm β p i‖ * p 2 ≤ K) (h2 : ∀ p ∈ U ∩ L.N (a 0), ∀ i, ‖fderiv ℝ (L.l (a 0)) p (Pi.single i 1)‖ * p 2 ≤ K)
    (h3 : ∀ p ∈ U ∩ L.N (a 0), ‖density β p‖ * p 2 ^ 3 ≤ K) {κ : (Fin 3 → ℝ) → ℂ} (hκ : ∀ p ∈ U ∩ L.N (a 0), κ p = density β p) :
    Integrable (fun y => (deg Hyperbolic.volForm (hermVec ∘ L.pos ∘ a) (liftH y) : ℂ) * (κ (coordPt y) * (coordPt y 2 : ℂ) ^ 3)) H3.vol ∧
    cls (-∫ y, (deg Hyperbolic.volForm (hermVec ∘ L.pos ∘ a) (liftH y) : ℂ) * (κ (coordPt y) * (coordPt y 2 : ℂ) ^ 3) ∂H3.vol) +
        rogQuad (labelP L.x) L.c (a 0) (a 1) (a 2) (a 3) =
      L.triTerm β (a ∘ Fin.succAbove 0) - L.triTerm β (a ∘ Fin.succAbove 1) + L.triTerm β (a ∘ Fin.succAbove 2) -
        L.triTerm β (a ∘ Fin.succAbove 3) := by
  obtain ⟨m, C, -, -, hb⟩ := straightPt_cusp_bounds (v := L.pos ∘ a) hv
  have hr : ∀ q ∈ corner ℝ 3 \ {0}, 0 < rad (L.pos ∘ a) q := fun q hq => (hb q hq).2.1
  let P := straightPt (L.pos ∘ a)
  obtain ⟨hVo, hP, hf⟩ := contDiffOn_straightPt (L.pos ∘ a)
  have hP2 : ContDiffOn ℝ 2 P {q | 0 < rad (L.pos ∘ a) q} := hP.of_le (by exact WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤))
  have hUo : IsOpen (U ∩ L.N (a 0)) := h.isOpen.inter (L.isOpen _)
  have hT := isTame_straightPt hv hUo (fun i j => (h.smooth i j).mono Set.inter_subset_left) ((L.smooth (a 0)).mono Set.inter_subset_right) hU h1 h2 h3
  let O' : Set (Fin 3 → ℝ) := {q | 0 < rad (L.pos ∘ a) q} ∩ P ⁻¹' (U ∩ L.N (a 0))
  have hO' : IsOpen O' := hP.continuousOn.isOpen_inter_preimage hVo hUo
  let O : Set (Fin 3 → ℝ) := {q | 0 < rad (L.pos ∘ a) q} ∩ P ⁻¹' (U ∩ ⋂ i, L.N (a i))
  have hO : IsOpen O := hP.continuousOn.isOpen_inter_preimage hVo (h.isOpen.inter (isOpen_iInter_of_finite fun i => L.isOpen (a i)))
  have hf0 : ∀ r ∈ corner ℝ 2, face 0 r ∈ corner ℝ 3 \ {0} := fun r hr => ⟨face_mem 0 hr, fun e => by
    have e0 : 1 - r 0 - r 1 = 0 := congrFun e 0
    have e1 : r 0 = 0 := congrFun e 1
    have e2 : r 1 = 0 := congrFun e 2
    rw [e1, e2] at e0; norm_num at e0⟩
  have H : IsLabelled L.x L.c (fun q => β (P q)) (fun i q => L.l i (P q)) a O :=
    { isOpen := hO
      subset := fun r hrr => ⟨hr _ (hf0 r hrr), (hU _ (hf0 r hrr)).1, Set.mem_iInter.2 fun i => hN i r hrr⟩
      smooth := fun i j => (h.smooth i j).comp (hP2.mono fun q hq => hq.1) fun q hq => hq.2.1
      smooth_log := fun i => (L.smooth (a i)).comp (hP2.mono fun q hq => hq.1) fun q hq => Set.mem_iInter.1 hq.2.2 i
      log := fun i q hq => L.log (a i) _ (Set.mem_iInter.1 hq.2.2 i) β (h.same _ hq.2.1)
      pair := hc }
  have e : ∀ i r, P (face i r) = straightPt (L.pos ∘ (a ∘ i.succAbove)) r := fun i r => hf (L.pos ∘ a) i r
  have e1 : ∀ i, (fun r => β (P (face i r))) = fun r => β (straightPt (L.pos ∘ (a ∘ i.succAbove)) r) := fun i => funext fun r => by rw [e]
  have e2 : ∀ i : Fin 4, (fun k r => L.l k (P (face i r))) = fun k r => L.l k (straightPt (L.pos ∘ (a ∘ i.succAbove)) r) := fun i =>
    funext fun k => funext fun r => by rw [e]
  have key := integral_density_cusp H hO' (fun q hq => ⟨hr q hq, hU q hq⟩) (fun i j => (h.smooth i j).comp (hP2.mono fun q hq => hq.1) fun q hq => hq.2.1)
    ((L.smooth (a 0)).comp (hP2.mono fun q hq => hq.1) fun q hq => hq.2.2) (fun q hq => L.log (a 0) _ hq.2.2 β (h.same _ hq.2.1)) hT
  rw [e1, e1, e1, e1, e2, e2, e2, e2] at key
  refine ⟨?_, ?_⟩
  · have hae : corner ℝ 3 =ᵐ[volume] (corner ℝ 3 \ {0} : Set (Fin 3 → ℝ)) := (diff_null_ae_eq_self (measure_singleton _)).symm
    have h4 : IntegrableOn (fun q => ((fderiv ℝ (straightPt (L.pos ∘ a)) q).det : ℂ) * κ (straightPt (L.pos ∘ a) q)) (corner ℝ 3) := by
      rw [integrableOn_congr_set_ae hae]
      refine ((integrableOn_congr_set_ae hae).1 hT.density).congr_fun (fun q hq => ?_) ((isCompact_corner 3).isClosed.measurableSet.diff (measurableSet_singleton 0))
      have hd : HasFDerivAt P (fderiv ℝ P q) q := ((hP2.contDiffAt (hVo.mem_nhds (hr q hq))).differentiableAt (by norm_num)).hasFDerivAt
      have hβd : ∀ i j, DifferentiableAt ℝ (fun p => β p i j) (P q) := fun i j =>
        ((h.smooth i j).contDiffAt (h.isOpen.mem_nhds (hU q hq).1)).differentiableAt (by norm_num)
      rw [hκ _ (hU q hq)]
      exact density_of_comp 1 hd hβd (fun i j => (hβd i j).comp q hd.differentiableAt) (Filter.Eventually.of_forall fun q => (one_mul _).symm)
    have h5 := (integral_det_straightPt hr κ).1 h4
    rw [← (vol_integral_straightPt.2.1 fun p => (deg Hyperbolic.volForm (hermVec ∘ L.pos ∘ a) (hermVec p) : ℂ) * κ p).1] at h5
    simpa only [vol_integral_straightPt.1, mul_assoc] using h5
  · rw [← vol_integral_straightPt.2.2 hr h (fun q hq => (hU q hq).1) fun q hq => hκ _ (hU q hq)]
    rw [show cls (∫ q in corner ℝ 3, density (fun q => β (straightPt (L.pos ∘ a) q)) q) = _ from key, sub_add_cancel]
    rfl

end QOU.HyperbolicVolume.Neumann
