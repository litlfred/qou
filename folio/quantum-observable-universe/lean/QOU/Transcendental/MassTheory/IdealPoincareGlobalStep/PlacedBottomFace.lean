/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspChimney
import QOU.Transcendental.MassTheory.IdealPoincareFaceStep
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkData

/-!
# The face of a developed tetrahedron opposite its cusp is a hemisphere

Let `D` be a placed ideal gluing satisfying the hypotheses of Poincaré's theorem, and develop
its tetrahedron `i` by `G'`, so that its face forms are
`F_k = (G' g_i)⁻¹* (tetForms … k) (G' g_i)⁻¹`. If `G'` puts the vertex `m` at `∞`, the face
`m` opposite the cusp is a hemisphere, `A > 0` (`QOU.Core.EdgeWedge.farFace_A_pos`, with the
orientation `8 sin α sin β sin γ · i` of the chimney), and its boundary circle passes through
the shadows of the three other vertices (`QOU.Core.EdgeWedge.qb_vertex_eq_zero` and
`QOU.Core.CuspChimney.qb_shadow`; these vertices are finite by `placed_link_data`). With
`placed_vertical_face` this says that near its cusp the developed tetrahedron is the chimney
over its link triangle, cut off below by this hemisphere.

Archimedean step: T3 placed_bottom_face

-- Ref: [thurston1978] Ch. 4 (near a cusp an ideal tetrahedron is a chimney over its link
-- triangle)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex Real QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm
open QOU.Core.GeodesicHermitianMobius QOU.Core.IdealTetHermitianFaces QOU.Core.IdealFaceForm
open QOU.Core.IdealTetSideForms QOU.Core.PlacedTetSides QOU.Core.IdealGluingCombinatorics
open QOU.Core.MobiusDivisionRing QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTriangle
open QOU.Core.CuspLinkShadow QOU.Core.CuspLinkTiles QOU.Core.EdgeWedge QOU.Core.CuspChimney
open QOU.Archimedean.IdealPoincareFaceStep
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The face of a developed tetrahedron opposite its cusp is a hemisphere through the
shadows of the other three vertices.** -/
theorem placed_bottom_face {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.EdgeConditions)
    (i : Fin n) (G' : SL2C) {m : Fin 4} {μ : ℂ}
    (hm : linSL G' (D.vtx (i, m)) = (μ, 0)) (F : HermForm ℝ)
    (hF : F = pullSL (tetForms
        ((Complex.exp (D.t i * Complex.I)).re, (Complex.exp (D.t i * Complex.I)).im)
        ((Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I)).re,
          (Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I)).im)
        ((Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I)).re,
          (Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I)).im)
        m) (G' * D.g i)⁻¹) :
    Horiz F.β ∧ 0 < F.A ∧
      ∀ a, a ≠ m → qb F (shadow (linSL G' (D.vtx (i, a))), 1) = 0 := by
  obtain ⟨-, -, hdet⟩ := D.placed_vertex_data hC
  -- `|e^{iθ}| = 1`
  have hn : ∀ x : ℝ, Complex.normSq (Complex.exp (x * Complex.I)) = 1 := fun x => by
    rw [Complex.normSq_apply, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
    nlinarith [Real.sin_sq_add_cos_sq x]
  -- the chimney is oriented
  have hsinpos : 0 < Real.sin (D.α i) * Real.sin (D.β i) * Real.sin (D.γ i) := by
    have h1 := hC.α_pos i
    have h2 := hC.β_pos i
    have h3 := hC.γ_pos i
    have hs := hC.angle_sum i
    refine mul_pos (mul_pos ?_ ?_) ?_ <;> apply Real.sin_pos_of_pos_of_lt_pi <;> linarith
  have hor : orient4 (stdV (Complex.exp (D.t i * Complex.I))
      (Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I))
      (Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I))) ≠ 0 := by
    rw [orient4_stdV_exp (hC.angle_sum i)]
    refine mul_ne_zero ?_ Complex.I_ne_zero
    exact_mod_cast (by nlinarith : (8 * Real.sin (D.α i) * Real.sin (D.β i) * Real.sin (D.γ i) : ℝ) ≠ 0)
  -- the chosen vertex vectors
  choose κ hκ0 hκ using hC.vertex_spec
  have hVpair : ∀ x, D.vtx (i, x) = κ i x • linSL (D.g i)
      (stdV (Complex.exp (D.t i * Complex.I)) (Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I))
        (Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I)) x) := by
    intro x
    change ((D.V i x 0, D.V i x 1) : ℂ × ℂ) = _
    rw [hκ i x]
    have hx : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 := by fin_cases x <;> simp
    rcases hx with rfl | rfl | rfl | rfl <;>
      simp [stdVertex, stdVertexOf, sl_mulVec_zero, sl_mulVec_one, linSL, lin, stdV, mul_comm]
  obtain ⟨c, hc, hH⟩ := qb_pullSL_tetForms (G' * D.g i) _ _ _ (hn _) (hn _) (hn _) hor (κ i)
    (hκ0 i) m
  rw [← hF] at hH
  set v : Fin 4 → ℂ × ℂ := fun x => linSL G' (D.vtx (i, x)) with hv
  have hvv : (fun x => κ i x • linSL (G' * D.g i) (stdV (Complex.exp (D.t i * Complex.I))
      (Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I))
      (Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I)) x)) = v := by
    funext x
    rw [hv]
    simp only
    rw [hVpair x, linSL_smul, linSL_mul]
  rw [hvv] at hH
  have hβ : Horiz F.β := by rw [hF]; exact horiz_pullSL_β _ (horiz_tetForms_β _ _ _ m) _
  -- every vertex but the cusp is finite
  have hfin : ∀ y, y ≠ m → (v y).2 ≠ 0 := by
    intro y hy h0
    apply hdet i m y (Ne.symm hy)
    rw [← vdet_linSL G']
    change vdet (v m) (v y) = 0
    rw [show v m = (μ, 0) from hm]
    simp [vdet, h0]
  -- the developed tetrahedron is positively oriented
  have horv : orient4 v = (((∏ x, Complex.normSq (κ i x)) *
      (8 * Real.sin (D.α i) * Real.sin (D.β i) * Real.sin (D.γ i)) : ℝ) : ℂ) * Complex.I := by
    rw [← hvv, orient4_smul, orient4_linSL, orient4_stdV_exp (hC.angle_sum i)]
    simp only [mul_star_eq]
    push_cast
    ring
  have ho0 : ((∏ x, Complex.normSq (κ i x)) *
      (8 * Real.sin (D.α i) * Real.sin (D.β i) * Real.sin (D.γ i)) : ℝ) ≠ 0 := by
    refine (mul_pos (Finset.prod_pos fun x _ => Complex.normSq_pos.mpr (hκ0 i x)) ?_).ne'
    linarith
  have hvm : v m = μ • ((1 : ℂ), (0 : ℂ)) := by
    rw [show v m = (μ, 0) from hm]; simp
  refine ⟨hβ, farFace_A_pos hβ hc hH horv ho0 hvm, fun a ha => ?_⟩
  have h0 := qb_vertex_eq_zero hc hH ha
  rw [qb_shadow F hβ (hfin a ha)] at h0
  exact (mul_eq_zero.mp h0).resolve_left (Complex.normSq_pos.mpr (hfin a ha)).ne'

end QOU.Archimedean.IdealPoincareGlobalStep
