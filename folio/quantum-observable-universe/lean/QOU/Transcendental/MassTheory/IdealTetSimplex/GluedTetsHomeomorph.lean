import QOU.Transcendental.MassTheory.IdealTetSimplex.ExistsFrames
import QOU.Transcendental.MassTheory.IdealTetSimplex.FrameHomeo
import QOU.Transcendental.MassTheory.IdealTetSimplex.ToPtHermAct
import QOU.Transcendental.MassTheory.IdealGluingQuotient.GluedTets
import QOU.Core.FigureEightTable

/-!
# Ideal tetrahedra as simplices: `gluedTets_homeomorph`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `gluedTets_homeomorph`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius QOU.Core.UnitSphereInversion
open QOU.Core.SimplexGluing QOU.Core.HermitianCone QOU.Core.IdealGluingCombinatorics QOU.Core.IdealFaceForm
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The glued ideal tetrahedra are the glued simplices without their vertices.** -/
theorem gluedTets_homeomorph {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions) :
    ∃ e : Glue.Space (Glue.ofGluing D.toGluing) ℝ 2 ≃ₜ GluedTets D,
      ∃ φ : ∀ i, Point (Fin 4) ℝ 2 ≃ₜ ClosedTet D i,
        (∀ i p, e (Glue.pt _ i p) = Quot.mk _ ⟨i, φ i p⟩) ∧
        (∀ i p k, p.coord k = 0 ↔ faceVal D (φ i p).1.1 (i, 1) k = 0) := by
  obtain ⟨T, hT, hTp⟩ := exists_frames D hC
  have hwf := hC.wellFormed
  have hcl : ∀ i (p : ↥(upperHalf : Set (Fin 3 → ℝ))), (∀ k, 0 ≤ (T i).l k (lift p.1)) ↔
      ∀ k, 0 ≤ faceVal D p.1 (i, 1) k := by
    intro i p
    refine forall_congr' fun k => ?_
    obtain ⟨a, ha, h⟩ := hT i k
    rw [h, mul_nonneg_iff_of_pos_left ha]
  let φ : ∀ i, Point (Fin 4) ℝ 2 ≃ₜ ClosedTet D i := fun i =>
    (T i).homeo.trans (Homeomorph.subtype (Homeomorph.refl _) (hcl i))
  have hφ : ∀ i p, (φ i p).1.1 = toPt ((T i).mat p.coord) := fun i p => rfl
  have hQ : ∀ i (p : Point (Fin 4) ℝ 2), 0 < Q ((T i).mat p.coord) := fun i p => ((T i).Q_mat_pos_iff p.nonneg).2 p.card
  have hc : ∀ i (p : Point (Fin 4) ℝ 2), 0 < ((T i).mat p.coord).2.2 := fun i p => (T i).mat_c_pos p.nonneg (hQ i p)
  have hface : ∀ i p k, p.coord k = 0 ↔ faceVal D (φ i p).1.1 (i, 1) k = 0 := by
    intro i p k
    obtain ⟨a, ha, h⟩ := hT i k
    rw [h, hφ, lift_toPt (hQ i p).le (hc i p).ne', map_smul, Frame.l_mat, smul_eq_mul]
    simp [ha.ne', (hc i p).ne']
  -- the bijections of vertices
  have hbij : ∀ i k, Function.Injective (D.perm i k) := fun i k =>
    Function.LeftInverse.injective (hwf.2.2.2.1 i k)
  let σ : Fin n → Fin 4 → Equiv.Perm (Fin 4) := fun i k =>
    Equiv.ofBijective (D.perm i k) (Finite.injective_iff_bijective.1 (hbij i k))
  -- a face pairing moves barycentric coordinates by the bijection of vertices
  have hpair : ∀ i k (τ : Equiv.Perm (Fin 4)) (p : Point (Fin 4) ℝ 2), (∀ v, D.perm i k v = τ v) → p.coord k = 0 →
      (φ (D.partner i k).1 (p.map τ)).1.1 = poincareExt (D.pair i k : SL2C) (φ i p).1.1 := by
    intro i k τ p hτ hk
    rw [hφ, hφ, ← toPt_hermAct _ (hQ i p) (hc i p)]
    congr 1
    rw [Frame.mat, Frame.mat, hermAct_sum, ← Equiv.sum_comp τ]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [Point.map_coord]
    by_cases hm : m = k
    · rw [hm, hk, zero_smul, zero_smul]
    · rw [hTp i k m hm, hτ]
  have hrel : ∀ a b : Fin n × Point (Fin 4) ℝ 2, Glue.Rel (Glue.ofGluing D.toGluing) a b →
      (Quot.mk (faceRel D) ⟨a.1, φ a.1 a.2⟩ : GluedTets D) = Quot.mk _ ⟨b.1, φ b.1 b.2⟩ := by
    intro a b h
    induction h with
    | rel a b h =>
      obtain ⟨⟨rfl, hτ⟩, hk⟩ := h
      exact Quot.sound ⟨_, (hface _ _ _).1 hk, rfl, hpair _ _ _ _ hτ hk⟩
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih ih' => exact ih.trans ih'
  have hrel' : ∀ a b : Σ i, ClosedTet D i, faceRel D a b →
      Glue.pt (Glue.ofGluing D.toGluing) a.1 ((φ a.1).symm a.2) = Glue.pt _ b.1 ((φ b.1).symm b.2) := by
    rintro ⟨i, a⟩ ⟨j, b⟩ ⟨k, hk, hj, hb⟩
    obtain ⟨p, rfl⟩ := (φ i).surjective a
    obtain rfl : j = (D.partner i k).1 := hj
    have hk' : p.coord k = 0 := (hface i p k).2 hk
    have h : b = φ _ (p.map (σ i k)) := Subtype.ext (Subtype.ext (hb.trans (hpair i k (σ i k) p (fun _ => rfl) hk').symm))
    subst h
    simp only [Homeomorph.symm_apply_apply]
    exact Quot.sound (Relation.EqvGen.rel _ _ (Glue.Step.mk ⟨rfl, fun _ => rfl⟩ hk'))
  let F : Glue.Space (Glue.ofGluing D.toGluing) ℝ 2 → GluedTets D :=
    Quot.lift (fun a => Quot.mk _ ⟨a.1, φ a.1 a.2⟩) fun a b h => hrel _ _ h
  let F' : GluedTets D → Glue.Space (Glue.ofGluing D.toGluing) ℝ 2 :=
    Quot.lift (fun a => Glue.pt _ a.1 ((φ a.1).symm a.2)) hrel'
  refine ⟨
    { toFun := F
      invFun := F'
      left_inv := ?_
      right_inv := ?_
      continuous_toFun := ?_
      continuous_invFun := ?_ }, φ, fun i p => rfl, hface⟩
  · rintro ⟨i, p⟩
    show Glue.pt _ i ((φ i).symm (φ i p)) = _
    rw [Homeomorph.symm_apply_apply]; rfl
  · rintro ⟨i, p⟩
    show Quot.mk _ (⟨i, φ i ((φ i).symm p)⟩ : Σ i, ClosedTet D i) = _
    rw [Homeomorph.apply_symm_apply]
  · refine continuous_quot_lift _ (continuous_quot_mk.comp ?_)
    exact continuous_sigma fun i => continuous_sigmaMk.comp (φ i).continuous
  · refine continuous_quot_lift _ (?_ : Continuous fun a : Σ i, ClosedTet D i => Glue.pt _ a.1 ((φ a.1).symm a.2))
    exact continuous_sigma fun i => (continuous_quot_mk.comp continuous_sigmaMk).comp (φ i).symm.continuous

end QOU.Archimedean.IdealPoincareGlobalStep
