/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.FluidDynamics.FrozenVortex.CauchyInvariant
import QOU.Transcendental.FluidDynamics.FrozenVortex.MassTransport

/-!
# The vorticity is frozen into the fluid

Helmholtz's theorem for a barotropic ideal fluid in `ℝ³`. Let `V` solve the Euler equation with
potential `h`, let `ρ` be the density, and let `φ` be the flow, `φ (0, y) = y`. The vorticity
divided by the density is carried along by the flow as a vector field:
`ρ₀(x) ω (t, φ_t x) = ρ (t, φ_t x) Dφ_t (ω₀ (x))`.

Archimedean step: T3 vorticity_flow
-/

namespace QOU.FluidDynamics.FrozenVortex

/-- The vorticity of a velocity field on `ℝ × ℝ³`. -/
noncomputable def vorticity (V : ℝ × (Fin 3 → ℝ) → Fin 3 → ℝ) (z : ℝ × (Fin 3 → ℝ)) : Fin 3 → ℝ :=
  curl (table V z)

/-- The scalar product as a continuous bilinear form. -/
noncomputable def dotL : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) →L[ℝ] ℝ :=
  ∑ i, (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) i).smulRight
    (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) i)

/-- **Helmholtz's theorem.** -/
theorem vorticity_flow {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) (h0 : (0 : ℝ) ∈ I)
    {φ V : ℝ × (Fin 3 → ℝ) → Fin 3 → ℝ} {ρ h : ℝ × (Fin 3 → ℝ) → ℝ}
    (hφ : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 φ (t, y)) (hV : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 V (t, y))
    (hh : ∀ t ∈ I, ∀ y, ContDiffAt ℝ 2 h (t, y)) (hρ : ∀ t ∈ I, ∀ y, DifferentiableAt ℝ ρ (t, y))
    (start : ∀ y, φ (0, y) = y)
    (flow : ∀ t ∈ I, ∀ y, fderiv ℝ φ (t, y) (1, 0) = V (t, φ (t, y)))
    (euler : ∀ t ∈ I, ∀ y i, fderiv ℝ V (t, y) (1, V (t, y)) i
      = -fderiv ℝ h (t, y) (0, Pi.single i 1))
    (mass : ∀ t ∈ I, ∀ y,
      fderiv ℝ ρ (t, y) (1, V (t, y)) + ρ (t, y) * divergence (table V (t, y)) = 0)
    {t : ℝ} (ht : t ∈ I) (x : Fin 3 → ℝ) :
    ρ (0, x) • vorticity V (t, φ (t, x))
      = ρ (t, φ (t, x)) • fderiv ℝ φ (t, x) (0, vorticity V (0, x)) := by
  have dotL_apply : ∀ a b, dotL a b = dot a b := fun a b => by
    simp [dotL, dot, Fin.sum_univ_three]
  have split : ∀ v : Fin 3 → ℝ, ((0, v) : ℝ × (Fin 3 → ℝ))
      = v 0 • (0, Pi.single 0 1) + v 1 • (0, Pi.single 1 1) + v 2 • (0, Pi.single 2 1) := by
    intro v
    refine Prod.ext (by simp) (funext fun i => ?_)
    fin_cases i <;> simp
  have lin : ∀ z v, fderiv ℝ V z (0, v) = along (table V z) v := by
    intro z v
    rw [split v, map_add, map_add, map_smul, map_smul, map_smul]
    funext i
    simp only [along, table, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  have form : ∀ z a b, vform dotL V z a b = dot (vorticity V z) (cross a b) := by
    intro z a b
    rw [vform, dotL_apply, dotL_apply, lin, lin]
    exact form_eq _ a b
  have id0 : ∀ a, fderiv ℝ φ (0, x) (0, a) = a := by
    intro a
    have l : HasFDerivAt (fun y : Fin 3 → ℝ => ((0 : ℝ), y))
        ((0 : (Fin 3 → ℝ) →L[ℝ] ℝ).prod (ContinuousLinearMap.id ℝ (Fin 3 → ℝ))) x :=
      (hasFDerivAt_const (0 : ℝ) x).prodMk (hasFDerivAt_id x)
    have e : HasFDerivAt (fun y : Fin 3 → ℝ => φ (0, y)) _ x :=
      ((hφ 0 h0 x).differentiableAt two_ne_zero).hasFDerivAt.comp x l
    have e' : HasFDerivAt (fun y : Fin 3 → ℝ => φ (0, y)) (ContinuousLinearMap.id ℝ (Fin 3 → ℝ)) x := by
      simp only [start]; exact hasFDerivAt_id x
    simpa using congrArg (fun L => L a) (e.unique e')
  have inv : ∀ a b, dot (vorticity V (t, φ (t, x)))
      (cross (fderiv ℝ φ (t, x) (0, a)) (fderiv ℝ φ (t, x) (0, b)))
        = dot (vorticity V (0, x)) (cross a b) := by
    intro a b
    have := vform_flow (B := dotL) (fun a b => by
      rw [dotL_apply, dotL_apply]; simp only [dot]; ring) hI hc hφ hV hh flow
      (fun t ht y c => by
        rw [dotL_apply, split c, map_add, map_add, map_smul, map_smul, map_smul]
        simp only [dot, euler t ht y, smul_eq_mul]; ring) h0 ht x a b
    rwa [form, form, id0, id0, start] at this
  have vol := mass_flow hI hc hφ (fun t ht y => (hV t ht y).differentiableAt two_ne_zero) hρ flow mass
    h0 ht x (Pi.single 0 1) (Pi.single 1 1) (Pi.single 2 1)
  rw [id0, id0, id0, start] at vol
  have unit : triple (Pi.single 0 1) (Pi.single 1 1) (Pi.single 2 (1 : ℝ)) = 1 := by
    simp [triple, dot, cross]
  rw [unit, mul_one] at vol
  funext i
  have r := triple_smul (vorticity V (t, φ (t, x))) (fderiv ℝ φ (t, x) (0, Pi.single 0 1))
    (fderiv ℝ φ (t, x) (0, Pi.single 1 1)) (fderiv ℝ φ (t, x) (0, Pi.single 2 1)) i
  rw [inv, inv, inv] at r
  have w : dot (vorticity V (0, x)) (cross (Pi.single 1 1) (Pi.single 2 1)) = vorticity V (0, x) 0 ∧
      dot (vorticity V (0, x)) (cross (Pi.single 2 1) (Pi.single 0 1)) = vorticity V (0, x) 1 ∧
      dot (vorticity V (0, x)) (cross (Pi.single 0 1) (Pi.single 1 1)) = vorticity V (0, x) 2 := by
    refine ⟨?_, ?_, ?_⟩ <;> simp [dot, cross]
  rw [w.1, w.2.1, w.2.2] at r
  rw [split (vorticity V (0, x)), map_add, map_add, map_smul, map_smul, map_smul]
  simp only [Pi.smul_apply, Pi.add_apply, smul_eq_mul]
  rw [r, ← vol]; ring

end QOU.FluidDynamics.FrozenVortex
