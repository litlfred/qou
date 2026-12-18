/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.IdealTetSideForms
import QOU.Core.CuspLinkTiles
import QOU.Core.EdgeWedge
import QOU.Core.CuspPrism

/-!
# QOU.Core.CuspVerticalFace — a face through the cusp is a side of the link triangle

Put the vertex `m` of an ideal tetrahedron with vertex vectors `v` at `∞`, `v m = (μ, 0)`, and
let `k ≠ m`, with `(a, b) = linkEdge m k` the edge of the link of `m` opposite `k`. The face
of the tetrahedron opposite `k` passes through `∞`, `a`, `b`. Its geodesic-plane form `H`
(any form whose boundary values are a positive multiple of the side function `side v k`)
is vertical, `A = 0`, and at every point `p = z + t j` of `ℍ³`

  `c · H(p) = N · cross (s_b − s_a) (s_k − s_a) · cross (s_b − s_a) (z − s_a)`, `N > 0`,

where `s_x` is the shadow of `v x` in the link plane (`vertical_face_eval`). So the half-space
of the face is the vertical prism over the side `a b` of the link triangle, on the side of
`s_k` when the link triangle is positively oriented: the three faces through a cusp are read
off the link triangle, which is how a tetrahedron near its cusp is the chimney over its link
triangle.

The steps: the orientation of four ideal points is minus the face form of `m, a, b` at `k`,
for every `k` (`orient4_linkEdge`, the corners `m, a, b, k` being an even relabelling of
`0, 1, 2, 3`); the face form of `∞, a, b` at a finite point is `2i |μ|²` times a cross product
of shadows (`faceForm_inf`). Ring arithmetic.

-- Ref: [thurston1978] Ch. 4 (the faces through an ideal vertex at `∞` are vertical planes)
-/

namespace QOU.Core.CuspVerticalFace

open QOU.Core.IdealTetSideForms QOU.Core.IdealFaceForm QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkShadow QOU.Core.CuspLinkAction
open QOU.Core.GeodesicHermitianForm QOU.Core.QuaternionPoincare QOU.Core.EdgeWedge Quaternion

/-- The orientation of four ideal points, read from any vertex `m` and corner `k`. -/
theorem orient4_linkEdge (w : Fin 4 → ℂ × ℂ) : ∀ m k : Fin 4, m ≠ k →
    orient4 w = -faceForm (w m) (w (linkEdge m k).1) (w (linkEdge m k).2) (w k) := by
  intro m k hmk
  fin_cases m <;> fin_cases k <;> simp at hmk <;>
    simp [orient4, linkEdge, linkCorners, faceForm, faceT, br, star_sub, star_mul] <;> ring

/-- The face form of `∞, a, b` at `y`, for vertices in the form `(s, 1)`. -/
theorem faceForm_inf_std (μ sa sb sy : ℂ) :
    faceForm ((μ, 0) : ℂ × ℂ) (sa, 1) (sb, 1) (sy, 1) =
      ((2 * Complex.normSq μ * cross (sa - sy) (sa - sb) : ℝ) : ℂ) * Complex.I := by
  rw [faceForm_eq_im]
  congr 2
  simp only [faceT, br, zero_mul, sub_zero, mul_one, one_mul, cross]
  simp only [Complex.mul_im, Complex.mul_re, Complex.star_def, Complex.conj_re, Complex.conj_im,
    Complex.sub_re, Complex.sub_im, Complex.normSq_apply]
  ring

/-- **The face form of `∞, a, b` at a finite point** is `2i |μ|²` times the cross product of
shadows, scaled by the sizes of the three finite vectors. -/
theorem faceForm_inf (μ : ℂ) {a b y : ℂ × ℂ} (ha : a.2 ≠ 0) (hb : b.2 ≠ 0) (hy : y.2 ≠ 0) :
    faceForm ((μ, 0) : ℂ × ℂ) a b y =
      ((Complex.normSq a.2 * Complex.normSq b.2 * Complex.normSq y.2 *
        (2 * Complex.normSq μ * cross (shadow a - shadow y) (shadow a - shadow b)) : ℝ) : ℂ) *
        Complex.I := by
  conv_lhs => rw [eq_smul_shadow ha, eq_smul_shadow hb, eq_smul_shadow hy]
  rw [faceForm_smul_mid, faceForm_smul_right, faceForm_smul_point, faceForm_inf_std]
  simp only [Complex.star_def, Complex.mul_conj]
  push_cast
  ring

/-- The face form of `∞, a, b` vanishes at `∞`. -/
theorem faceForm_inf_inf (μ : ℂ) (a b : ℂ × ℂ) :
    faceForm ((μ, 0) : ℂ × ℂ) a b ((1 : ℂ), (0 : ℂ)) = 0 := by
  simp [faceForm, faceT, br]

