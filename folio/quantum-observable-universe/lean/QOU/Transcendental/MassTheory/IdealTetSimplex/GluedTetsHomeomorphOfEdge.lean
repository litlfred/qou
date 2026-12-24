import QOU.Transcendental.SimplexShift.Homeo
import QOU.Transcendental.MassTheory.IdealTetSimplex.ExistsEdgeShift
import QOU.Transcendental.MassTheory.IdealTetSimplex.FaceFormsDual
import QOU.Transcendental.MassTheory.IdealTetSimplex.FrameHomeo
import QOU.Transcendental.MassTheory.IdealTetSimplex.GluedTetsHomeomorphOfMaps
import QOU.Transcendental.MassTheory.IdealTetSimplex.ToPtHermAct
import QOU.Transcendental.MassTheory.IdealGluingQuotient.FaceValue

/-!
# Ideal tetrahedra as simplices: `gluedTets_homeomorph_of_edge`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `gluedTets_homeomorph_of_edge`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius QOU.Core.UnitSphereInversion
open QOU.Core.SimplexGluing QOU.Core.HermitianCone QOU.Core.IdealGluingCombinatorics QOU.Core.IdealFaceForm
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Core.IdealTetHermitianFaces QOU.Core.MobiusDivisionRing QOU.Archimedean.IdealPoincareFaceStep
open QOU.Archimedean.SimplexShift

