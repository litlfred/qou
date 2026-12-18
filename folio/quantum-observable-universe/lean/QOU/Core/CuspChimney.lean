/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspVerticalFace
import QOU.Core.CuspLinkOrient

/-!
# QOU.Core.CuspChimney — a tetrahedron with a vertex at `∞` is a chimney

Let an ideal tetrahedron have its vertex `m` at `∞`, and let `s : Fin 4 → ℂ` be the shadows of
its vertices in the link plane, positively oriented in the order `linkCorners m`. The faces
`k ≠ m` through `∞` are vertical: by `QOU.Core.CuspVerticalFace.vertical_face_eval`, a positive
multiple of the form of face `k` at `z + t j` is a positive multiple of
`cross (s_b − s_a) (s_k − s_a) · cross (s_b − s_a) (z − s_a)`, with `(a, b) = linkEdge m k`.

* **The three vertical faces cut out the link triangle** (`chimney_iff`): the point `z + t j`
  is on the closed side of the three faces through `∞` iff `z` lies in the closed link triangle
  of the shadows, and strictly inside them iff `z` lies in the open triangle. The triangle is
  read off its three edges (`mem_tri_iff_edges`), and the orientation is positive from each
  edge (`edge_cross_pos`).
* **The bottom face over a link edge** (`eval_emb_chord`): if the boundary circle of a form
  `H` passes through the finite points `a` and `b`, then on the vertical plane over the line
  `a b` the form is `A (|b − a|² μ (μ − 1) + t²)` at `a + μ (b − a) + t j`. Two such forms
  with `A > 0` have the same sign on that plane. This is why two tetrahedra glued along a
  vertical face have their bottom faces on the same side of each point of the shared face:
  near a point strictly above one bottom face, the face crossings through the cusp stay away
  from both bottom faces.

Together these say: near its cusp, a tetrahedron is the chimney over its link triangle, cut
off below by its bottom hemisphere. Ring arithmetic.

-- Ref: [thurston1978] Ch. 4 (near a cusp an ideal tetrahedron is a chimney over its link
-- triangle); [ratcliffe] §10.4 (cusp neighbourhoods)
-/

namespace QOU.Core.CuspChimney

open QOU.Core.IdealTetSideForms QOU.Core.PlaneTriangle QOU.Core.CuspLinkTiles
open QOU.Core.CuspLinkOrient QOU.Core.CuspLinkShadow QOU.Core.GeodesicHermitianForm
open QOU.Core.QuaternionPoincare QOU.Core.EdgeWedge Quaternion

set_option maxRecDepth 100000 in
/-- **A triangle is read off its three edges.** The closed link triangle of `m` is the set of
points on the inner side of each edge `linkEdge m k`, `k ≠ m`. -/
theorem mem_tri_iff_edges (s : Fin 4 → ℂ) (m : Fin 4) (z : ℂ) :
    z ∈ tri (s (linkCorners m).1) (s (linkCorners m).2.1) (s (linkCorners m).2.2) ↔
      ∀ k, k ≠ m →
        0 ≤ cross (s (linkEdge m k).2 - s (linkEdge m k).1) (z - s (linkEdge m k).1) := by
  fin_cases m <;>
  · simp only [tri, Set.mem_setOf_eq]
    constructor
    · rintro ⟨h1, h2, h3⟩ k hk
      fin_cases k <;> simp_all [linkEdge, linkCorners]
    · intro h
      refine ⟨?_, ?_, ?_⟩
      all_goals first
        | simpa [linkEdge, linkCorners] using h 0 (by decide)
        | simpa [linkEdge, linkCorners] using h 1 (by decide)
        | simpa [linkEdge, linkCorners] using h 2 (by decide)
        | simpa [linkEdge, linkCorners] using h 3 (by decide)

set_option maxRecDepth 100000 in
/-- **The open triangle is read off its three edges.** -/
theorem mem_triInt_iff_edges (s : Fin 4 → ℂ) (m : Fin 4) (z : ℂ) :
    z ∈ triInt (s (linkCorners m).1) (s (linkCorners m).2.1) (s (linkCorners m).2.2) ↔
      ∀ k, k ≠ m →
        0 < cross (s (linkEdge m k).2 - s (linkEdge m k).1) (z - s (linkEdge m k).1) := by
  fin_cases m <;>
  · simp only [triInt, Set.mem_setOf_eq]
    constructor
    · rintro ⟨h1, h2, h3⟩ k hk
      fin_cases k <;> simp_all [linkEdge, linkCorners]
    · intro h
      refine ⟨?_, ?_, ?_⟩
      all_goals first
        | simpa [linkEdge, linkCorners] using h 0 (by decide)
        | simpa [linkEdge, linkCorners] using h 1 (by decide)
        | simpa [linkEdge, linkCorners] using h 2 (by decide)
        | simpa [linkEdge, linkCorners] using h 3 (by decide)