/-- **A face through the cusp is a side of the link triangle.** -/
theorem vertical_face_eval (v : Fin 4 → ℂ × ℂ) {m k : Fin 4} (hmk : m ≠ k) {μ : ℂ}
    (hμ : μ ≠ 0) (hm : v m = (μ, 0)) (ha : (v (linkEdge m k).1).2 ≠ 0)
    (hb : (v (linkEdge m k).2).2 ≠ 0) (hk : (v k).2 ≠ 0) (H : HermForm ℝ) (hβ : Horiz H.β)
    {c : ℝ} (hc : 0 < c) (hH : ∀ x, (c : ℂ) * (qb H x : ℂ) = side v k x) :
    H.A = 0 ∧ ∃ N : ℝ, 0 < N ∧ ∀ p : Fin 3 → ℝ, c * H.eval (emb p) =
      N * (cross (shadow (v (linkEdge m k).2) - shadow (v (linkEdge m k).1))
          (shadow (v k) - shadow (v (linkEdge m k).1)) *
        cross (shadow (v (linkEdge m k).2) - shadow (v (linkEdge m k).1))
          (⟨p 0, p 1⟩ - shadow (v (linkEdge m k).1))) := by
  obtain ⟨hma, hmb, hak, hbk, -⟩ := linkEdge_ne m k hmk
  set a := (linkEdge m k).1 with hadef
  set b := (linkEdge m k).2 with hbdef
  -- the side function through the face form of `m, a, b`
  have hupd : ∀ x, orient4 (Function.update v k x) = -faceForm (v m) (v a) (v b) x := by
    intro x
    rw [orient4_linkEdge _ m k hmk, Function.update_of_ne hmk, Function.update_of_ne hak,
      Function.update_of_ne hbk, Function.update_self]
  have hside : ∀ x, side v k x = -(faceForm (v m) (v a) (v b) (v k) *
      faceForm (v m) (v a) (v b) x) := by
    intro x
    rw [side, hupd, orient4_linkEdge v m k hmk]
    ring
  have hqb : ∀ x : ℂ × ℂ, qb H x = H.A * Complex.normSq x.1 +
      2 * (H.β.re * (x.1 * star x.2).re + H.β.imI * (x.1 * star x.2).im) +
        H.D * Complex.normSq x.2 := by
    intro x
    obtain ⟨x1, x2⟩ := x
    simp only [qb, HermForm.evalPair, Quaternion.normSq_def', cq_re, cq_imI, cq_imJ, cq_imK,
      Complex.normSq_apply]
    simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
      Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star, cq_re,
      cq_imI, cq_imJ, cq_imK, hβ.1, hβ.2, Complex.mul_re, Complex.mul_im, Complex.star_def,
      Complex.conj_re, Complex.conj_im]
    ring
  -- the form is vertical
  have hA : H.A = 0 := by
    have h := hH ((1 : ℂ), (0 : ℂ))
    rw [hside, hm, faceForm_inf_inf, mul_zero, neg_zero, hqb] at h
    simp at h
    rcases h with h | h
    · exact absurd h hc.ne'
    · exact h
  refine ⟨hA, ?_⟩
  set sa := shadow (v a)
  set sb := shadow (v b)
  set sk := shadow (v k)
  refine ⟨4 * (Complex.normSq (v a).2 * Complex.normSq (v b).2 * Complex.normSq (v k).2 *
      (2 * Complex.normSq μ)) * (Complex.normSq (v a).2 * Complex.normSq (v b).2 *
      (2 * Complex.normSq μ)) / 4, ?_, ?_⟩
  · have h1 := Complex.normSq_pos.mpr ha
    have h2 := Complex.normSq_pos.mpr hb
    have h3 := Complex.normSq_pos.mpr hk
    have h4 := Complex.normSq_pos.mpr hμ
    positivity
  intro p
  set z : ℂ := ⟨p 0, p 1⟩ with hz
  have hev : H.eval (emb p) = qb H (z, 1) := by
    rw [QOU.Core.CuspPrism.eval_emb_of_A_zero H hβ hA, hqb, hA]
    simp [hz, Complex.normSq_apply]
  have h := hH (z, 1)
  rw [hside, hm, faceForm_inf μ ha hb hk, faceForm_inf μ ha hb (by simp : ((z, (1 : ℂ)) :
    ℂ × ℂ).2 ≠ 0)] at h
  have hsz : shadow ((z, (1 : ℂ)) : ℂ × ℂ) = z := by simp [shadow]
  rw [hsz] at h
  rw [hev]
  have h' := congrArg Complex.re h
  simp only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
    Complex.neg_re, Complex.mul_im, mul_zero, sub_zero, add_zero, mul_one] at h'
  simp only [Complex.normSq_apply, Complex.one_re, Complex.one_im] at h'
  have e1 : cross (sa - sk) (sa - sb) = -cross (sb - sa) (sk - sa) := by
    simp only [cross, Complex.sub_re, Complex.sub_im]; ring
  have e2 : cross (sa - z) (sa - sb) = -cross (sb - sa) (z - sa) := by
    simp only [cross, Complex.sub_re, Complex.sub_im]; ring
  rw [e1, e2] at h'
  rw [h']
  simp only [Complex.normSq_apply]
  ring

end QOU.Core.CuspVerticalFace
