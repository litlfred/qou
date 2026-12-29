import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.DivPull
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriDetMap
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DivCorner
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.Face

/-!
# Stokes for the 2-form of a vector field on a curved simplex

Archimedean step: T3 integral_div_cell
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Core.CornerSimplex

/-- The flux of the vector field `W` through the triangle `P`. -/
noncomputable def triFlux (W : (Fin 3 → ℝ) → Fin 3 → ℂ) (P : (Fin 2 → ℝ) → Fin 3 → ℝ) : ℂ :=
  ∫ r in corner ℝ 2, triDet (W (P r)) (partialPt P r 0) (partialPt P r 1)

/-- **Stokes on a curved simplex.** -/
theorem integral_div_cell {W : (Fin 3 → ℝ) → Fin 3 → ℂ} {U V : Set (Fin 3 → ℝ)} {P : (Fin 3 → ℝ) → Fin 3 → ℝ} (hU : IsOpen U) (hV : IsOpen V)
    (hS : corner ℝ 3 ⊆ V) (hP : ContDiffOn ℝ 2 P V) (hW : ∀ i, ContDiffOn ℝ 1 (fun p => W p i) U) (hPU : ∀ q ∈ corner ℝ 3, P q ∈ U) :
    ∫ q in corner ℝ 3, ((fderiv ℝ P q).det : ℂ) * div W (P q) =
      triFlux W (fun r => P (face 0 r)) - triFlux W (fun r => P (face 1 r)) + triFlux W (fun r => P (face 2 r)) - triFlux W fun r => P (face 3 r) := by
  have hO : IsOpen (V ∩ P ⁻¹' U) := hP.continuousOn.isOpen_inter_preimage hV hU
  have hPd : ∀ q ∈ V ∩ P ⁻¹' U, ContDiffAt ℝ 2 P q := fun q hq => hP.contDiffAt (hV.mem_nhds hq.1)
  have h1 := fun q (hq : q ∈ V ∩ P ⁻¹' U) => div_pullField (hPd q hq) fun i => (hW i).contDiffAt (hU.mem_nhds hq.2)
  have hsub : corner ℝ 3 ⊆ V ∩ P ⁻¹' U := fun q hq => ⟨hS hq, hPU q hq⟩
  have h2 : ∀ q ∈ corner ℝ 3, ((fderiv ℝ P q).det : ℂ) * div W (P q) = div (pullField W P) q := fun q hq => by
    rw [(h1 q (hsub hq)).2, ← triDet_partialPt_eq_det]; rfl
  -- the derivatives on a face
  have hd : ∀ (i : Fin 4), ∀ r ∈ corner ℝ 2, ∀ k j, partialPt (fun r => P (face i r)) r k j = ∑ m, faceEdge i k m * partialPt P (face i r) m j := fun i r hr k j => by
    obtain ⟨L, hL, hLe⟩ := exists_hasFDerivAt_face i
    have h3 := ((hPd _ (hsub (face_mem i hr))).differentiableAt (by norm_num)).hasFDerivAt.comp r (hL r)
    have h4 : partialPt (fun r => P (face i r)) r k = fderiv ℝ P (face i r) (faceEdge i k) := by
      have h5 : fderiv ℝ (fun r => P (face i r)) r = _ := h3.fderiv
      rw [partialPt, h5, ContinuousLinearMap.comp_apply, hLe]
    have h5 : (faceEdge i k : Fin 3 → ℝ) = ∑ m, (faceEdge i k m : ℝ) • (Pi.single m (1 : ℝ) : Fin 3 → ℝ) := by
      funext l; simp [Finset.sum_apply, Pi.single_apply]
    rw [h4]
    conv_lhs => rw [h5]
    rw [map_sum, Finset.sum_apply]
    exact Finset.sum_congr rfl fun m _ => by rw [map_smul]; rfl
  have hm : MeasurableSet (corner ℝ 2) := (isCompact_corner 2).isClosed.measurableSet
  rw [setIntegral_congr_fun (isCompact_corner 3).isClosed.measurableSet h2, integral_div_corner hO hsub fun i q hq => ((h1 q hq).1 i).contDiffWithinAt]
  have e0 : ∫ r in corner ℝ 2, (pullField W P ![1 - r 0 - r 1, r 0, r 1] 0 + pullField W P ![1 - r 0 - r 1, r 0, r 1] 1 +
      pullField W P ![1 - r 0 - r 1, r 0, r 1] 2) = triFlux W fun r => P (face 0 r) := setIntegral_congr_fun hm fun r hr => by
    simp only [triDet, hd 0 r hr, Fin.sum_univ_three]
    simp [faceEdge, face, pullField, triDet]; ring
  have e1 : ∫ r in corner ℝ 2, pullField W P ![0, r 0, r 1] 0 = triFlux W fun r => P (face 1 r) := setIntegral_congr_fun hm fun r hr => by
    simp only [triDet, hd 1 r hr, Fin.sum_univ_three]
    simp [faceEdge, face, pullField, triDet]
  have e2 : ∫ r in corner ℝ 2, pullField W P ![r 0, 0, r 1] 1 = -triFlux W fun r => P (face 2 r) := by
    rw [triFlux, ← integral_neg]
    refine setIntegral_congr_fun hm fun r hr => ?_
    simp only [triDet, hd 2 r hr, Fin.sum_univ_three]
    simp [faceEdge, face, pullField, triDet]; ring
  have e3 : ∫ r in corner ℝ 2, pullField W P ![r 0, r 1, 0] 2 = triFlux W fun r => P (face 3 r) := setIntegral_congr_fun hm fun r hr => by
    simp only [triDet, hd 3 r hr, Fin.sum_univ_three]
    simp [faceEdge, face, pullField, triDet]
  rw [e0, e1, e2, e3]; ring

end QOU.HyperbolicVolume.Neumann