/-- **A positively oriented triangle is positively oriented from each edge.** -/
theorem edge_cross_pos (s : Fin 4 → ℂ) (m : Fin 4)
    (hor : 0 < cross (s (linkCorners m).2.1 - s (linkCorners m).1)
      (s (linkCorners m).2.2 - s (linkCorners m).1)) (k : Fin 4) (hk : k ≠ m) :
    0 < cross (s (linkEdge m k).2 - s (linkEdge m k).1) (s k - s (linkEdge m k).1) := by
  fin_cases m <;> fin_cases k <;> simp at hk <;> simp [linkEdge, linkCorners] at hor ⊢ <;>
    first | exact hor | exact cross_rotate_pos hor | exact cross_rotate_pos (cross_rotate_pos hor)

/-- **The three faces through `∞` cut out the link triangle.** If the face forms `F k`,
`k ≠ m`, are positive multiples of the edge functions of a positively oriented link triangle,
then `z + t j` is on the closed (open) side of all three iff `z` lies in the closed (open)
triangle. -/
theorem chimney_iff (F : Fin 4 → HermForm ℝ) (s : Fin 4 → ℂ) (m : Fin 4)
    (hor : 0 < cross (s (linkCorners m).2.1 - s (linkCorners m).1)
      (s (linkCorners m).2.2 - s (linkCorners m).1))
    (hF : ∀ k, k ≠ m → ∃ c N : ℝ, 0 < c ∧ 0 < N ∧ ∀ p : Fin 3 → ℝ,
      c * (F k).eval (emb p) = N * (cross (s (linkEdge m k).2 - s (linkEdge m k).1)
        (s k - s (linkEdge m k).1) *
          cross (s (linkEdge m k).2 - s (linkEdge m k).1) (⟨p 0, p 1⟩ - s (linkEdge m k).1)))
    (p : Fin 3 → ℝ) :
    ((∀ k, k ≠ m → 0 ≤ (F k).eval (emb p)) ↔
        (⟨p 0, p 1⟩ : ℂ) ∈ tri (s (linkCorners m).1) (s (linkCorners m).2.1)
          (s (linkCorners m).2.2)) ∧
      ((∀ k, k ≠ m → 0 < (F k).eval (emb p)) ↔
        (⟨p 0, p 1⟩ : ℂ) ∈ triInt (s (linkCorners m).1) (s (linkCorners m).2.1)
          (s (linkCorners m).2.2)) := by
  rw [mem_tri_iff_edges, mem_triInt_iff_edges]
  -- each face is the corresponding edge function, up to positive factors
  have key : ∀ k, k ≠ m → (0 ≤ (F k).eval (emb p) ↔
      0 ≤ cross (s (linkEdge m k).2 - s (linkEdge m k).1) (⟨p 0, p 1⟩ - s (linkEdge m k).1)) ∧
      (0 < (F k).eval (emb p) ↔
      0 < cross (s (linkEdge m k).2 - s (linkEdge m k).1) (⟨p 0, p 1⟩ - s (linkEdge m k).1)) := by
    intro k hk
    obtain ⟨c, N, hc, hN, h⟩ := hF k hk
    have hpos := edge_cross_pos s m hor k hk
    have hNK : 0 < N * cross (s (linkEdge m k).2 - s (linkEdge m k).1)
        (s k - s (linkEdge m k).1) := mul_pos hN hpos
    have e := h p
    rw [← mul_assoc] at e
    constructor
    · constructor
      · intro h0
        have : 0 ≤ c * (F k).eval (emb p) := mul_nonneg hc.le h0
        rw [e] at this
        exact nonneg_of_mul_nonneg_right (by linarith) hNK
      · intro h0
        have : 0 ≤ c * (F k).eval (emb p) := by rw [e]; exact mul_nonneg hNK.le h0
        exact nonneg_of_mul_nonneg_right (by linarith) hc
    · constructor
      · intro h0
        have : 0 < c * (F k).eval (emb p) := mul_pos hc h0
        rw [e] at this
        exact pos_of_mul_pos_right this hNK.le
      · intro h0
        have : 0 < c * (F k).eval (emb p) := by rw [e]; exact mul_pos hNK h0
        exact pos_of_mul_pos_right this hc.le
  exact ⟨forall₂_congr fun k hk => (key k hk).1, forall₂_congr fun k hk => (key k hk).2⟩

/-- A boundary vector with finite shadow is a multiple of `(shadow, 1)`. -/
theorem qb_shadow (H : HermForm ℝ) (hβ : Horiz H.β) {x : ℂ × ℂ} (hx : x.2 ≠ 0) :
    qb H x = Complex.normSq x.2 * qb H (shadow x, 1) := by
  rw [← qb_smul H hβ]
  congr 1
  obtain ⟨x1, x2⟩ := x
  simp only [shadow, Prod.smul_mk, smul_eq_mul, mul_one, Prod.mk.injEq, and_true]
  rw [mul_comm x1, ← mul_assoc, mul_inv_cancel₀ hx, one_mul]

