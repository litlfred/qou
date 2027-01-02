/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.FluidDynamics.FrozenVorticityAlgebra
import QOU.Transcendental.FluidDynamics.FrozenVortex.Jacobian
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Prod

/-!
# Conservation of mass along the flow

If the density `ρ` and the velocity `V` satisfy the continuity equation in `ℝ³`, then the density
times the volume spanned by three transported vectors does not change along the flow.

Archimedean step: T3 mass_flow
-/

namespace QOU.FluidDynamics.FrozenVortex

/-- The table of the space derivatives of a field on `ℝ × ℝ³`. -/
noncomputable def table (V : ℝ × (Fin 3 → ℝ) → Fin 3 → ℝ) (z : ℝ × (Fin 3 → ℝ)) :
    Fin 3 → Fin 3 → ℝ := fun j => fderiv ℝ V z (0, Pi.single j 1)

/-- **Conservation of mass.** -/
theorem mass_flow {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I)
    {φ V : ℝ × (Fin 3 → ℝ) → Fin 3 → ℝ} {ρ : ℝ × (Fin 3 → ℝ) → ℝ}
    (hφ : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 φ (t, y)) (hV : ∀ t ∈ I, ∀ y, DifferentiableAt ℝ V (t, y))
    (hρ : ∀ t ∈ I, ∀ y, DifferentiableAt ℝ ρ (t, y))
    (flow : ∀ t ∈ I, ∀ y, fderiv ℝ φ (t, y) (1, 0) = V (t, φ (t, y)))
    (mass : ∀ t ∈ I, ∀ y,
      fderiv ℝ ρ (t, y) (1, V (t, y)) + ρ (t, y) * divergence (table V (t, y)) = 0)
    {s t : ℝ} (hs : s ∈ I) (ht : t ∈ I) (x a b c : Fin 3 → ℝ) :
    ρ (t, φ (t, x)) * triple (fderiv ℝ φ (t, x) (0, a)) (fderiv ℝ φ (t, x) (0, b))
        (fderiv ℝ φ (t, x) (0, c))
      = ρ (s, φ (s, x)) * triple (fderiv ℝ φ (s, x) (0, a)) (fderiv ℝ φ (s, x) (0, b))
        (fderiv ℝ φ (s, x) (0, c)) := by
  have lin : ∀ (z : ℝ × (Fin 3 → ℝ)) (v : Fin 3 → ℝ),
      fderiv ℝ V z (0, v) = along (table V z) v := by
    intro z v
    have e : ((0, v) : ℝ × (Fin 3 → ℝ)) = v 0 • (0, Pi.single 0 1) + v 1 • (0, Pi.single 1 1)
        + v 2 • (0, Pi.single 2 1) := by
      refine Prod.ext (by simp) (funext fun i => ?_)
      fin_cases i <;> simp
    rw [e, map_add, map_add, map_smul, map_smul, map_smul]
    funext i
    simp only [along, table, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  have key : ∀ r ∈ I, HasDerivAt (fun r => ρ (r, φ (r, x))
      * triple (fderiv ℝ φ (r, x) (0, a)) (fderiv ℝ φ (r, x) (0, b)) (fderiv ℝ φ (r, x) (0, c)))
      0 r := by
    intro r hr
    have j : ∀ v i, HasDerivAt (fun s => fderiv ℝ φ (s, x) (0, v) i)
        (along (table V (r, φ (r, x))) (fderiv ℝ φ (r, x) (0, v)) i) r := fun v i => by
      have := hasDerivAt_jacobian hI hφ hV flow hr x v
      rw [lin] at this
      exact hasDerivAt_pi.1 this i
    have line : HasDerivAt (fun s : ℝ => (s, φ (s, x))) (1, V (r, φ (r, x))) r := by
      have h1 : HasDerivAt (fun s : ℝ => (s, x)) ((1, 0) : ℝ × (Fin 3 → ℝ)) r :=
        (hasDerivAt_id r).prodMk (hasDerivAt_const r x)
      have h2 : HasDerivAt (fun s : ℝ => φ (s, x)) (fderiv ℝ φ (r, x) (1, 0)) r :=
        ((hφ r hr x).differentiableAt two_ne_zero).hasFDerivAt.comp_hasDerivAt r h1
      rw [flow r hr x] at h2
      exact (hasDerivAt_id r).prodMk h2
    have dρ : HasDerivAt (fun s => ρ (s, φ (s, x)))
        (fderiv ℝ ρ (r, φ (r, x)) (1, V (r, φ (r, x)))) r :=
      (hρ r hr (φ (r, x))).hasFDerivAt.comp_hasDerivAt r line
    have m : ∀ (i j' k : Fin 3), HasDerivAt (fun s => fderiv ℝ φ (s, x) (0, a) i
        * (fderiv ℝ φ (s, x) (0, b) j' * fderiv ℝ φ (s, x) (0, c) k)) _ r := fun i j' k =>
      (j a i).mul ((j b j').mul (j c k))
    have dt := dρ.mul (((((m 0 1 2).sub (m 0 2 1)).add ((m 1 2 0).sub (m 1 0 2))).add
      ((m 2 0 1).sub (m 2 1 0))))
    refine (dt.congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => ?_)).congr_deriv ?_
    · simp only [triple, dot, cross_apply, Pi.mul_apply, Pi.add_apply, Pi.sub_apply]; ring
    · have h1 := mass r hr (φ (r, x))
      have h2 := triple_deriv (table V (r, φ (r, x))) (fderiv ℝ φ (r, x) (0, a))
        (fderiv ℝ φ (r, x) (0, b)) (fderiv ℝ φ (r, x) (0, c))
      simp only [triple, dot, cross_apply, Pi.add_apply, Pi.sub_apply] at h2 ⊢
      generalize fderiv ℝ φ (r, x) (0, a) = A at h2 ⊢
      generalize fderiv ℝ φ (r, x) (0, b) = B at h2 ⊢
      generalize fderiv ℝ φ (r, x) (0, c) = C at h2 ⊢
      linear_combination ρ (r, φ (r, x)) * h2 + (A 0 * (B 1 * C 2 - B 2 * C 1)
        + A 1 * (B 2 * C 0 - B 0 * C 2) + A 2 * (B 0 * C 1 - B 1 * C 0)) * h1
  exact hI.is_const_of_deriv_eq_zero hc (fun r hr => (key r hr).differentiableAt.differentiableWithinAt)
    (fun r hr => (key r hr).deriv) ht hs

end QOU.FluidDynamics.FrozenVortex