/-- **The glued ideal tetrahedra are the glued simplices without their vertices**, also when the structure is not
complete. The straight map of each tetrahedron from barycentric coordinates respects a face pairing only up to the
factors by which it scales the vertices. Round an edge these factors cancel, so shifts of the simplices correct them. -/
theorem gluedTets_homeomorph_of_edge {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.EdgeConditions) :
    ∃ e : Glue.Space (Glue.ofGluing D.toGluing) ℝ 2 ≃ₜ GluedTets D,
      ∃ φ : ∀ i, Point (Fin 4) ℝ 2 ≃ₜ ClosedTet D i,
        (∀ i p, e (Glue.pt _ i p) = Quot.mk _ ⟨i, φ i p⟩) ∧
        (∀ i p k, p.coord k = 0 ↔ faceVal D (φ i p).1.1 (i, 1) k = 0) := by
  obtain ⟨S, d, hS, hd, hstep⟩ := exists_edge_shift D hC
  let T : Fin n → Frame := fun i =>
    { v := fun m => D.vtx (i, m)
      w := fun _ => 1
      F := fun k => pullSL (D.stdForms i k) (D.g i)⁻¹
      w_pos := fun _ => one_pos
      vdet_ne := (D.placed_vertex_data hC).2.2 i
      horiz := fun k => horiz_pullSL_β _ (horiz_tetForms_β _ _ _ k) _
      face := fun k => (face_forms_dual D hC i k).1
      pos := fun k => (face_forms_dual D hC i k).2 }
  have hT : ∀ i k, ∃ a : ℝ, 0 < a ∧ ∀ p : Fin 3 → ℝ, faceVal D p (i, 1) k = a * (T i).l k (lift p) := fun i k =>
    ⟨(T i).scale k, (T i).scale_pos k, fun p => by rw [← (T i).eval_eq, faceVal, one_mul]⟩
  choose E hE using fun i => exists_shiftHomeo (S i) (fun u v => hS i u v) 2
  have hcl : ∀ i (p : ↥(upperHalf : Set (Fin 3 → ℝ))), (∀ k, 0 ≤ (T i).l k (lift p.1)) ↔
      ∀ k, 0 ≤ faceVal D p.1 (i, 1) k := by
    intro i p
    refine forall_congr' fun k => ?_
    obtain ⟨a, ha, h⟩ := hT i k
    rw [h, mul_nonneg_iff_of_pos_left ha]
  let φ : ∀ i, Point (Fin 4) ℝ 2 ≃ₜ ClosedTet D i := fun i =>
    (E i).trans ((T i).homeo.trans (Homeomorph.subtype (Homeomorph.refl _) (hcl i)))
  have hφ : ∀ i p, (φ i p).1.1 = toPt ((T i).mat (E i p).coord) := fun i p => rfl
  have hQ : ∀ i (p : Point (Fin 4) ℝ 2), 0 < Q ((T i).mat p.coord) := fun i p => ((T i).Q_mat_pos_iff p.nonneg).2 p.card
  have hc : ∀ i (p : Point (Fin 4) ℝ 2), 0 < ((T i).mat p.coord).2.2 := fun i p => (T i).mat_c_pos p.nonneg (hQ i p)
  have hmem : ∀ i (p : Point (Fin 4) ℝ 2), 0 < (∑ u, p.coord u * factor (S i) p.coord u) ∧
      ∀ v, shift (S i) p.coord v = 0 ↔ p.coord v = 0 := fun i p =>
    let h := shift_mem (S i) (p := p.coord) ⟨p.nonneg, p.sum_eq⟩; ⟨h.1, h.2.2⟩
  have hface : ∀ i p k, p.coord k = 0 ↔ faceVal D (φ i p).1.1 (i, 1) k = 0 := by
    intro i p k
    obtain ⟨a, ha, h⟩ := hT i k
    rw [h, hφ, lift_toPt (hQ i _).le (hc i _).ne', Frame.l_smul, Frame.l_mat, hE, ← (hmem i p).2 k]
    simp [ha.ne', (hc i (E i p)).ne']
  -- the vertex matrices before the normalization
  have hmat : ∀ i (p : Point (Fin 4) ℝ 2), (T i).mat (E i p).coord =
      (∑ u, p.coord u * factor (S i) p.coord u)⁻¹ • ∑ m, (p.coord m * factor (S i) p.coord m) • rk (D.vtx (i, m)) := by
    intro i p
    rw [Frame.mat, Finset.smul_sum]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [hE, shift]
    show _ • (1 : ℝ) • rk (D.vtx (i, m)) = _
    rw [one_smul, smul_smul, inv_mul_eq_div]
  have hpair : ∀ i k (τ : Equiv.Perm (Fin 4)) (p : Point (Fin 4) ℝ 2), (∀ v, D.perm i k v = τ v) → p.coord k = 0 →
      (φ (D.partner i k).1 (p.map τ)).1.1 = poincareExt (D.pair i k : SL2C) (φ i p).1.1 := by
    intro i k τ p hτ hk
    let L : Fin 4 → ℝ := fun m => Real.log (Complex.normSq (d i k m))
    let c : ℝ := ∑ u, L u * p.coord u
    have hfac : ∀ m, m ≠ k → factor (S (D.partner i k).1) (p.map τ).coord (τ m) =
        factor (S i) p.coord m * Complex.normSq (d i k m) * Real.exp (-c) := by
      intro m hm
      have h1 : ∑ u, S (D.partner i k).1 (τ m) u * (p.map τ).coord u = ∑ u, S i m u * p.coord u + L m + -c := by
        have h2 : L m = ∑ u, L m * p.coord u := by rw [← Finset.mul_sum, p.sum_eq, mul_one]
        rw [← Equiv.sum_comp τ, h2, ← sub_eq_add_neg, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun u _ => ?_
        rw [Point.map_coord]
        by_cases hu : u = k
        · rw [hu, hk]; ring
        · rw [← hτ m, ← hτ u, hstep i k m u hm hu]
          show (_ + (L m - L u)) * _ = _
          ring
      rw [factor, factor, h1, Real.exp_add, Real.exp_add, Real.exp_log (Complex.normSq_pos.2 (hd i k m hm).1)]
    have hrk : ∀ m, m ≠ k → hermAct (ent (ofSL (D.pair i k))) (rk (D.vtx (i, m))) =
        Complex.normSq (d i k m) • rk (D.vtx ((D.partner i k).1, τ m)) := by
      intro m hm
      rw [hermAct_rk, (hd i k m hm).2, ← hτ m]
      refine Prod.ext (normSq_mul _ _) (Prod.ext ?_ (normSq_mul _ _))
      simp only [rk, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, map_mul, real_smul, ← mul_conj]
      ring
    have hsum : ∑ m, ((p.map τ).coord m * factor (S (D.partner i k).1) (p.map τ).coord m) •
        rk (D.vtx ((D.partner i k).1, m)) = Real.exp (-c) • hermAct (ent (ofSL (D.pair i k)))
          (∑ m, (p.coord m * factor (S i) p.coord m) • rk (D.vtx (i, m))) := by
      rw [hermAct_sum, ← Equiv.sum_comp τ, Finset.smul_sum]
      refine Finset.sum_congr rfl fun m _ => ?_
      rw [Point.map_coord]
      by_cases hm : m = k
      · rw [hm, hk]; simp
      · rw [hfac m hm, hrk m hm, smul_smul, smul_smul]
        congr 1; ring
    set Z := ∑ u, p.coord u * factor (S i) p.coord u with hZ
    set Z' := ∑ u, (p.map τ).coord u * factor (S (D.partner i k).1) (p.map τ).coord u with hZ'
    have hZ0 : 0 < Z := (hmem i p).1
    have hZ0' : 0 < Z' := (hmem _ (p.map τ)).1
    set X := (T i).mat (E i p).coord with hX
    have hXs : ∑ m, (p.coord m * factor (S i) p.coord m) • rk (D.vtx (i, m)) = Z • X := by
      rw [hX, hmat, smul_smul, mul_inv_cancel₀ hZ0.ne', one_smul]
    have hm : toPt X ∈ upperHalf := toPt_mem (hQ i _) (hc i _)
    obtain ⟨N, hN, h⟩ := hermAct_lift (D.pair i k) hm
    have hX' : X = X.2.2 • lift (toPt X) := by rw [lift_toPt (hQ i _).le (hc i _).ne', smul_inv_smul₀ (hc i _).ne']
    rw [hφ, hφ, hmat, hsum, hXs, ← hX]
    conv_lhs => rw [hX', hermAct_smul, hermAct_smul, h, smul_smul, smul_smul, smul_smul, smul_smul]
    exact toPt_smul_lift (mul_pos (mul_pos (mul_pos (mul_pos (inv_pos.2 hZ0') (Real.exp_pos _)) hZ0) (hc i _)) hN)
      (poincareExt_mapsTo (D.pair i k).2 hm)
  obtain ⟨e, he⟩ := gluedTets_homeomorph_of_maps D hC.wellFormed φ hface hpair
  exact ⟨e, φ, he, hface⟩

end QOU.Archimedean.IdealPoincareGlobalStep
