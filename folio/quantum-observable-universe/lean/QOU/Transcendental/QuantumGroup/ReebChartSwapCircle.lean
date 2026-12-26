/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.QuantumGroup.PodlesChartRotation
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# The chart-swap circle and the Reeb circle of `SU_q(2)` over `ℂ`

Archimedean step: T3 `reeb_circle_eq_chart_circle`   the circle is the image of `t ↦ e^{it}`, so
every phase has a square root among the phases.

The case `R = ℂ`, `U = U(1)` of `QOU.QuantumGroup.PodlesChartRotation`: `conj:reeb-u1-chart-swap`
for `SU_q(2)`. The Reeb generator is `ξ = (i/2) diag(1, -1)`, so its flow is left translation by
`exp(tξ) = diag(e^{it/2}, e^{-it/2})`.

* `reebFlow_eq_chartSwap`: `φ_t = ρ_{-t}`.
* `chartSwap_range_eq_torus` (H1), `reebFlow_range_eq_torus` (H2), `chartSwap_range_eq_reebFlow_range`.
* `reeb_circle_eq_chart_circle`: the statement of the paper, all of the above.
-/

set_option autoImplicit false

namespace QOU.Transcendental.QuantumGroup.ReebChartSwapCircle

open QOU.QuantumGroup.PodlesChartRotation

variable (q : ℂˣ)

/-- The phase `e^{iθ}` as a unit of `ℂ`. -/
noncomputable def phase : Multiplicative ℝ →* ℂˣ :=
  Circle.toUnits.comp (AddMonoidHom.toMultiplicativeLeft Circle.expHom)

/-- The chart-swap family `ρ_θ : Z ↦ e^{iθ} Z`. -/
noncomputable def chartSwap : Multiplicative ℝ →* (sphere (R := ℂ) q ≃ₐ[ℂ] sphere (R := ℂ) q) :=
  (chartRot q).comp phase

/-- The time change `t ↦ t / 2`. -/
noncomputable def half : Multiplicative ℝ →* Multiplicative ℝ :=
  AddMonoidHom.toMultiplicative (AddMonoidHom.mulRight (1 / 2 : ℝ))

/-- The Reeb flow `φ_t`: left translation by `diag(e^{it/2}, e^{-it/2})`. -/
noncomputable def reebFlow : Multiplicative ℝ →* (sphere (R := ℂ) q ≃ₐ[ℂ] sphere (R := ℂ) q) :=
  (leftTorus q).comp (phase.comp half)

/-- The torus image: left translations by `diag(t, t⁻¹)` with `|t| = 1`. -/
noncomputable def torus : Subgroup (sphere (R := ℂ) q ≃ₐ[ℂ] sphere (R := ℂ) q) :=
  Circle.toUnits.range.map (leftTorus q)

theorem phase_range : phase.range = Circle.toUnits.range := by
  ext z
  constructor
  · rintro ⟨t, rfl⟩; exact ⟨_, rfl⟩
  · rintro ⟨w, rfl⟩
    exact ⟨Multiplicative.ofAdd (Complex.arg w), congrArg Circle.toUnits (Circle.exp_arg w)⟩

theorem half_mul_half (t : Multiplicative ℝ) : half t ^ 2 = t := by
  change Multiplicative.ofAdd (2 • (Multiplicative.toAdd t * (1 / 2 : ℝ))) = t
  rw [show (2 • (Multiplicative.toAdd t * (1 / 2 : ℝ))) = Multiplicative.toAdd t by
    rw [nsmul_eq_mul]; push_cast; ring]
  rfl

theorem half_range : (phase.comp half).range = Circle.toUnits.range := by
  rw [← phase_range]
  ext z
  constructor
  · rintro ⟨t, rfl⟩; exact ⟨half t, rfl⟩
  · rintro ⟨t, rfl⟩
    exact ⟨t ^ 2, by rw [MonoidHom.comp_apply, map_pow, half_mul_half]⟩

