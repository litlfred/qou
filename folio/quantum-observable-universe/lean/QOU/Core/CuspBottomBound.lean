/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspChimney

/-!
# QOU.Core.CuspBottomBound — the bottom hemisphere over a triangle is low

Let `H` be a form with `A ≥ 0` and horizontal `β`, whose boundary circle passes through the
vertices `a, b, c` of a positively oriented triangle. Over the closed triangle, at height `t`,

  `H(z + t j) ≥ A (t² − (|b − a|² + |c − b|² + |a − c|²))`.

So above the height `√(|b − a|² + |c − b|² + |a − c|²)` the whole chimney over the triangle is
strictly above the bottom hemisphere. The bound depends only on the differences of the
vertices, so it does not change when the triangle is translated: this is what makes the
bottom faces of all the tiles round a cusp uniformly low.

Proof: write `Δ z = Λ_a a + Λ_b b + Λ_c c` with the barycentric weights
`Λ_a = cross (c − b) (z − b)` and so on, all `≥ 0` on the triangle, summing to
`Δ = cross (b − a) (c − a)`. The horizontal part `f` of `H` is `A |w|²` plus an affine function,
so `Δ² f(z) = Δ Σ Λ_x f(x) − A Σ Λ_x Λ_y |x − y|²`. The first sum vanishes because `f` is zero at
the vertices, and each `Λ_x Λ_y ≤ Δ²`. Ring and order arithmetic, no division.

-- Ref: [thurston1978] Ch. 4 (near a cusp an ideal tetrahedron is a chimney over its link
-- triangle, cut off below by a hemisphere); [ratcliffe] §10.4
-/

namespace QOU.Core.CuspBottomBound

open QOU.Core.IdealTetSideForms QOU.Core.PlaneTriangle QOU.Core.GeodesicHermitianForm
open QOU.Core.QuaternionPoincare QOU.Core.EdgeWedge Quaternion

