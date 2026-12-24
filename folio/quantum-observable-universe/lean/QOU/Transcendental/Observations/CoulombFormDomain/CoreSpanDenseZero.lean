import QOU.Transcendental.Observations.CoulombFormDomain.ToL2Injective

/-!
# CoulombFormDomain: `coreSpan_dense_zero`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 coreSpan_dense_zero
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- The Laguerre functions of one scale `p`, as a subspace. -/
noncomputable def coreSpan (ℓ : ℕ) (β κ : ℝ) {p : ℝ} (hp : 0 < p) : Submodule ℂ (formSpace ℓ β κ) :=
  Submodule.span ℂ (range fun P => core ℓ β κ hp P)

theorem coreSpan_dense_zero {p : ℝ} (hp : 0 < p) :
    Dense (coreSpan ℓ 0 p hp : Set (formSpace ℓ 0 p)) := by
  rw [Submodule.dense_iff_topologicalClosure_eq_top, Submodule.topologicalClosure_eq_top_iff,
    Submodule.eq_bot_iff]
  intro w hw
  refine toL2_injective hp.ne' (eq_zero_of_inner hp ℓ fun Q => ?_)
  obtain ⟨P, rfl⟩ := hamPoly_surjective ℓ (fun n => (by positivity : 2 * p * ((n : ℝ) + ℓ + 1) ≠ 0).isUnit) Q
  rw [← core_inner hp.ne' hp]
  exact hw _ (Submodule.subset_span ⟨P, rfl⟩)

end QOU.Transcendental.Observations.CoulombFormDomain
