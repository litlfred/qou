import QOU.Transcendental.HyperbolicVolume.Angled.Metric.Action
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.AngleFrames
import QOU.Transcendental.MassTheory.IdealGluingQuotient.GluedTets
import QOU.Core.HermitianRay

/-!
# A placed ideal tetrahedron is an ideal tetrahedron with its angles

The tetrahedra of a placed gluing are given by a matrix and a rotation. Each is the image of the standard
tetrahedron with the same angles under an isometry of `ℍ³`.

Archimedean step: T3 isIdealTet_of_placed
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core
open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open QOU.Core.QuaternionPoincare QOU.Core.PlacedTetSides QOU.Core.HermitianCone QOU.Core.CuspScaling
open QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius QOU.Core.IdealTetHermitianFaces
open QOU.Archimedean.IdealPoincareGlobalStep QOU.Core.SimplexGluing QOU.FluidDynamics
open QOU.Archimedean.IdealPoincare.PlacedIdealGluing QOU.Core.EdgeCycleDevelop

/-- **The tetrahedra of a placed gluing are ideal tetrahedra with its angles.** -/
theorem isIdealTet_of_placed {n : ℕ} (D : PlacedIdealGluing n) (hC : D.FaceConditions)
    (hp : IsAngled D.toGluing Real.pi D.angleOf) (i : Fin n)
    (e : Point (Fin 4) ℝ 2 ≃ₜ ClosedTet D i)
    (he : ∀ x k, x.coord k = 0 ↔ faceVal D (e x).1.1 (i, 1) k = 0) :
    IsIdealTet (fun j => D.angleOf (i, j)) fun x => vecHomeo.symm (e x).1 := by
  obtain ⟨act_i, act_mul, act_one, -⟩ := act_props
  obtain ⟨D₀, h1, h2, -, T₀, hv₀, hT₀, -⟩ := exists_angleFrames hC.wellFormed hp.pos hp.tet
  let T : Frame :=
    { v := fun m => D.vtx (i, m)
      w := fun _ => 1
      F := fun k => pullSL (D.stdForms i k) (D.g i)⁻¹
      w_pos := fun _ => one_pos
      vdet_ne := (D.vertex_data hC).2.2 i
      horiz := fun k => horiz_pullSL_β _ (horiz_tetForms_β _ _ _ k) _
      face := fun k => (face_forms D hC i k).1
      pos := fun k => (face_forms D hC i k).2 }
  -- the matrix that moves the standard tetrahedron
  let κ : ℂ := Complex.exp ((D.t i / 2 : ℝ) * Complex.I)
  have hκ : κ ≠ 0 := Complex.exp_ne_zero _
  have hκ2 : ∀ θ : ℝ, κ * Complex.exp ((0 + θ : ℝ) * Complex.I) =
      κ⁻¹ * Complex.exp ((D.t i + θ : ℝ) * Complex.I) := fun θ => by
    rw [eq_inv_mul_iff_mul_eq₀ hκ, ← mul_assoc, ← Complex.exp_add, ← Complex.exp_add]
    congr 1
    push_cast
    ring
  let A : SL2C := D.g i * diagSL hκ
  have hA : ∀ m, ∃ c : ℂ, c ≠ 0 ∧ linSL A ((T₀ i).v m) = c • T.v m := by
    obtain ⟨-, hform, -⟩ := D.vertex_data hC
    obtain ⟨μ, hμ, hv⟩ := hform i
    have key : ∀ m (z : ℂ × ℂ) (ν : ℂ), ν ≠ 0 → linSL (diagSL hκ) ((T₀ i).v m) = ν • z →
        D.vtx (i, m) = μ m • linSL (D.g i) z → ∃ c : ℂ, c ≠ 0 ∧ linSL A ((T₀ i).v m) = c • T.v m := by
      intro m z ν hν h3 h4
      refine ⟨ν * (μ m)⁻¹, mul_ne_zero hν (inv_ne_zero (hμ m)), ?_⟩
      change linSL (D.g i * diagSL hκ) _ = _ • D.vtx (i, m)
      rw [linSL_mul, h3, linSL_smul, h4, smul_smul, mul_assoc, inv_mul_cancel₀ (hμ m), mul_one]
    have hκi := inv_ne_zero hκ
    intro m
    have hm : m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 := by fin_cases m <;> simp
    rcases hm with rfl | rfl | rfl | rfl
    · refine key 0 (1, 0) κ hκ ?_ (hv 0)
      rw [(hv₀ i _).1, (hv₀ i _).2, h2, linSL_diagSL]
      simp [stdVertexOf]
    · refine key 1 _ κ⁻¹ hκi ?_ (hv 1)
      rw [(hv₀ i _).1, (hv₀ i _).2, h2, linSL_diagSL]
      have := hκ2 0
      simp only [add_zero] at this
      refine Prod.ext ?_ (by simp [stdVertexOf])
      simpa [stdVertexOf] using this
    · refine key 2 _ κ⁻¹ hκi ?_ (hv 2)
      rw [(hv₀ i _).1, (hv₀ i _).2, h2, linSL_diagSL]
      exact Prod.ext (by simpa [stdVertexOf, angleOf] using hκ2 (2 * D.γ i))
        (by simp [stdVertexOf])
    · refine key 3 _ κ⁻¹ hκi ?_ (hv 3)
      rw [(hv₀ i _).1, (hv₀ i _).2, h2, linSL_diagSL]
      have := hκ2 (2 * D.γ i + 2 * D.α i)
      exact Prod.ext (by simpa [stdVertexOf, angleOf, add_assoc] using this) (by simp [stdVertexOf])
  have hface : ∀ k y, ∃ c : ℝ, 0 < c ∧ faceVal D (vecHomeo (act A y)).1 (i, 1) k =
      c * tetFace (fun j => D.angleOf (i, j)) k y := fun k y => by
    obtain ⟨α, hα, h3⟩ := Frame.l_hermAct hA k
    obtain ⟨c, hc, h4⟩ := hT₀ i k y
    obtain ⟨r, hr, h5⟩ := hermAct_lift A (vecHomeo y).2
    rw [h2] at h4
    refine ⟨T.scale k * r⁻¹ * α * c⁻¹, by have := T.scale_pos k; positivity, ?_⟩
    have h6 : faceVal D (vecHomeo (act A y)).1 (i, 1) k =
        T.scale k * T.l k (HermitianCone.lift (vecHomeo (act A y)).1) := by
      rw [← T.eval_eq, faceVal, one_mul]
    have h7 : HermitianCone.lift (vecHomeo (act A y)).1 = r⁻¹ • hermAct (HyperbolicVolume.ent (ofSL A))
        (HermitianCone.lift (vecHomeo y).1) := by
      rw [h5, inv_smul_smul₀ hr.ne', act, Homeomorph.apply_symm_apply]
    rw [h6, h7, T.l_smul, h3, h4]
    field_simp
  let f : H3 ≃ᵢ H3 := IsometryEquiv.mk' (act A) (act A⁻¹)
    (fun y => by rw [← act_mul, mul_inv_cancel, act_one]) (act_i A)
  have hin : ∀ y : ↥(upperHalf : Set (Fin 3 → ℝ)), (∀ k, 0 ≤ faceVal D y.1 (i, 1) k) ↔
      ∀ k, 0 ≤ tetFace (fun j => D.angleOf (i, j)) k (f.symm (vecHomeo.symm y)) := fun y =>
    forall_congr' fun k => by
      obtain ⟨c, hc, h⟩ := hface k (f.symm (vecHomeo.symm y))
      rw [show act A (f.symm (vecHomeo.symm y)) = vecHomeo.symm y from f.apply_symm_apply _,
        Homeomorph.apply_symm_apply] at h
      rw [h, mul_nonneg_iff_of_pos_left hc]
  refine ⟨f, e.trans ((vecHomeo.symm.trans f.symm.toHomeomorph).subtype hin), fun x =>
    ⟨(f.apply_symm_apply _).symm, fun k => (he x k).trans ?_⟩⟩
  obtain ⟨c, hc, h⟩ := hface k (f.symm (vecHomeo.symm (e x).1))
  rw [show act A (f.symm (vecHomeo.symm (e x).1)) = vecHomeo.symm (e x).1 from f.apply_symm_apply _,
    Homeomorph.apply_symm_apply] at h
  rw [h]
  exact ⟨fun h0 => (mul_eq_zero.1 h0).resolve_left hc.ne', fun h0 => mul_eq_zero_of_right _ h0⟩

end QOU.HyperbolicVolume.Angled
