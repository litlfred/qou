import QOU.Transcendental.HyperbolicVolume.Unknot.NotHyperbolicOfCircleProd
import QOU.Transcendental.SimplexGluing.Segments

/-!
# The deck isometry of a glued face

Two simplices are drawn in `ℍ³`, and a covering `ℍ³ → X` identifies the points of a face of one with
those of a face of the other. Then one isometry over `X` carries the one face to the other: it does so at
one point, and two lifts of a segment that agree at one end are equal.

Archimedean step: T3 exists_deck_face
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.FluidDynamics QOU.Core.SimplexGluing

/-- **Identified faces differ by one isometry over the quotient.** -/
theorem exists_deck_face {X : Type*} [TopologicalSpace X] {q : H3 → X} (hq : IsHyperbolicCover q)
    {I : Type*} [Fintype I] [DecidableEq I] {c : ℕ} {φ φ' : Point I ℝ c → H3} (hφ : Continuous φ)
    (hφ' : Continuous φ') {k : I} {σ : Equiv.Perm I}
    (h : ∀ x : Point I ℝ c, x.coord k = 0 → q (φ' (x.map σ)) = q (φ x)) :
    ∃ f : H3 → H3, Isometry f ∧ (∀ z, q (f z) = q z) ∧
      ∀ x : Point I ℝ c, x.coord k = 0 → f (φ' (x.map σ)) = φ x := by
  by_cases h0 : ∃ x₀ : Point I ℝ c, x₀.coord k = 0
  · obtain ⟨x₀, h0⟩ := h0
    obtain ⟨f, hf, hfq, hf0⟩ := hq.deck _ _ (h x₀ h0)
    refine ⟨f, hf, hfq, fun x hx => ?_⟩
    obtain ⟨γ, hγ⟩ := Point.exists_segment.1 x₀ x
    have hγk : ∀ t, (γ t).coord k = 0 := fun t => by
      rw [hγ]; exact Point.exists_segment.2.2.1 x₀ x k t h0 hx
    have hσ : Continuous fun y : Point I ℝ c => y.map σ :=
      continuous_induced_rng.2 (continuous_pi fun i =>
        (continuous_apply (σ.symm i)).comp continuous_induced_dom)
    have e := hq.cov.eq_of_comp_eq (g₁ := fun t => f (φ' ((γ t).map σ))) (g₂ := fun t => φ (γ t))
      (hf.continuous.comp (hφ'.comp (hσ.comp γ.continuous))) (hφ.comp γ.continuous)
      (funext fun t => (hfq _).trans (h _ (hγk t))) 0
      (by simpa only [γ.source] using hf0)
    simpa only [γ.target] using congrFun e 1
  · exact ⟨id, isometry_id, fun _ => rfl, fun x hx => (h0 ⟨x, hx⟩).elim⟩

end QOU.HyperbolicVolume.Angled
