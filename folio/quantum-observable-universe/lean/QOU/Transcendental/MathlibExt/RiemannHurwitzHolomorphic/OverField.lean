import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.Formula

/-!
# The Riemann–Hurwitz formula over a field

The formula `χ(S) = d χ(Y) - ∑ (e_x - 1)` for homology with coefficients in a field, from
`riemann_hurwitz`, since the length of a field is one.

Archimedean step: T3 riemann_hurwitz_simple
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set Topology Filter Manifold MathlibExt.EulerCharFinite MathlibExt.SingularOpenMayerVietoris
  MathlibExt.MayerVietorisChains MathlibExt.SingularAffine MathlibExt.SingularChainsBridge

universe u

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **The Riemann–Hurwitz formula over a field** (a commutative ring that is simple as a module):
`χ(S) = d χ(Y) - ∑ (e_x - 1)`. -/
theorem riemann_hurwitz_simple (k : Type u) [CommRing k] [IsSimpleModule k k] {S Y : Type u}
    [TopologicalSpace S] [ChartedSpace ℂ S] [TopologicalSpace Y] [ChartedSpace ℂ Y]
    [IsManifold 𝓘(ℂ) 1 S] [IsManifold 𝓘(ℂ) 1 Y] [CompactSpace S] [T2Space S] [T2Space Y]
    [PreconnectedSpace S] [PreconnectedSpace Y] {π : S → Y} (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π)
    (hne : ∃ a b, π a ≠ π b) :
    ∃ d : ℕ, 0 < d ∧ (∀ y, (π ⁻¹' {y}).Finite ∧ ∑ᶠ x ∈ π ⁻¹' {y}, mult π x = d) ∧
      (∀ x, mult π x ≠ 0) ∧ (Function.support fun x => mult π x - 1).Finite ∧
      FinLen (fullCpx k (singular S)) ∧ FinLen (fullCpx k (singular Y)) ∧ ∃ M,
        Bdd (fullCpx k (singular S)) M ∧ Bdd (fullCpx k (singular Y)) M ∧ ∀ M', M ≤ M' →
          χ (fullCpx k (singular S)) M' =
            d * χ (fullCpx k (singular Y)) M' - (∑ᶠ x, (mult π x - 1) : ℕ) := by
  haveI : IsArtinianRing k := inferInstanceAs (IsArtinian k k)
  obtain ⟨d, h1, h2, h3, h4, h5, h6, M, h7, h8, h9⟩ := riemann_hurwitz k hπ hne
  refine ⟨d, h1, h2, h3, h4, h5, h6, M, h7, h8, fun M' hM' => ?_⟩
  have hl : EulerCharExactSequence.len (k := k) k = 1 := by
    simp [EulerCharExactSequence.len]
  have := h9 M' hM'
  rw [hl, mul_one] at this
  linarith

end MathlibExt.RiemannHurwitzHolomorphic

end
