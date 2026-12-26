import QOU.Transcendental.Observations.CoulombDipoleResolvent.NoPositiveMax

/-!
# The Coulomb dipole resolvent: `unique_of_pos`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 unique_of_pos
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- If `u″ = V u` with `V > 0` and `u` vanishes at `0` and at `∞`, then `u = 0`. -/
theorem unique_of_pos {V u u' : ℝ → ℝ} (hV : ∀ x, 0 < x → 0 < V x)
    (h1 : ∀ x, 0 < x → HasDerivAt u (u' x) x) (h2 : ∀ x, 0 < x → HasDerivAt u' (V x * u x) x)
    (h0 : Tendsto u (𝓝[>] 0) (𝓝 0)) (hi : Tendsto u atTop (𝓝 0)) :
    ∀ x, 0 < x → u x = 0 := by
  have key : ∀ (u u' : ℝ → ℝ), (∀ x, 0 < x → HasDerivAt u (u' x) x) →
      (∀ x, 0 < x → HasDerivAt u' (V x * u x) x) → Tendsto u (𝓝[>] 0) (𝓝 0) →
      Tendsto u atTop (𝓝 0) → ∀ x, 0 < x → u x ≤ 0 := fun u u' h1 h2 h0 hi =>
    nonpos_of_no_max h1 (fun x hx hu _ => ⟨_, mul_pos (hV x hx) hu, h2 x hx⟩) h0 hi
  intro x hx
  refine le_antisymm (key u u' h1 h2 h0 hi x hx) ?_
  have := key (fun x => -u x) (fun x => -u' x) (fun y hy => (h1 y hy).neg)
    (fun y hy => by convert (h2 y hy).neg using 1; ring) (by simpa using h0.neg) (by simpa using hi.neg) x hx
  linarith

end QOU.Observations.CoulombDipoleResolvent