/-- **A form on the vertical plane over a chord of its boundary circle.** If the boundary
circle of `H` passes through `a` and `b`, then at `a + μ (b − a) + t j` the form is
`A (|b − a|² μ (μ − 1) + t²)`. -/
theorem eval_emb_chord (H : HermForm ℝ) (hβ : Horiz H.β) {a b : ℂ} (ha : qb H (a, 1) = 0)
    (hb : qb H (b, 1) = 0) (μ : ℝ) (p : Fin 3 → ℝ)
    (hp : (⟨p 0, p 1⟩ : ℂ) = a + (μ : ℂ) * (b - a)) :
    H.eval (emb p) = H.A * (Complex.normSq (b - a) * (μ * (μ - 1)) + p 2 ^ 2) := by
  have hq : ∀ z : ℂ, qb H (z, 1) = H.A * (z.re ^ 2 + z.im ^ 2) +
      2 * (H.β.re * z.re + H.β.imI * z.im) + H.D := by
    intro z
    simp only [qb, HermForm.evalPair, Quaternion.normSq_def', cq_re, cq_imI, cq_imJ, cq_imK,
      Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
      Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star,
      hβ.1, hβ.2, Complex.one_re, Complex.one_im]
    ring
  have h0 : p 0 = a.re + μ * (b.re - a.re) := by
    have := congrArg Complex.re hp
    simpa [Complex.mul_re] using this
  have h1 : p 1 = a.im + μ * (b.im - a.im) := by
    have := congrArg Complex.im hp
    simpa [Complex.mul_im] using this
  rw [hq] at ha hb
  rw [eval_emb_expand, hβ.1, h0, h1, Complex.normSq_apply]
  simp only [Complex.sub_re, Complex.sub_im]
  linear_combination (1 - μ) * ha + μ * hb

/-- **A point on a line is an affine combination.** If `cross d u = 0` and `d ≠ 0`, then
`u` is a real multiple of `d`. -/
theorem exists_real_of_cross_eq_zero {d u : ℂ} (hd : d ≠ 0) (h : cross d u = 0) :
    ∃ μ : ℝ, u = (μ : ℂ) * d := by
  have hN : 0 < Complex.normSq d := Complex.normSq_pos.mpr hd
  refine ⟨(d.re * u.re + d.im * u.im) / Complex.normSq d, ?_⟩
  have hc : d.re * u.im - d.im * u.re = 0 := h
  apply Complex.ext
  · simp only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero]
    rw [div_mul_eq_mul_div, eq_div_iff hN.ne', Complex.normSq_apply]
    linear_combination (-d.im) * hc
  · simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero]
    rw [div_mul_eq_mul_div, eq_div_iff hN.ne', Complex.normSq_apply]
    linear_combination d.re * hc

/-- **Two forms over a common chord have the same sign over it.** If the boundary circles of
`H` and `H'` (with `A, A' > 0`) both pass through `a ≠ b`, then at every point over the line
`a b` the two forms are positive together. -/
theorem chord_pos_iff (H H' : HermForm ℝ) (hβ : Horiz H.β) (hβ' : Horiz H'.β) (hA : 0 < H.A)
    (hA' : 0 < H'.A) {a b : ℂ} (hab : a ≠ b) (ha : qb H (a, 1) = 0) (hb : qb H (b, 1) = 0)
    (ha' : qb H' (a, 1) = 0) (hb' : qb H' (b, 1) = 0) (p : Fin 3 → ℝ)
    (hp : cross (b - a) (⟨p 0, p 1⟩ - a) = 0) :
    (0 < H.eval (emb p) ↔ 0 < H'.eval (emb p)) ∧ (0 ≤ H.eval (emb p) ↔ 0 ≤ H'.eval (emb p)) := by
  obtain ⟨μ, hμ⟩ := exists_real_of_cross_eq_zero (sub_ne_zero.mpr hab.symm) hp
  have hp' : (⟨p 0, p 1⟩ : ℂ) = a + (μ : ℂ) * (b - a) := by rw [← hμ]; ring
  rw [eval_emb_chord H hβ ha hb μ p hp', eval_emb_chord H' hβ' ha' hb' μ p hp']
  exact ⟨⟨fun h => mul_pos hA' (pos_of_mul_pos_right h hA.le),
      fun h => mul_pos hA (pos_of_mul_pos_right h hA'.le)⟩,
    ⟨fun h => mul_nonneg hA'.le (nonneg_of_mul_nonneg_right h hA),
      fun h => mul_nonneg hA.le (nonneg_of_mul_nonneg_right h hA')⟩⟩

end QOU.Core.CuspChimney
