import QOU.Transcendental.HyperbolicVolume.Angled.Metric.IdealTet
import QOU.Transcendental.HyperbolicVolume.Isometry.VolImageIsometry
import QOU.Transcendental.MassTheory.IdealGluingQuotient.VolPreimageVecHomeo
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.HermZeroNull
import QOU.Transcendental.MassTheory.ObtuseTiling.IdealTetVolumeOfVerticesUnconditional
import QOU.Transcendental.MassTheory.IdealTetFromVertices.SareaCirclePointUnit
import QOU.Core.EdgeWedge

/-!
# The volume of an ideal tetrahedron with its faces

The open tetrahedron with the angles `a` has the volume `Λ(a₀) + Λ(a₁) + Λ(a₂)`. Its four faces lie on geodesic planes, and a
plane has volume `0`. So the tetrahedron with its faces has the same volume, and so has every image under an isometry.

Archimedean step: T3 vol_range_of_isIdealTet
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open Set MeasureTheory
open QOU.Core.QuaternionPoincare QOU.Core.UnitSphereInversion QOU.Core.GeodesicHermitianForm
open QOU.Core.IdealTetHermitianFaces QOU.Core.SimplexGluing QOU.FluidDynamics QOU.Core.GeodesicHermitianMobius
open QOU.Archimedean QOU.Archimedean.HyperbolicVolume QOU.Archimedean.IdealPoincareGlobalStep

