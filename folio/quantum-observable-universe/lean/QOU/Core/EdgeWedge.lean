/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.PlacedTetSides

/-!
# QOU.Core.EdgeWedge — an ideal tetrahedron near one of its edges

Normalise an edge of an ideal tetrahedron to the vertical geodesic from `0` to `∞`: vertex
`a` at `∞ = [1 : 0]`, vertex `b` at `0 = [0 : 1]`. If the face forms `H_k` have boundary
values positive multiples of the side functions `side W k` (as for every placed tetrahedron,
`QOU.Core.PlacedTetSides.qb_pullSL_tetForms`), then:

* the two faces through the edge (`k ≠ a, b`) have `A = D = 0`: they are vertical planes
  through the edge, `F_{H_k}(z + t j) = 2 Re(β̄ z)`, independent of the height `t`
  (`edgeFace_A`, `edgeFace_D`);
* the two other faces are strictly positive along the edge: `F_{H_a}(t j) = A t²` with
  `A > 0`, and `F_{H_b}(t j) = D > 0` (`farFace_pos_a`, `farFace_pos_b`).

So near an interior point of the edge the tetrahedron is the vertical wedge over the plane
sector cut out by its two edge faces, which is what the edge step of Poincaré's polyhedron
theorem needs. Ring-first, over `ℂ` and `ℍ[ℝ]`.

-- Ref: [ratcliffe] §6.4–6.5 (dihedral angles of a polyhedron at an edge)
-/

namespace QOU.Core.EdgeWedge

open QOU.Core.IdealFaceForm QOU.Core.GeodesicHermitianForm QOU.Core.QuaternionPoincare
open QOU.Core.IdealTetSideForms QOU.Core.PlacedTetSides Quaternion

theorem qb_inf (H : HermForm ℝ) : qb H ((1 : ℂ), (0 : ℂ)) = H.A := by
  simp [qb, HermForm.evalPair]

theorem qb_zero (H : HermForm ℝ) : qb H ((0 : ℂ), (1 : ℂ)) = H.D := by
  simp [qb, HermForm.evalPair]

/-- Rescaling a boundary vector multiplies `Q_H` by `|κ|²`. -/
theorem qb_smul (H : HermForm ℝ) (hβ : Horiz H.β) (κ : ℂ) (x : ℂ × ℂ) :
    qb H (κ • x) = Complex.normSq κ * qb H x := by
  obtain ⟨A, β, D⟩ := H
  obtain ⟨β0, β1, β2, β3⟩ := β
  simp only [Horiz] at hβ
  obtain ⟨rfl, rfl⟩ := hβ
  obtain ⟨⟨u0, u1⟩, ⟨v0, v1⟩⟩ := x
  obtain ⟨k0, k1⟩ := κ
  simp only [qb, HermForm.evalPair, Prod.smul_mk, smul_eq_mul, normSq_def', re_mul, imI_mul,
    imJ_mul, imK_mul, re_star, imI_star, imJ_star, imK_star, cq_re, cq_imI, cq_imJ, cq_imK,
    Complex.mul_re, Complex.mul_im, Complex.normSq_mk]
  ring