/-- Every phase is the square of a phase. -/
theorem circle_sq (u : ℂˣ) (hu : u ∈ Circle.toUnits.range) :
    ∃ t ∈ Circle.toUnits.range, t ^ 2 = u := by
  rw [← phase_range] at hu ⊢
  obtain ⟨t, rfl⟩ := hu
  exact ⟨phase (half t), ⟨_, rfl⟩, by rw [← map_pow, half_mul_half]⟩

/-- **`φ_t = ρ_{-t}`.** -/
theorem reebFlow_eq_chartSwap (t : Multiplicative ℝ) : reebFlow q t = chartSwap q t⁻¹ := by
  change leftTorus q (phase (half t)) = chartRot q (phase t⁻¹)
  rw [leftTorus_eq_chartRot, ← map_inv, ← map_inv, ← map_pow, half_mul_half]

/-- **(H1)** The chart-swap subgroup is the torus. -/
theorem chartSwap_range_eq_torus : (chartSwap q).range = torus q := by
  rw [chartSwap, MonoidHom.range_comp, phase_range, torus]
  exact (map_chartRot_eq_map_leftTorus_iff q _).mpr circle_sq

/-- **(H2)** The Reeb-flow subgroup is the torus. -/
theorem reebFlow_range_eq_torus : (reebFlow q).range = torus q :=
  range_flow_eq_map_leftTorus q (P := ℝ) _ _ half_range

/-- **The chart-swap circle is the Reeb circle.** -/
theorem chartSwap_range_eq_reebFlow_range : (chartSwap q).range = (reebFlow q).range := by
  rw [chartSwap_range_eq_torus, reebFlow_range_eq_torus]

/-- **The chart-swap circle and the Reeb circle of `SU_q(2)`.** For every unit `q` of `ℂ`: `ρ_θ`
fixes `βγ` and `αδ` and multiplies `γδ` by `e^{iθ}` and `αβ` by `e^{-iθ}`, so it multiplies the
chart coordinate by `e^{iθ}`, and it is the only algebra endomorphism with these values; the Reeb flow is `φ_t = ρ_{-t}`; and both one-parameter groups have the torus as image. -/
theorem reeb_circle_eq_chart_circle :
    (∀ θ : ℝ, chartSwap q (Multiplicative.ofAdd θ) (bg q) = bg q ∧
      chartSwap q (Multiplicative.ofAdd θ) (ad q) = ad q ∧
      chartSwap q (Multiplicative.ofAdd θ) (gd q) = Complex.exp (θ * Complex.I) • gd q ∧
      chartSwap q (Multiplicative.ofAdd θ) (ab q) = Complex.exp (-(θ * Complex.I)) • ab q ∧
      ∀ f : sphere (R := ℂ) q →ₐ[ℂ] sphere (R := ℂ) q, f (bg q) = bg q →
        f (gd q) = Complex.exp (θ * Complex.I) • gd q →
        f (ab q) = Complex.exp (-(θ * Complex.I)) • ab q →
        f = (chartSwap q (Multiplicative.ofAdd θ) : _ →ₐ[ℂ] _)) ∧
    (∀ t : Multiplicative ℝ, reebFlow q t = chartSwap q t⁻¹) ∧
    (chartSwap q).range = torus q ∧ (reebFlow q).range = torus q ∧
    (chartSwap q).range = (reebFlow q).range :=
  ⟨fun θ => by
    have hinv : (((phase (Multiplicative.ofAdd θ))⁻¹ : ℂˣ) : ℂ) = Complex.exp (-(θ * Complex.I)) := by
      rw [Complex.exp_neg, Units.val_inv_eq_inv_val]; rfl
    refine ⟨chartRot_bg q _, chartRot_ad q _, chartRot_gd q _, ?_, fun f h1 h2 h3 => ?_⟩
    · rw [← hinv]; exact chartRot_ab q _
    · exact chartRot_unique q _ f (by rw [h3, hinv]) h1 h2, reebFlow_eq_chartSwap q,
    chartSwap_range_eq_torus q, reebFlow_range_eq_torus q, chartSwap_range_eq_reebFlow_range q⟩

end QOU.Transcendental.QuantumGroup.ReebChartSwapCircle
