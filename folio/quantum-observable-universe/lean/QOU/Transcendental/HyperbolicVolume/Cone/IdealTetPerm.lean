import QOU.Transcendental.HyperbolicVolume.Inversion
import QOU.Transcendental.HyperbolicVolume.Milnor

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `idealTet_perm`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `idealTet_perm`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The point `p = (z, t)` of `H³` as the vector `(|z|² + t², z, 1)`: the Hermitian matrix
`[[|z|² + t², z], [z̄, 1]]`, on which `PSL₂(ℂ)` acts linearly. -/
noncomputable def liftH (p : H3) : ℝ × ℂ × ℝ := (‖p.z‖ ^ 2 + p.t ^ 2, p.z, 1)

/-- An ideal point (`none` is `∞`) as a null vector: `w ↦ (|w|², w, 1)`, `∞ ↦ (1, 0, 0)`. -/
noncomputable def liftB : Option ℂ → ℝ × ℂ × ℝ
  | none => (1, 0, 0)
  | some w => (‖w‖ ^ 2, w, 1)

/-- **The ideal tetrahedron with vertices `v₀, …, v₃`**: the points of `H³` whose vector is a
nonnegative combination of the vertices' null vectors (the hyperbolic convex hull). -/
def idealTet (v : Fin 4 → Option ℂ) : Set H3 :=
  {p | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ liftH p = ∑ i, μ i • liftB (v i)}

/-- The tetrahedron does not depend on the order of its vertices. -/
theorem idealTet_perm (v : Fin 4 → Option ℂ) (σ : Equiv.Perm (Fin 4)) :
    idealTet (v ∘ σ) = idealTet v := by
  ext p; constructor
  · rintro ⟨μ, hμ, h⟩
    refine ⟨μ ∘ σ.symm, fun i => hμ _, ?_⟩
    rw [h]
    exact Fintype.sum_equiv σ _ _ (fun i => by simp)
  · rintro ⟨μ, hμ, h⟩
    refine ⟨μ ∘ σ, fun i => hμ _, ?_⟩
    rw [h]
    exact (Fintype.sum_equiv σ _ _ (fun i => by simp)).symm

end QOU.HyperbolicVolume
