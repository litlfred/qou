import QOU.Transcendental.MathlibExt.CompactSurface.EmbeddedCurve.ValAeval

/-!
# Coordinates that separate points and tangents give a projective curve

`isCurve_of_embeds`: if the functions `z₀, …, zₙ` on `X` separate points and tangents, satisfy the
homogeneous equations `I`, and take every solution of `I` in `ℙⁿ` as a value, then `X` is the
smooth projective curve with the equations `I`.

Archimedean step: T3 isCurve_of_embeds
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {n : ℕ}
variable {z : Fin (n + 1) → Mero X.X} {j : X.X → Fin (n + 1)}

open MvPolynomial in
/-- **A projective curve from its function field.** -/
theorem isCurve_of_embeds {I : Set (MvPolynomial (Fin (n + 1)) ℂ)} (hz : z ≠ 0)
    (hE : Embeds ℂ z)
    (hhom : ∀ p ∈ I, ∃ d : ℕ, ∀ (c : ℂ) (v : Fin (n + 1) → ℂ), eval (c • v) p = c ^ d * eval v p)
    (heq : ∀ p ∈ I, ∀ i, z i ≠ 0 → MvPolynomial.aeval (fun l => z l / z i) p = 0)
    (hsurj : ∀ v : Fin (n + 1) → ℂ, v ≠ 0 → (∀ p ∈ I, eval v p = 0) →
      ∃ ν ∈ curvePoints ℂ (Mero X.X), HasRatios ℂ ν z v) : IsCurve X I := by
  choose j hj using fun x : X.X => exists_isMin hz x
  refine ⟨lift z j, fun x₀ => ?_, lift_independent hj hE, fun x y => lift_injective hj hE,
    fun v hv => ⟨fun h => ?_, ?_⟩⟩
  · filter_upwards [lift_change hj x₀] with x hx
    exact ⟨lift_mdifferentiableAt hx.1, hx.2⟩
  · obtain ⟨ν, hν, i, hvi, hzi, h1⟩ := hsurj v hv h
    obtain ⟨x, rfl⟩ := mem_curvePoints_iff_ord.1 hν
    have h2 : ∀ l, v l / v i = lift z j x x l * (v (j x) / v i) := fun l => by
      have h3 := (val_lift hj x l).mul (h1 (j x) : Val x _ _)
      rw [div_mul_div_cancel₀ (hj x).1] at h3
      exact Val.unique (h1 l) h3
    have h4 : v (j x) ≠ 0 := fun h0 => by
      have := h2 i
      rw [h0, zero_div, mul_zero, div_self hvi] at this
      exact one_ne_zero this
    refine ⟨x, v (j x), h4, funext fun l => ?_⟩
    have := h2 l
    rw [← mul_div_assoc, div_left_inj' hvi] at this
    rw [this, Pi.smul_apply, smul_eq_mul, mul_comm]
  · rintro ⟨x, c, -, rfl⟩ p hp
    obtain ⟨d, hd⟩ := hhom p hp
    rw [hd]
    have h1 := Val.aeval (val_lift hj x) p
    rw [heq p hp _ (hj x).1] at h1
    have h2 : eval (lift z j x x) p = 0 := h1.unique (by
      have := Val.const x 0
      rwa [map_zero] at this)
    rw [h2, mul_zero]

end CompactSurface
