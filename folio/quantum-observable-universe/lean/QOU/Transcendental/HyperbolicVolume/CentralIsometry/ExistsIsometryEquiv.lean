import QOU.Transcendental.HyperbolicVolume.Unknot.NotHyperbolicOfCircleProd

/-!
# Groups with a common commuting isometry: `IsHyperbolicCover.exists_isometryEquiv`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `IsHyperbolicCover.exists_isometryEquiv`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- Two points of `H³` over the same point of `X` are related by an invertible isometry over `X`. -/
theorem IsHyperbolicCover.exists_isometryEquiv {X : Type*} [TopologicalSpace X] {q : H3 → X} (hq : IsHyperbolicCover q)
    {y y' : H3} (h : q y = q y') : ∃ f : H3 ≃ᵢ H3, (∀ z, q (f z) = q z) ∧ f y = y' := by
  obtain ⟨f, hf, hfq, hfy⟩ := hq.deck y y' h
  obtain ⟨g, hg, hgq, hgy⟩ := hq.deck y' y h.symm
  have h1 : ∀ z, g (f z) = z := congrFun (hq.cov.eq_of_comp_eq (hg.continuous.comp hf.continuous) continuous_id
    (funext fun z => by change q (g (f z)) = q z; rw [hgq, hfq]) y (by change g (f y) = y; rw [hfy, hgy]))
  have h2 : ∀ z, f (g z) = z := congrFun (hq.cov.eq_of_comp_eq (hf.continuous.comp hg.continuous) continuous_id
    (funext fun z => by change q (f (g z)) = q z; rw [hfq, hgq]) y' (by change f (g y') = y'; rw [hgy, hfy]))
  exact ⟨⟨⟨f, g, h1, h2⟩, hf⟩, hfq, hfy⟩

end QOU.HyperbolicVolume
