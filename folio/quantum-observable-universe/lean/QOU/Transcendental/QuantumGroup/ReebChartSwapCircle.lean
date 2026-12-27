/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.QuantumGroup.PodlesChartRotation
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# The chart-swap circle and the Reeb circle of `SU_q(2)` over `ℂ`

Archimedean step: T3 `reeb_circle_eq_chart_circle`   the unit circle is the image of `t ↦ e^{it}`.

`prop:reeb-u1-chart-swap`: the case `R = ℂ`, `P = ℝ`, `e(θ) = e^{iθ}` of
`QOU.QuantumGroup.PodlesChartRotation.circles_coincide`, where everything algebraic is proved. The
Reeb generator is `ξ = (i/2) diag(1, -1)`, so its flow is left translation by
`exp(tξ) = diag(e^{it/2}, e^{-it/2})`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.QuantumGroup.ReebChartSwapCircle

open QOU.QuantumGroup.PodlesChartRotation

/-- The phase `e^{iθ}` as a unit of `ℂ`. -/
noncomputable def phase : Multiplicative ℝ →* ℂˣ :=
  Circle.toUnits.comp (AddMonoidHom.toMultiplicativeLeft Circle.expHom)

/-- The time change `t ↦ t / 2`. -/
noncomputable def half : ℝ →+ ℝ := AddMonoidHom.mulRight (1 / 2 : ℝ)

/-- **The chart-swap circle and the Reeb circle of `SU_q(2)`.** For every unit `q` of `ℂ`: the phases
`e^{iθ}` are the complex numbers of absolute value `1`; `ρ_θ` fixes `βγ` and `αδ` and multiplies `γδ`
by `e^{iθ}` and `αβ` by `e^{-iθ}`, and is the only algebra endomorphism with these values; the Reeb
flow is `φ_t = ρ_{-t}`; and both one-parameter groups have the torus as image. -/
theorem reeb_circle_eq_chart_circle (q : ℂˣ) :
    (∀ z : ℂˣ, z ∈ phase.range ↔ ‖(z : ℂ)‖ = 1) ∧
    (∀ θ : ℝ, (phase (Multiplicative.ofAdd θ) : ℂ) = Complex.exp (θ * Complex.I)) ∧
    (∀ t : Multiplicative ℝ, chartSwap q phase t (bg q) = bg q ∧
      chartSwap q phase t (ad q) = ad q ∧
      chartSwap q phase t (gd q) = (phase t : ℂ) • gd q ∧
      chartSwap q phase t (ab q) = (((phase t)⁻¹ : ℂˣ) : ℂ) • ab q ∧
      ∀ f : sphere (R := ℂ) q →ₐ[ℂ] sphere (R := ℂ) q, f (bg q) = bg q →
        f (gd q) = (phase t : ℂ) • gd q → f (ab q) = (((phase t)⁻¹ : ℂˣ) : ℂ) • ab q →
        f = (chartSwap q phase t : _ →ₐ[ℂ] _)) ∧
    (∀ t : Multiplicative ℝ, reebFlow q phase half t = chartSwap q phase t⁻¹) ∧
    (chartSwap q phase).range = torus q phase ∧ (reebFlow q phase half).range = torus q phase ∧
    (chartSwap q phase).range = (reebFlow q phase half).range := by
  refine ⟨fun z => ⟨?_, fun hz => ?_⟩, fun θ => rfl, circles_coincide q phase (half := half) fun t => ?_⟩
  · rintro ⟨t, rfl⟩; exact Circle.norm_coe _
  · let w : Circle := ⟨z, mem_sphere_zero_iff_norm.mpr hz⟩
    exact ⟨Multiplicative.ofAdd (Complex.arg w), Units.ext (congrArg Subtype.val (Circle.exp_arg w))⟩
  · change t * (1 / 2) + t * (1 / 2) = t; ring

end QOU.Transcendental.QuantumGroup.ReebChartSwapCircle
