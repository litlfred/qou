/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.ProjectiveZeros.EqEmptyOfFunction
import Mathlib.Topology.Connected.Clopen

set_option autoImplicit false

/-!
# Connected projective curves: `isConnected_of_function`

Archimedean step: T3 `isConnected_of_function`
-/

open MvPolynomial Topology ContDiff

namespace ProjectiveZeros

/-- **A criterion for a smooth projective curve to be connected.** Suppose that a function `f` on the curve is holomorphic outside one
point `x₁`, and that it takes each value finitely often. Then the curve is connected.

*Proof.* An open and closed part without `x₁` is empty, by `eq_empty_of_function`. ∎ -/
theorem isConnected_of_function {m : ℕ} {P : Fin m → MvPolynomial (Fin (m + 2)) ℂ} (hP : ∀ j, ∃ d, (P j).IsHomogeneous d)
    (hs : ∀ v : Fin (m + 2) → ℂ, v ≠ 0 → (∀ j, eval v (P j) = 0) → Module.finrank ℂ (tangent P v) ≤ 2) (x₁ : zeros (Set.range P))
    (f : zeros (Set.range P) → ℂ) (hf : ∀ x, x ≠ x₁ → ∀ l, x.1 l l ≠ 0 → ∃ R : (Fin (m + 2) → ℂ) → ℂ, AnalyticAt ℂ R (aff l x) ∧
      ∀ᶠ y in 𝓝 x, f y = R (aff l y)) (hfin : ∀ c, (f ⁻¹' {c}).Finite) : IsConnected (zeros (Set.range P)) := by
  have key : ∀ s : Set (zeros (Set.range P)), IsClopen s → x₁ ∉ s → s = ∅ := fun s hs1 hx1 =>
    eq_empty_of_function hP hs hs1 f (fun x hx => hf x fun h => hx1 (h ▸ hx)) fun c => (hfin c).subset Set.inter_subset_right
  refine isConnected_iff_connectedSpace.2 { toPreconnectedSpace := preconnectedSpace_iff_clopen.2 fun s hs1 => ?_, toNonempty := ⟨x₁⟩ }
  by_cases h : x₁ ∈ s
  · exact .inr (Set.compl_empty_iff.1 (key sᶜ hs1.compl fun h' => h' h))
  · exact .inl (key s hs1 h)

end ProjectiveZeros