/-- **The image of an ideal tetrahedron in `ℍ³` is a closed set of the volume `Λ(a₀) + Λ(a₁) + Λ(a₂)`.** -/
theorem vol_range_of_isIdealTet {a : Fin 3 → ℝ} (ha : ∀ j, 0 < a j) (hsum : a 0 + a 1 + a 2 = Real.pi)
    {φ : Point (Fin 4) ℝ 2 → H3} (hφ : IsIdealTet a φ) : IsClosed (range φ) ∧
      H3.vol (range φ) = ENNReal.ofReal (BlochWignerLobachevsky.Lob (a 0) + BlochWignerLobachevsky.Lob (a 1) + BlochWignerLobachevsky.Lob (a 2)) := by
  have hcp : ∀ x : ℝ, ((Complex.exp (x * Complex.I)).re, (Complex.exp (x * Complex.I)).im) = circlePoint 1 x := fun x => by
    simp [circlePoint, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
  set P₁ := circlePoint 1 0 with h₁
  set P₂ := circlePoint 1 (0 + 2 * a 2) with h₂
  set P₃ := circlePoint 1 (0 + 2 * a 2 + 2 * a 0) with h₃
  set T := tetForms P₁ P₂ P₃ with hT
  have hface : ∀ k y, tetFace a k y = (T k).eval (emb (vecHomeo y).1) := fun k y => by
    simp only [tetFace, hcp, hT, h₁, h₂, h₃]
  have hev : ∀ H : HermForm ℝ, Continuous fun p : Fin 3 → ℝ => H.eval (emb p) := fun H => by
    have e : (fun p : Fin 3 → ℝ => H.eval (emb p)) = fun p => H.A * (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2) +
        2 * (H.β.re * p 0 + H.β.imI * p 1 + H.β.imJ * p 2) + H.D :=
      funext fun p => QOU.Core.EdgeWedge.eval_emb_expand H p
    rw [e]; fun_prop
  -- no face form vanishes everywhere
  have hS : 0 < QOU.Core.SignedAreaVerticalPlane.sarea P₁ P₂ P₃ := by
    have e1 : P₃.1 * Real.cos (0 + a 2) + P₃.2 * Real.sin (0 + a 2) = Real.cos (a 2 + 2 * a 0) := by
      simp only [h₃, circlePoint, one_mul]
      rw [show a 2 + 2 * a 0 = (0 + 2 * a 2 + 2 * a 0) - (0 + a 2) by ring, Real.cos_sub]
    have e2 : Real.cos (a 2) - Real.cos (a 2 + 2 * a 0) = 2 * Real.sin (a 2 + a 0) * Real.sin (a 0) := by
      rw [Real.cos_sub_cos, show (a 2 + (a 2 + 2 * a 0)) / 2 = a 2 + a 0 by ring,
        show (a 2 - (a 2 + 2 * a 0)) / 2 = -a 0 by ring, Real.sin_neg]
      ring
    have h := sarea_circlePoint_unit 0 (a 2) P₃
    rw [e1, e2] at h
    have h0 := ha 0
    have h1 := ha 1
    have h2 := ha 2
    refine (?_ : (0 : ℝ) < _).trans_eq h.symm
    have s1 := Real.sin_pos_of_pos_of_lt_pi h2 (by linarith)
    have s2 := Real.sin_pos_of_pos_of_lt_pi (add_pos h2 h0) (by linarith)
    have s3 := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith)
    positivity
  have hne : ∀ k, ∃ p : Fin 3 → ℝ, (T k).eval (emb p) ≠ 0 := by
    have hv : ∀ b c i : ℝ × ℝ, QOU.Core.SignedAreaVerticalPlane.sarea b c i ≠ 0 →
        ∃ p : Fin 3 → ℝ, (vertForm b c i).eval (emb p) ≠ 0 := fun b c i hs =>
      ⟨![i.1, i.2, 0], by
        rw [eval_vertForm]
        exact mul_ne_zero two_ne_zero (mul_ne_zero hs hs)⟩
    intro k
    fin_cases k
    · exact ⟨0, by
        change (unitHemiForm (R := ℝ)).eval _ ≠ 0
        rw [eval_unitHemiForm]
        norm_num [nsq]⟩
    · refine hv P₂ P₃ P₁ fun e => hS.ne' ?_
      rw [← e]; unfold QOU.Core.SignedAreaVerticalPlane.sarea; ring
    · refine hv P₁ P₃ P₂ fun e => hS.ne' ?_
      rw [← neg_eq_zero, ← neg_eq_zero, neg_neg, ← neg_eq_zero, ← e]
      unfold QOU.Core.SignedAreaVerticalPlane.sarea; ring
    · exact hv P₁ P₂ P₃ hS.ne'
  -- the open tetrahedron and its four planes
  let Z : Fin 4 → Set (Fin 3 → ℝ) := fun k => {p | (T k).eval (emb p) = 0}
  have hZ : ∀ k, IsClosed (Z k) := fun k => isClosed_eq (hev _) continuous_const
  have hZ0 : ∀ k, hypVolume (Z k) = 0 := fun k =>
    withDensity_absolutelyContinuous _ _ (volume_hermZero_eq_zero _ (horiz_tetForms_β _ _ _ k) (hne k))
  have hO : IsOpen (halfSpaces T) := by
    have e : halfSpaces T = upperHalf ∩ ⋂ k, {p | 0 < (T k).eval (emb p)} := by
      ext p; simp [halfSpaces]
    rw [e]
    exact (isOpen_lt continuous_const (continuous_apply 2)).inter
      (isOpen_iInter_of_finite fun k => isOpen_lt continuous_const (hev _))
  have hOv : hypVolume (halfSpaces T) = ENNReal.ofReal (BlochWignerLobachevsky.Lob (a 0) + BlochWignerLobachevsky.Lob (a 1) + BlochWignerLobachevsky.Lob (a 2)) := by
    have e : halfSpaces T = QOU.Archimedean.idealTetrahedron P₁ P₂ P₃ := by
      rw [hT, halfSpaces_tetForms]
      ext p
      rw [mem_idealTetrahedron, hemisphereExterior, mem_setOf_eq, mem_setOf_eq, upperHalf, mem_setOf_eq, nsq]
      refine and_congr ?_ Iff.rfl
      constructor
      · rintro ⟨hz, h⟩
        exact (Real.sqrt_lt' hz).mpr (by nlinarith)
      · intro h
        have hz : 0 < p 2 := lt_of_le_of_lt (Real.sqrt_nonneg _) h
        have := (Real.sqrt_lt' hz).mp h
        exact ⟨hz, by nlinarith⟩
    rw [e, h₁, h₂, h₃, idealTetVolume_of_vertices_unconditional (ha 0) (ha 1) (ha 2) hsum]
  obtain ⟨f, e, hf⟩ := hφ
  have hr : range φ = f '' {y : H3 | ∀ k, 0 ≤ tetFace a k y} := by
    ext w
    constructor
    · rintro ⟨x, rfl⟩
      exact ⟨_, (e x).2, (hf x).1.symm⟩
    · rintro ⟨y, hy, rfl⟩
      exact ⟨e.symm ⟨y, hy⟩, by rw [(hf _).1, Homeomorph.apply_symm_apply]⟩
  rw [hr]
  refine ⟨f.toHomeomorph.isClosedMap _ ?_, ?_⟩
  · simp only [setOf_forall, hface]
    exact isClosed_iInter fun k => isClosed_le continuous_const
      ((hev _).comp (continuous_subtype_val.comp vecHomeo.continuous))
  · rw [vol_image_isometry f.isometry]
    have hsub : {y : H3 | ∀ k, 0 ≤ tetFace a k y} ⊆ (fun p => (vecHomeo p).1) ⁻¹' (halfSpaces T ∪ ⋃ k, Z k) := by
      intro y hy
      by_cases h : ∃ k, y ∈ (fun p => (vecHomeo p).1) ⁻¹' Z k
      · obtain ⟨k, hk⟩ := h
        exact Or.inr (mem_iUnion.2 ⟨k, hk⟩)
      · refine Or.inl ⟨(vecHomeo y).2, fun k => lt_of_le_of_ne ((hface k y).symm ▸ hy k) fun h0 => h ⟨k, h0.symm⟩⟩
    refine le_antisymm ?_ ?_
    · refine (measure_mono hsub).trans ((vol_preimage_vecHomeo
        (hO.measurableSet.union (MeasurableSet.iUnion fun k => (hZ k).measurableSet))).trans ?_)
      refine (measure_union_le _ _).trans ?_
      rw [measure_iUnion_null hZ0, add_zero, hOv]
    · rw [← hOv, ← vol_preimage_vecHomeo_eq hO.measurableSet fun p hp => hp.1]
      exact measure_mono fun y hy k => ((hface k y).symm ▸ (hy.2 k).le)

end QOU.HyperbolicVolume.Angled
