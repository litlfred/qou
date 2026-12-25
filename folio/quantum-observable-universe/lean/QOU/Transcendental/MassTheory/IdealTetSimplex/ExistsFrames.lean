import QOU.Core.HermitianFrame
import QOU.Transcendental.MassTheory.IdealTetSimplex.FaceFormsDual
import QOU.Transcendental.MassTheory.IdealGluingQuotient.FaceValue

/-!
# Ideal tetrahedra as simplices: `exists_frames`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `exists_frames`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius QOU.Core.UnitSphereInversion
open QOU.Core.HermitianCone QOU.Core.IdealGluingCombinatorics QOU.Core.IdealFaceForm
open QOU.Core.IdealTetHermitianFaces QOU.Core.MobiusDivisionRing
open QOU.Archimedean.IdealPoincareFaceStep
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Frames of a placed gluing.** Each tetrahedron has vertex matrices and dual functionals that define its faces, and a
face pairing carries the vertex matrices of its face to those of the partner. -/
theorem exists_frames {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions) :
    ∃ T : Fin n → Frame, (∀ i k, ∃ a : ℝ, 0 < a ∧ ∀ p : Fin 3 → ℝ, faceVal D p (i, 1) k = a * (T i).l k (lift p)) ∧
      ∀ i k m, m ≠ k → hermAct (ent (ofSL (D.pair i k))) ((T i).w m • rk ((T i).v m)) =
        (T (D.partner i k).1).w (D.perm i k m) • rk ((T (D.partner i k).1).v (D.perm i k m)) := by
  obtain ⟨⟨ψ, hψ0, hpv⟩, -, hdet⟩ := D.placed_link_data hC
  have hβ : ∀ i k, Horiz (pullSL (D.stdForms i k) (D.g i)⁻¹).β := fun i k =>
    horiz_pullSL_β _ (horiz_tetForms_β _ _ _ k) _
  have hw : ∀ c, 0 < ‖ψ c‖⁻¹ := fun c => inv_pos.2 (norm_pos_iff.2 (hψ0 c))
  let T : Fin n → Frame := fun i =>
    { v := fun m => D.vtx (i, m)
      w := fun m => ‖ψ (i, m)‖⁻¹
      F := fun k => pullSL (D.stdForms i k) (D.g i)⁻¹
      w_pos := fun m => hw _
      vdet_ne := hdet i
      horiz := hβ i
      face := fun k => (face_forms_dual D hC.toEdgeConditions i k).1
      pos := fun k => (face_forms_dual D hC.toEdgeConditions i k).2 }
  refine ⟨T, fun i k => ⟨(T i).scale k, (T i).scale_pos k, fun p => ?_⟩, fun i k m hm => ?_⟩
  · rw [← (T i).eval_eq, faceVal, one_mul]
  · obtain ⟨d, hd, h1, h2⟩ := hpv i k m hm
    show hermAct _ (‖ψ (i, m)‖⁻¹ • rk (D.vtx (i, m))) = ‖ψ _‖⁻¹ • rk (D.vtx _)
    rw [hermAct_smul, hermAct_rk, h1]
    have h3 : ∀ v : ℂ × ℂ, rk (d • v) = normSq d • rk v := by
      intro v
      refine Prod.ext (normSq_mul _ _) (Prod.ext ?_ (normSq_mul _ _))
      simp only [rk, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, map_mul, real_smul, ← mul_conj]
      ring
    rw [h3, smul_smul]
    congr 1
    have h4 : normSq d * ‖ψ ((D.partner i k).1, D.perm i k m)‖ = ‖ψ (i, m)‖ := by
      rw [← h2, norm_mul, norm_pow, normSq_eq_norm_sq]
    rw [← h4, mul_inv, mul_right_comm, inv_mul_cancel₀ (normSq_pos.2 hd).ne', one_mul]

end QOU.Archimedean.IdealPoincareGlobalStep