/-- A face form vanishes (at infinity) at each vertex of its face. -/
theorem qb_vertex_eq_zero {H : HermForm ℝ} {W : Fin 4 → ℂ × ℂ} {k m : Fin 4} {c : ℝ}
    (hc : 0 < c) (hrel : ∀ x, (c : ℂ) * ((qb H x : ℝ) : ℂ) = side W k x) (hmk : m ≠ k) :
    qb H (W m) = 0 := by
  have h := hrel (W m)
  rw [side_vertex W hmk] at h
  have hc0 : (c : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hc.ne'
  exact_mod_cast (mul_eq_zero.mp h).resolve_left hc0

/-- A face form is positive (at infinity) at the opposite vertex. -/
theorem qb_vertex_pos {H : HermForm ℝ} {W : Fin 4 → ℂ × ℂ} {k : Fin 4} {c o : ℝ}
    (hc : 0 < c) (hrel : ∀ x, (c : ℂ) * ((qb H x : ℝ) : ℂ) = side W k x)
    (ho : orient4 W = (o : ℂ) * Complex.I) (ho0 : o ≠ 0) : 0 < qb H (W k) := by
  have h := hrel (W k)
  rw [side_self, ho] at h
  have h' : ((c * qb H (W k) : ℝ) : ℂ) = ((o ^ 2 : ℝ) : ℂ) := by
    push_cast; rw [h]; ring_nf; rw [Complex.I_sq]; ring
  have h'' : c * qb H (W k) = o ^ 2 := Complex.ofReal_injective h'
  have : 0 < c * qb H (W k) := by rw [h'']; positivity
  exact pos_of_mul_pos_right this hc.le

variable {H : HermForm ℝ} {W : Fin 4 → ℂ × ℂ} {k a b : Fin 4} {c o κa κb : ℂ}

/-- A face through the edge `∞ 0` has `A = 0`. -/
theorem edgeFace_A (hβ : Horiz H.β) {c : ℝ} (hc : 0 < c)
    (hrel : ∀ x, (c : ℂ) * ((qb H x : ℝ) : ℂ) = side W k x) (hka : a ≠ k)
    (hWa : W a = κa • ((1 : ℂ), (0 : ℂ))) (hκa : κa ≠ 0) : H.A = 0 := by
  have h := qb_vertex_eq_zero hc hrel hka
  rw [hWa, qb_smul H hβ, qb_inf] at h
  exact (mul_eq_zero.mp h).resolve_left (Complex.normSq_pos.mpr hκa).ne'

/-- A face through the edge `∞ 0` has `D = 0`. -/
theorem edgeFace_D (hβ : Horiz H.β) {c : ℝ} (hc : 0 < c)
    (hrel : ∀ x, (c : ℂ) * ((qb H x : ℝ) : ℂ) = side W k x) (hkb : b ≠ k)
    (hWb : W b = κb • ((0 : ℂ), (1 : ℂ))) (hκb : κb ≠ 0) : H.D = 0 := by
  have h := qb_vertex_eq_zero hc hrel hkb
  rw [hWb, qb_smul H hβ, qb_zero] at h
  exact (mul_eq_zero.mp h).resolve_left (Complex.normSq_pos.mpr hκb).ne'

/-- The face opposite the vertex at `∞` is positive at `∞`: `A > 0`. -/
theorem farFace_A_pos (hβ : Horiz H.β) {c o : ℝ} (hc : 0 < c)
    (hrel : ∀ x, (c : ℂ) * ((qb H x : ℝ) : ℂ) = side W a x)
    (ho : orient4 W = (o : ℂ) * Complex.I) (ho0 : o ≠ 0)
    (hWa : W a = κa • ((1 : ℂ), (0 : ℂ))) : 0 < H.A := by
  have h := qb_vertex_pos hc hrel ho ho0
  rw [hWa, qb_smul H hβ, qb_inf] at h
  exact pos_of_mul_pos_right h (Complex.normSq_nonneg _)

/-- The face opposite the vertex at `0` is positive at `0`: `D > 0`. -/
theorem farFace_D_pos (hβ : Horiz H.β) {c o : ℝ} (hc : 0 < c)
    (hrel : ∀ x, (c : ℂ) * ((qb H x : ℝ) : ℂ) = side W b x)
    (ho : orient4 W = (o : ℂ) * Complex.I) (ho0 : o ≠ 0)
    (hWb : W b = κb • ((0 : ℂ), (1 : ℂ))) : 0 < H.D := by
  have h := qb_vertex_pos hc hrel ho ho0
  rw [hWb, qb_smul H hβ, qb_zero] at h
  exact pos_of_mul_pos_right h (Complex.normSq_nonneg _)

/-- On `H³`, a form with `A = D = 0` sees only the horizontal part:
`F(z + t j) = 2 (β₀ x + β₁ y)`. -/
theorem eval_emb_of_A_D (H : HermForm ℝ) (hβ : Horiz H.β) (hA : H.A = 0) (hD : H.D = 0)
    (p : Fin 3 → ℝ) : H.eval (emb p) = 2 * (H.β.re * p 0 + H.β.imI * p 1) := by
  obtain ⟨A, β, D⟩ := H
  obtain ⟨β0, β1, β2, β3⟩ := β
  simp only [Horiz] at hβ
  obtain ⟨rfl, rfl⟩ := hβ
  simp only at hA hD
  subst hA hD
  simp only [HermForm.eval, emb, re_mul, re_star, imI_star, imJ_star, imK_star]
  ring

/-- On the edge `{(0, 0, t)}`, the far faces are positive: `F(t j) = A t² + D`. -/
theorem eval_emb_edge (H : HermForm ℝ) (hβ : Horiz H.β) (t : ℝ) :
    H.eval (emb ![0, 0, t]) = H.A * t ^ 2 + H.D := by
  simp [HermForm.eval, emb, normSq_def', hβ.1]

/-- `F_H` on `H³` in coordinates: `F(x + y i + t j) = A(x² + y² + t²) + 2(β₀x + β₁y + β₂t) + D`. -/
theorem eval_emb_expand (H : HermForm ℝ) (p : Fin 3 → ℝ) :
    H.eval (emb p) = H.A * (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2) +
      2 * (H.β.re * p 0 + H.β.imI * p 1 + H.β.imJ * p 2) + H.D := by
  simp only [HermForm.eval, emb, normSq_def', re_mul, re_star, imI_star, imJ_star, imK_star]
  ring

/-- `F_H` at the height `t` above `z` is `Q_H(z, 1) + A t²`. -/
theorem eval_emb_eq_qb_add (H : HermForm ℝ) (hβ : Horiz H.β) (p : Fin 3 → ℝ) :
    H.eval (emb p) = qb H (⟨p 0, p 1⟩, 1) + H.A * p 2 ^ 2 := by
  rw [eval_emb_expand, hβ.1]
  simp only [qb, HermForm.evalPair, normSq_def', cq_re, cq_imI, cq_imJ, cq_imK, re_mul, imI_mul,
    imJ_mul, imK_mul, re_star, imI_star, imJ_star, imK_star, hβ.1, hβ.2, Complex.one_re,
    Complex.one_im]
  ring

/-- A face through the edge `∞ 0` is the vertical half-plane `Im(ū z) > 0`, `u = β₁ − β₀ i`:
`F(z + t j) = 2 Im(ū z)`. -/
theorem eval_emb_edgeFace_eq_im (H : HermForm ℝ) (hβ : Horiz H.β) (hA : H.A = 0) (hD : H.D = 0)
    (p : Fin 3 → ℝ) :
    H.eval (emb p) = 2 * ((starRingEnd ℂ) (⟨H.β.imI, -H.β.re⟩ : ℂ) * (⟨p 0, p 1⟩ : ℂ)).im := by
  rw [eval_emb_of_A_D H hβ hA hD]
  simp only [Complex.mul_im, Complex.conj_re, Complex.conj_im]
  ring

end QOU.Core.EdgeWedge
