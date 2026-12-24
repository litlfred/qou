import QOU.Transcendental.HyperbolicVolume.Approximation.InVertCPos

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `geodSimplex_inl_eq`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `geodSimplex_inl_eq`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

section Exhaust
variable {v : Fin 4 → Option ℂ}

/-- The finite vertices of the truncated tetrahedron. -/
noncomputable def truncPt (hv : Function.Injective v) {ε : ℝ} (hε : 0 < ε) (i : Fin 4) : H3 :=
  ptOf (inVert v ε i) (Q_inVert_pos hv hε i) (inVert_c_pos hv hε i)

/-- A geodesic simplex with finite vertices is the cone on any positive multiples of their
lifts. -/
theorem geodSimplex_inl_eq {P : Fin 4 → H3} {Y : Fin 4 → ℝ × ℂ × ℝ} {κ : Fin 4 → ℝ}
    (hκ : ∀ i, 0 < κ i) (hY : ∀ i, liftH (P i) = κ i • Y i) :
    geodSimplex (Sum.inl ∘ P) = {p | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧
      liftH p = ∑ i, μ i • Y i} := by
  ext p; constructor
  · rintro ⟨μ, hμ, h⟩
    refine ⟨fun i => μ i * κ i, fun i => mul_nonneg (hμ i) (hκ i).le, ?_⟩
    rw [h]; refine Finset.sum_congr rfl fun i _ => ?_
    simp only [Function.comp, lift, hY, smul_smul]
  · rintro ⟨μ, hμ, h⟩
    refine ⟨fun i => μ i * (κ i)⁻¹, fun i => mul_nonneg (hμ i) (inv_pos.2 (hκ i)).le, ?_⟩
    rw [h]; refine Finset.sum_congr rfl fun i _ => ?_
    simp only [Function.comp, lift, hY, smul_smul, mul_assoc, inv_mul_cancel₀ (hκ i).ne',
      mul_one]

end Exhaust
end QOU.HyperbolicVolume
