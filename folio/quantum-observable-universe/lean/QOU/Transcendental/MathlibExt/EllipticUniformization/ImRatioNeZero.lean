/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.EllipticUniformization.JInvOfRange

/-!
# Two generators of a lattice have a ratio that is not real

Archimedean step: T1 `im_ratio_ne_zero`
-/

set_option autoImplicit false

namespace MathlibExt.ModularInvariantOrbits

open MathlibExt.SingularModuli (jInv)

theorem im_ratio_ne_zero {τ α β l : ℂ} (hτ : 0 < τ.im) (hl : l ≠ 0)
    (hr : ∀ z, z ∈ ((AddMonoidHom.mulLeft l).comp (per τ)).range → ∃ m n : ℤ, z = m * α + n * β) :
    β ≠ 0 ∧ (α / β).im ≠ 0 := by
  obtain ⟨m, n, e1⟩ := hr (l * τ) ⟨![1, 0], by
    show l * (((1 : ℤ) : ℂ) * τ + ((0 : ℤ) : ℂ)) = l * τ
    push_cast; ring⟩
  obtain ⟨m', n', e2⟩ := hr l ⟨![0, 1], by
    show l * (((0 : ℤ) : ℂ) * τ + ((1 : ℤ) : ℂ)) = l
    push_cast; ring⟩
  have key : α.im * β.re - α.re * β.im ≠ 0 := fun h => by
    have h1 : (l * τ).im * l.re - (l * τ).re * l.im = Complex.normSq l * τ.im := by
      simp only [Complex.mul_im, Complex.mul_re, Complex.normSq_apply]; ring
    have h2 : (l * τ).im * l.re - (l * τ).re * l.im =
        (m * n' - n * m') * (α.im * β.re - α.re * β.im) := by
      rw [e1, e2]
      simp only [Complex.add_im, Complex.add_re, Complex.mul_im, Complex.mul_re, Complex.intCast_re,
        Complex.intCast_im]
      ring
    rw [h, mul_zero, h1] at h2
    exact (mul_pos (Complex.normSq_pos.2 hl) hτ).ne' h2
  have hβ : β ≠ 0 := fun h => key (by rw [h]; simp)
  refine ⟨hβ, fun h => key ?_⟩
  have h3 := (Complex.normSq_pos.2 hβ).ne'
  rw [Complex.div_im] at h
  field_simp at h
  linear_combination h

end MathlibExt.ModularInvariantOrbits