/-- **The real inequality behind the bound.** A function `A |w|² + 2 ⟨β, w⟩ + D` with `A ≥ 0`
that vanishes at the vertices of a positively oriented triangle is at least `−A S` on it, with
`S` the sum of the squared sides. -/
theorem quad_ge_of_mem_tri (A β₀ β₁ D ax ay bx by' cx cy x y : ℝ) (hA : 0 ≤ A)
    (ha : A * (ax ^ 2 + ay ^ 2) + 2 * (β₀ * ax + β₁ * ay) + D = 0)
    (hb : A * (bx ^ 2 + by' ^ 2) + 2 * (β₀ * bx + β₁ * by') + D = 0)
    (hc : A * (cx ^ 2 + cy ^ 2) + 2 * (β₀ * cx + β₁ * cy) + D = 0)
    (hor : 0 < (bx - ax) * (cy - ay) - (by' - ay) * (cx - ax))
    (h1 : 0 ≤ (bx - ax) * (y - ay) - (by' - ay) * (x - ax))
    (h2 : 0 ≤ (cx - bx) * (y - by') - (cy - by') * (x - bx))
    (h3 : 0 ≤ (ax - cx) * (y - cy) - (ay - cy) * (x - cx)) :
    -(A * (((bx - ax) ^ 2 + (by' - ay) ^ 2) + ((cx - bx) ^ 2 + (cy - by') ^ 2) +
      ((ax - cx) ^ 2 + (ay - cy) ^ 2))) ≤ A * (x ^ 2 + y ^ 2) + 2 * (β₀ * x + β₁ * y) + D := by
  obtain ⟨Λa, hΛa⟩ : ∃ L, L = (cx - bx) * (y - by') - (cy - by') * (x - bx) := ⟨_, rfl⟩
  obtain ⟨Λb, hΛb⟩ : ∃ L, L = (ax - cx) * (y - cy) - (ay - cy) * (x - cx) := ⟨_, rfl⟩
  obtain ⟨Λc, hΛc⟩ : ∃ L, L = (bx - ax) * (y - ay) - (by' - ay) * (x - ax) := ⟨_, rfl⟩
  obtain ⟨Δ, hΔ⟩ : ∃ L, L = (bx - ax) * (cy - ay) - (by' - ay) * (cx - ax) := ⟨_, rfl⟩
  rw [← hΛa] at h2
  rw [← hΛb] at h3
  rw [← hΛc] at h1
  rw [← hΔ] at hor
  have hsum : Λa + Λb + Λc = Δ := by rw [hΛa, hΛb, hΛc, hΔ]; ring
  have hx : Δ * x = Λa * ax + Λb * bx + Λc * cx := by rw [hΛa, hΛb, hΛc, hΔ]; ring
  have hy : Δ * y = Λa * ay + Λb * by' + Λc * cy := by rw [hΛa, hΛb, hΛc, hΔ]; ring
  set f : ℝ → ℝ → ℝ := fun u v => A * (u ^ 2 + v ^ 2) + 2 * (β₀ * u + β₁ * v) + D with hf
  -- `Δ² f(z) = Δ Σ Λ f(vertex) − A Σ Λ Λ |side|²`, from the barycentric identities
  have key : Δ ^ 2 * f x y + A * (Λa * Λb * ((ax - bx) ^ 2 + (ay - by') ^ 2) +
      Λb * Λc * ((bx - cx) ^ 2 + (by' - cy) ^ 2) + Λa * Λc * ((ax - cx) ^ 2 + (ay - cy) ^ 2)) =
      Δ * (Λa * f ax ay + Λb * f bx by' + Λc * f cx cy) := by
    simp only [hf]
    linear_combination (A * (Δ * x + (Λa * ax + Λb * bx + Λc * cx)) + 2 * Δ * β₀) * hx +
      (A * (Δ * y + (Λa * ay + Λb * by' + Λc * cy)) + 2 * Δ * β₁) * hy +
      (A * (Λa * (ax ^ 2 + ay ^ 2) + Λb * (bx ^ 2 + by' ^ 2) + Λc * (cx ^ 2 + cy ^ 2)) - D * Δ) * hsum
  have hfa : f ax ay = 0 := ha
  have hfb : f bx by' = 0 := hb
  have hfc : f cx cy = 0 := hc
  rw [hfa, hfb, hfc] at key
  clear_value f
  clear hΛa hΛb hΛc hΔ hx hy hfa hfb hfc ha hb hc
  have hab : Λa * Λb ≤ Δ ^ 2 := by nlinarith
  have hbc : Λb * Λc ≤ Δ ^ 2 := by nlinarith
  have hac : Λa * Λc ≤ Δ ^ 2 := by nlinarith
  have hsq : ∀ u v : ℝ, 0 ≤ u ^ 2 + v ^ 2 := fun u v => by positivity
  have hbound : Λa * Λb * ((ax - bx) ^ 2 + (ay - by') ^ 2) +
      Λb * Λc * ((bx - cx) ^ 2 + (by' - cy) ^ 2) + Λa * Λc * ((ax - cx) ^ 2 + (ay - cy) ^ 2) ≤
      Δ ^ 2 * (((bx - ax) ^ 2 + (by' - ay) ^ 2) + ((cx - bx) ^ 2 + (cy - by') ^ 2) +
        ((ax - cx) ^ 2 + (ay - cy) ^ 2)) := by
    linarith [mul_le_mul_of_nonneg_right hab (hsq (ax - bx) (ay - by')),
      mul_le_mul_of_nonneg_right hbc (hsq (bx - cx) (by' - cy)),
      mul_le_mul_of_nonneg_right hac (hsq (ax - cx) (ay - cy))]
  have hΔ2 : 0 < Δ ^ 2 := by positivity
  have hmain : Δ ^ 2 * (-(A * (((bx - ax) ^ 2 + (by' - ay) ^ 2) + ((cx - bx) ^ 2 + (cy - by') ^ 2) +
      ((ax - cx) ^ 2 + (ay - cy) ^ 2)))) ≤ Δ ^ 2 * f x y := by
    nlinarith [mul_le_mul_of_nonneg_left hbound hA]
  have := le_of_mul_le_mul_left hmain hΔ2
  rw [hf] at this
  exact this

/-- **The bottom hemisphere over a triangle lies below the sum of its squared sides.** -/
theorem eval_emb_ge_of_mem_tri (H : HermForm ℝ) (hβ : Horiz H.β) (hA : 0 ≤ H.A) {a b c : ℂ}
    (ha : qb H (a, 1) = 0) (hb : qb H (b, 1) = 0) (hc : qb H (c, 1) = 0)
    (hor : 0 < cross (b - a) (c - a)) (p : Fin 3 → ℝ) (hz : (⟨p 0, p 1⟩ : ℂ) ∈ tri a b c) :
    H.A * (p 2 ^ 2 - (Complex.normSq (b - a) + Complex.normSq (c - b) +
      Complex.normSq (a - c))) ≤ H.eval (emb p) := by
  have hq : ∀ z : ℂ, qb H (z, 1) = H.A * (z.re ^ 2 + z.im ^ 2) +
      2 * (H.β.re * z.re + H.β.imI * z.im) + H.D := by
    intro z
    simp only [qb, HermForm.evalPair, Quaternion.normSq_def', cq_re, cq_imI, cq_imJ, cq_imK,
      Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
      Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star,
      hβ.1, hβ.2, Complex.one_re, Complex.one_im]
    ring
  rw [hq] at ha hb hc
  obtain ⟨h1, h2, h3⟩ := hz
  simp only [cross, Complex.sub_re, Complex.sub_im] at h1 h2 h3 hor
  have := quad_ge_of_mem_tri H.A H.β.re H.β.imI H.D a.re a.im b.re b.im c.re c.im (p 0) (p 1)
    hA ha hb hc hor h1 h2 h3
  rw [eval_emb_expand, hβ.1]
  simp only [Complex.normSq_apply, Complex.sub_re, Complex.sub_im]
  nlinarith [this]

end QOU.Core.CuspBottomBound
