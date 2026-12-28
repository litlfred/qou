/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSphere.EulerGenus

set_option autoImplicit false

/-!
# The formula of Riemann and Hurwitz with the genus

`genus_formula`: a non-constant holomorphic map `π : X → Y` of compact Riemann surfaces has a degree `d`, the sum of the
multiplicities over every fibre, and `2 g(X) - 2 = d (2 g(Y) - 2) + ∑ (e_x - 1)`.

*Proof.* The Euler characteristics satisfy `χ(X) + ∑ (e_x - 1) = d χ(Y)` (`riemann_hurwitz`), and `χ = 2 - 2 g` (`euler_genus`). ∎

Archimedean step: T3 `genus_formula`
-/

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set Topology Manifold ContDiff MathlibExt.EulerCharFinite MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

/-- **The formula of Riemann and Hurwitz** for a non-constant holomorphic map of compact Riemann surfaces. -/
theorem genus_formula {X Y : CompactRiemannSurface} {π : X.X → Y.X} (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π) (hne : ∃ a b, π a ≠ π b) :
    ∃ d : ℕ, 0 < d ∧ (∀ y, (π ⁻¹' {y}).Finite ∧ ∑ᶠ x ∈ π ⁻¹' {y}, mult π x = d) ∧ (∀ x, mult π x ≠ 0) ∧
      (Function.support fun x => mult π x - 1).Finite ∧
      (2 * genus X - 2 : ℤ) = d * (2 * genus Y - 2) + (∑ᶠ x, (mult π x - 1) : ℕ) := by
  haveI : IsManifold 𝓘(ℂ) 1 X.X := X.manifold.of_le (by exact_mod_cast le_top)
  haveI : IsManifold 𝓘(ℂ) 1 Y.X := Y.manifold.of_le (by exact_mod_cast le_top)
  obtain ⟨d, h1, h2, h3, h4, -, -, M, -, -, h5⟩ := riemann_hurwitz ℚ hπ hne
  obtain ⟨-, MX, -, hX⟩ := MathlibExt.RiemannSphere.euler_genus ℚ X
  obtain ⟨-, MY, -, hY⟩ := MathlibExt.RiemannSphere.euler_genus ℚ Y
  refine ⟨d, h1, h2, h3, h4, ?_⟩
  have h6 := h5 (max M (max MX MY)) (le_max_left _ _)
  have hl : MathlibExt.EulerCharExactSequence.len (k := ℚ) ℚ = 1 := by simp [MathlibExt.EulerCharExactSequence.len]
  rw [hX _ ((le_max_left _ _).trans (le_max_right _ _)), hY _ ((le_max_right _ _).trans (le_max_right _ _)), hl] at h6
  linear_combination -h6

end MathlibExt.RiemannHurwitzHolomorphic
