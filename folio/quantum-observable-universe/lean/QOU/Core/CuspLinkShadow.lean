/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspWalkHolonomy

/-!
# QOU.Core.CuspLinkShadow — the vertices of the developed cusp link

With the cusp at `∞`, a developed tetrahedron of the cusp has three finite vertices. Its
*shadow* is the triangle they span in the link plane `ℂ`. A vertex `u ∈ ℂ²`, given up to a
scalar, sits at `shadow u = u.1 / u.2`.

* `shadow_smul`: the shadow does not see the scalar.
* `shadow_translate`: `ε · [[1, b'], [0, 1]]`, written `[[ε, b], [0, ε]]` with `ε² = 1`,
  moves every shadow by `ε b`. So a cusp-group element
  (`QOU.Core.CuspWalkHolonomy.conj_closed_entries`) translates the developed link.
* `shadow_step`: a face crossing keeps the shadows of the face's vertices. The partner
  tetrahedron's vertex is the pairing image of the old one up to a scalar, and the new
  holonomy is the old one times the inverse pairing. So two link triangles joined by a
  face crossing share that edge.

-- Ref: [thurston1978] Ch. 4 (the Euclidean structure on the link of a cusp)
-/

namespace QOU.Core.CuspLinkShadow

open QOU.Core.PlacedTetSides QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop

/-- The point of the link plane of a vertex `u` (cusp at `∞`): `u.1 / u.2`. -/
noncomputable def shadow (u : ℂ × ℂ) : ℂ := u.1 * u.2⁻¹

/-- The shadow does not see a nonzero scalar. -/
theorem shadow_smul {κ : ℂ} (hκ : κ ≠ 0) (u : ℂ × ℂ) : shadow (κ • u) = shadow u := by
  simp only [shadow, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, mul_inv]
  rw [mul_mul_mul_comm, mul_inv_cancel₀ hκ, one_mul]

/-- **A parabolic element with eigenvalue `ε` translates the link plane by `ε b`.** -/
theorem shadow_translate {t : SL2C} {ε : ℂ} (hε : ε ^ 2 = 1) (h00 : t 0 0 = ε) (h10 : t 1 0 = 0)
    (h11 : t 1 1 = ε) {u : ℂ × ℂ} (hu : u.2 ≠ 0) :
    shadow (linSL t u) = shadow u + ε * t 0 1 := by
  have hε0 : ε ≠ 0 := by rintro rfl; norm_num at hε
  obtain ⟨u1, u2⟩ := u
  simp only at hu
  simp only [shadow, linSL, QOU.Core.IdealFaceForm.lin, h00, h10, h11, zero_mul, zero_add]
  have hinv : ε⁻¹ = ε := by
    have : ε * ε = 1 := by rw [← sq, hε]
    exact inv_eq_of_mul_eq_one_right this
  rw [mul_inv, hinv]
  have hu2 : u2 * u2⁻¹ = 1 := mul_inv_cancel₀ hu
  linear_combination (u1 * u2⁻¹) * hε + (ε * t 0 1) * hu2

/-- **A face crossing keeps the shadows of the face's vertices.** If the pairing sends the
vertex `w` to `d • w'` (`d ≠ 0`), then the vertex `w'` developed by `g₀ h p⁻¹` has the same
shadow as `w` developed by `g₀ h`. -/
theorem shadow_step (g₀ h p : SL2C) {w w' : ℂ × ℂ} {d : ℂ} (hd : d ≠ 0)
    (hp : linSL p w = d • w') :
    shadow (linSL (g₀ * (h * p⁻¹)) w') = shadow (linSL (g₀ * h) w) := by
  have hw' : w' = d⁻¹ • linSL p w := by rw [hp, smul_smul, inv_mul_cancel₀ hd, one_smul]
  rw [hw', linSL_smul, shadow_smul (inv_ne_zero hd), ← mul_assoc, linSL_mul (g₀ * h) p⁻¹,
    linSL_inv_linSL]

end QOU.Core.CuspLinkShadow
