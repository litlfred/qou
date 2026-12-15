/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspLinkShadow

/-!
# QOU.Core.CuspLinkTriangle — the shape of a link triangle is a cross-ratio

Put the cusp vertex `w_m` of an ideal tetrahedron at `∞` by some `g ∈ SL(2, ℂ)`
(`g w_m = (κ, 0)`). The other three vertices `w_a, w_b, w_c` then cast the link triangle
`shadow (g w_a), shadow (g w_b), shadow (g w_c)` in `ℂ`. This file shows that the triangle
depends on `g` only through a similarity, and that its shape is the cross-ratio of the four
vertex vectors, written with the bracket `vdet u v = u₁ v₂ − u₂ v₁`:

* `vdet_linSL`: `SL(2, ℂ)` keeps the bracket; `vdet_smul`: scalars come out of it.
* `shadow_sub_mul`: each side of the link triangle,
  `(shadow (g w_b) − shadow (g w_a)) · [w_m, w_a] [w_m, w_b] = κ² [w_b, w_a]`.
* `shadow_shape`: the two sides at `a` are in the ratio of brackets,
  `(s_b − s_a) [w_c, w_a] [w_m, w_b] = (s_c − s_a) [w_b, w_a] [w_m, w_c]`.

So the angle of the link triangle at `a` is the argument of a cross-ratio of the original
vertices. It is the same for every `g` that sends `w_m` to `∞`, and every lift of the
tetrahedron by a pairing element gives the same triangle up to translation and rotation.

Ring identities over `ℂ`: no topology, no order, no division beyond the shadow itself.

-- Ref: [thurston1978] Ch. 4 (the link of an ideal vertex; shape parameters as cross-ratios)
-/

namespace QOU.Core.CuspLinkTriangle

open QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare QOU.Core.CuspLinkShadow

/-- The bracket of two vectors of `ℂ²`: `u₁ v₂ − u₂ v₁`. -/
def vdet (u v : ℂ × ℂ) : ℂ := u.1 * v.2 - u.2 * v.1

/-- `SL(2, ℂ)` keeps the bracket. -/
theorem vdet_linSL (g : SL2C) (u v : ℂ × ℂ) : vdet (linSL g u) (linSL g v) = vdet u v := by
  obtain ⟨u1, u2⟩ := u
  obtain ⟨v1, v2⟩ := v
  simp only [vdet, linSL, QOU.Core.IdealFaceForm.lin]
  linear_combination (u1 * v2 - u2 * v1) * linSL_det g

/-- Scalars come out of the bracket. -/
theorem vdet_smul (κ κ' : ℂ) (u v : ℂ × ℂ) : vdet (κ • u) (κ' • v) = κ * κ' * vdet u v := by
  simp only [vdet, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

/-- **A side of the link triangle.** If `g` sends the cusp vertex `w_m` to `(κ, 0)` and
`w_a`, `w_b` are not projectively `w_m`, then
`(shadow (g w_b) − shadow (g w_a)) · [w_m, w_a] [w_m, w_b] = κ² [w_b, w_a]`. -/
theorem shadow_sub_mul {g : SL2C} {wm wa wb : ℂ × ℂ} {κ : ℂ} (hm : linSL g wm = (κ, 0))
    (ha : vdet wm wa ≠ 0) (hb : vdet wm wb ≠ 0) :
    (shadow (linSL g wb) - shadow (linSL g wa)) * (vdet wm wa * vdet wm wb) =
      κ ^ 2 * vdet wb wa := by
  rw [← vdet_linSL g wm wa, ← vdet_linSL g wm wb, ← vdet_linSL g wb wa, hm] at *
  generalize linSL g wa = A at *
  generalize linSL g wb = B at *
  obtain ⟨a1, a2⟩ := A
  obtain ⟨b1, b2⟩ := B
  simp only [vdet, zero_mul, sub_zero, ne_eq, mul_eq_zero, not_or] at ha hb ⊢
  simp only [shadow]
  have ha2 : a2 * a2⁻¹ = 1 := mul_inv_cancel₀ ha.2
  have hb2 : b2 * b2⁻¹ = 1 := mul_inv_cancel₀ hb.2
  linear_combination (κ ^ 2 * b1 * a2) * hb2 - (κ ^ 2 * a1 * b2) * ha2

/-- **The shape of the link triangle at `a` is a cross-ratio.** With `g w_m = (κ, 0)` and
`s_x = shadow (g w_x)`:
`(s_b − s_a) [w_c, w_a] [w_m, w_b] = (s_c − s_a) [w_b, w_a] [w_m, w_c]`. -/
theorem shadow_shape {g : SL2C} {wm wa wb wc : ℂ × ℂ} {κ : ℂ} (hm : linSL g wm = (κ, 0))
    (ha : vdet wm wa ≠ 0) (hb : vdet wm wb ≠ 0) (hc : vdet wm wc ≠ 0) :
    (shadow (linSL g wb) - shadow (linSL g wa)) * (vdet wc wa * vdet wm wb) =
      (shadow (linSL g wc) - shadow (linSL g wa)) * (vdet wb wa * vdet wm wc) := by
  have hB := shadow_sub_mul hm ha hb
  have hC := shadow_sub_mul hm ha hc
  have h : (shadow (linSL g wb) - shadow (linSL g wa)) * (vdet wc wa * vdet wm wb) *
      vdet wm wa = (shadow (linSL g wc) - shadow (linSL g wa)) *
      (vdet wb wa * vdet wm wc) * vdet wm wa := by
    linear_combination vdet wc wa * hB - vdet wb wa * hC
  exact mul_right_cancel₀ ha h

end QOU.Core.CuspLinkTriangle
