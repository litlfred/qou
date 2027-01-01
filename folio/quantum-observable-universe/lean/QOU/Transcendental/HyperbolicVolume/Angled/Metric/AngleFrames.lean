import QOU.Transcendental.HyperbolicVolume.Angled.Metric.IdealTet
import QOU.Transcendental.HyperbolicVolume.Angled.FacePairing
import QOU.Transcendental.MassTheory.PlacedTets.FaceForms
import QOU.Transcendental.MassTheory.PlacedTets.FaceStep
import QOU.Core.HermitianFrame

/-!
# The tetrahedra of an angle structure

For an angle structure `p` on a gluing `G`, put every tetrahedron in standard position and choose the
face pairings in `SL₂(ℂ)`. The faces match and lie on opposite sides. Nothing is asked round the edges
or at the vertices.

Archimedean step: T3 exists_angleFrames
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core
open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open QOU.Core.QuaternionPoincare QOU.Core.PlacedTetSides QOU.Core.HermitianCone
open QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius QOU.Core.IdealTetHermitianFaces
open QOU.Archimedean.IdealPoincareGlobalStep QOU.Core.MobiusDivisionRing
open QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Tetrahedra with the angles `p` and matching faces.** -/
theorem exists_angleFrames {n : ℕ} {G : Gluing n} (h : G.WellFormed) {p : Fin n × Fin 3 → ℝ}
    (hp : ∀ i c, 0 < p (i, c)) (ht : ∀ i, ∑ c, p (i, c) = Real.pi) :
    ∃ D : PlacedIdealGluing n, D.toGluing = G ∧ D.angleOf = p ∧ D.FaceConditions ∧
      ∃ T : Fin n → Frame, (∀ i m, (T i).v m = D.vtx (i, m) ∧ D.vtx (i, m) =
          (stdVertexOf 1 0 (D.angleOf (i, 0)) (D.angleOf (i, 2)) m 0,
            stdVertexOf 1 0 (D.angleOf (i, 0)) (D.angleOf (i, 2)) m 1)) ∧
        (∀ i k y, ∃ c : ℝ, 0 < c ∧
          tetFace (fun j => D.angleOf (i, j)) k y = c * (T i).l k (HermitianCone.lift (vecHomeo y).1)) ∧
        ∀ i k, ∀ y ∈ (upperHalf : Set (Fin 3 → ℝ)), (T i).l k (HermitianCone.lift y) < 0 →
          0 < (T (D.partner i k).1).l (D.partner i k).2 (HermitianCone.lift (poincareExt (D.pair i k) y)) := by
  obtain ⟨M, hM, hv⟩ := exists_facePairing h hp ht
  let D : PlacedIdealGluing n :=
    { toGluing := G
      g := fun _ => 1
      t := fun _ => 0
      α := fun i => p (i, 0)
      β := fun i => p (i, 1)
      γ := fun i => p (i, 2)
      pair := M
      V := fun i m => stdVertexOf 1 0 (p (i, 0)) (p (i, 2)) m }
  have hC : D.FaceConditions :=
    { wellFormed := h
      α_pos := fun i => hp i 0
      β_pos := fun i => hp i 1
      γ_pos := fun i => hp i 2
      angle_sum := fun i => by rw [← ht i, Fin.sum_univ_three]
      vertex_spec := fun i m => ⟨1, one_ne_zero, (one_smul _ _).symm⟩
      pair_partner := hM
      pair_vertex := fun i k m hm => (hv i k m hm).imp fun _ h => h.2 }
  let T : Fin n → Frame := fun i =>
    { v := fun m => D.vtx (i, m)
      w := fun _ => 1
      F := fun k => pullSL (D.stdForms i k) (D.g i)⁻¹
      w_pos := fun _ => one_pos
      vdet_ne := (D.vertex_data hC).2.2 i
      horiz := fun k => horiz_pullSL_β _ (horiz_tetForms_β _ _ _ k) _
      face := fun k => (face_forms D hC i k).1
      pos := fun k => (face_forms D hC i k).2 }
  have hpull : ∀ H : HermForm ℝ, pullSL H 1 = H := fun H => by
    cases H
    simp [pullSL, HermForm.pull]
  refine ⟨D, rfl, ?_, hC, T, fun _ _ => ⟨rfl, rfl⟩, fun i k y => ⟨(T i).scale k, (T i).scale_pos k, ?_⟩,
    fun i k y hy hlt => ?_⟩
  · ext ⟨i, c⟩
    fin_cases c <;> rfl
  · rw [← (T i).eval_eq]
    change _ = (pullSL (D.stdForms i k) (1 : SL2C)⁻¹).eval _
    rw [inv_one, hpull]
    rfl
  · have h1 : ((T i).F k).eval (emb y) < 0 := by
      rw [(T i).eval_eq]
      exact mul_neg_of_pos_of_neg ((T i).scale_pos k) hlt
    have h2 := (faceStep_of_faces D hC i k hy).2 h1
    have h3 : 0 < ((T (D.partner i k).1).F (D.partner i k).2).eval
      (emb (poincareExt (D.pair i k) y)) := h2
    rw [Frame.eval_eq] at h3
    exact pos_of_mul_pos_right h3 ((T _).scale_pos _).le

end QOU.HyperbolicVolume.Angled
