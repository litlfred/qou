/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspVerticalFace
import QOU.Transcendental.MassTheory.IdealPoincareFaceStep
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkData

/-!
# A face of a developed tetrahedron through its cusp is a side of the link triangle

Let `D` be a placed ideal gluing satisfying the hypotheses of Poincaré's theorem, and develop
its tetrahedron `i` by `G'`, so that its face forms are
`F_k = (G' g_i)⁻¹* (tetForms … k) (G' g_i)⁻¹`. If `G'` puts the vertex `m` at `∞`, then each
face `k ≠ m`, through `∞` and the vertices `a, b` (`(a, b) = linkEdge m k`), is the vertical
prism over the side `a b` of the link triangle:

  `c · F_k(z + t j) = N · cross (s_b − s_a) (s_k − s_a) · cross (s_b − s_a) (z − s_a)`,

with `c, N > 0` and `s_x` the shadow of the developed vertex `x`. This is
`QOU.Core.CuspVerticalFace.vertical_face_eval` fed with the boundary values of the face forms
(`qb_pullSL_tetForms`, which needs `|e^{iθ}| = 1` and the orientation
`8 sin α sin β sin γ · i ≠ 0` of each chimney) and with the distinct vertex lines of
`placed_link_data` (every vertex but the cusp is finite).

Archimedean step: T3 placed_vertical_face

-- Ref: [thurston1978] Ch. 4 (near a cusp an ideal tetrahedron is a chimney over its link
-- triangle)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex Real QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm
open QOU.Core.GeodesicHermitianMobius QOU.Core.IdealTetHermitianFaces QOU.Core.IdealFaceForm
open QOU.Core.IdealTetSideForms QOU.Core.PlacedTetSides QOU.Core.IdealGluingCombinatorics
open QOU.Core.MobiusDivisionRing QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTriangle
open QOU.Core.CuspLinkShadow QOU.Core.CuspLinkTiles QOU.Core.PlaneTriangle
open QOU.Core.CuspVerticalFace QOU.Archimedean.IdealPoincareFaceStep
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **A face of a developed tetrahedron through its cusp is a side of the link triangle.** -/
theorem placed_vertical_face {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.EdgeConditions)
    (i : Fin n) (G' : SL2C) {m k : Fin 4} (hmk : m ≠ k) {μ : ℂ} (hμ : μ ≠ 0)
    (hm : linSL G' (D.vtx (i, m)) = (μ, 0)) :
    ∃ c N : ℝ, 0 < c ∧ 0 < N ∧ ∀ p : Fin 3 → ℝ,
      c * (pullSL (tetForms
        ((Complex.exp (D.t i * Complex.I)).re, (Complex.exp (D.t i * Complex.I)).im)
        ((Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I)).re,
          (Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I)).im)
        ((Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I)).re,
          (Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I)).im)
        k) (G' * D.g i)⁻¹).eval (emb p) =
      N * (cross (shadow (linSL G' (D.vtx (i, (linkEdge m k).2))) -
            shadow (linSL G' (D.vtx (i, (linkEdge m k).1))))
          (shadow (linSL G' (D.vtx (i, k))) - shadow (linSL G' (D.vtx (i, (linkEdge m k).1)))) *
        cross (shadow (linSL G' (D.vtx (i, (linkEdge m k).2))) -
            shadow (linSL G' (D.vtx (i, (linkEdge m k).1))))
          (⟨p 0, p 1⟩ - shadow (linSL G' (D.vtx (i, (linkEdge m k).1))))) := by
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
    (hκ0 i) k
  set v : Fin 4 → ℂ × ℂ := fun x => linSL G' (D.vtx (i, x)) with hv
  have hvv : (fun x => κ i x • linSL (G' * D.g i) (stdV (Complex.exp (D.t i * Complex.I))
      (Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I))
      (Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I)) x)) = v := by
    funext x
    rw [hv]
    simp only
    rw [hVpair x, linSL_smul, linSL_mul]
  rw [hvv] at hH
  -- every vertex but the cusp is finite
  have hfin : ∀ y, y ≠ m → (v y).2 ≠ 0 := by
    intro y hy h0
    apply hdet i m y (Ne.symm hy)
    rw [← vdet_linSL G']
    change vdet (v m) (v y) = 0
    rw [show v m = (μ, 0) from hm]
    simp [vdet, h0]
  obtain ⟨hma, hmb, -, -, -⟩ := linkEdge_ne m k hmk
  obtain ⟨-, N, hN, hev⟩ := vertical_face_eval v hmk hμ hm (hfin _ hma) (hfin _ hmb)
    (hfin _ (Ne.symm hmk)) _ (horiz_pullSL_β _ (horiz_tetForms_β _ _ _ k) _) hc hH
  exact ⟨c, N, hc, hN, hev⟩

end QOU.Archimedean.IdealPoincareGlobalStep
