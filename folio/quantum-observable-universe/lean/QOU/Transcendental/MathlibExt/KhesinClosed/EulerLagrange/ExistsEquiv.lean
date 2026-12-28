import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.CovectorExt

/-!
# Curves of smallest energy satisfy the geodesic equation: `exists_equiv`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 exists_equiv
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

/-- A positive definite form, as an operator on `ℝ³`, is invertible. -/
lemma exists_equiv {B : R3 →L[ℝ] R3 →L[ℝ] ℝ} (hB : ∀ v, v ≠ 0 → 0 < B v v) :
    ∃ e : R3 ≃L[ℝ] R3, (e : R3 →L[ℝ] R3) = evals ∘L B := by
  have hinj : Function.Injective ((evals ∘L B : R3 →L[ℝ] R3) : R3 →ₗ[ℝ] R3) := by
    refine (injective_iff_map_eq_zero _).2 fun v hv => ?_
    by_contra h0
    have h1 : B v = 0 := covector_ext fun i => by simpa [evals] using congrFun hv i
    have := hB v h0
    rw [h1] at this
    exact lt_irrefl _ this
  exact ⟨(LinearEquiv.ofInjectiveEndo _ hinj).toContinuousLinearEquiv, by ext; rfl⟩

end MathlibExt.KhesinClosed
