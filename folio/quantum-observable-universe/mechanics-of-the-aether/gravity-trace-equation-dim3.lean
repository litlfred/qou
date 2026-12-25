import Mathlib.Tactic
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add

/-!
# Trace field equation in contact dimension 3: the algebraic core

Lean sibling of `prop:gravity-trace-equation-dim3`.

On a strictly pseudoconvex CR three-manifold with contact form `θ`, write the
horizontal curvature as `F|_H = f · dθ|_H`.  Under `θ ↦ u² θ` the coefficient
becomes `u⁻² f`, the volume form `θ ∧ dθ` becomes `u⁴ θ ∧ dθ`, and (Jerison–Lee)
the Webster functional becomes `∫ (4 |d_b u|² + R u²) θ ∧ dθ`.  Those facts are
the cited and geometric inputs of the proposition.  This file proves what follows
from them algebraically:

1. `coeff_scaling`, `density_scaling`: with `f̂ = u⁻² f` and volume weight `u⁴`,
   the gauge density `f̂² u⁴` equals `f²` and the weight density `|f̂|³ u⁴`
   equals `|f|³ u⁻²`;
2. `first_variation_integrand`: the pointwise integrand of the total functional
   along `u = 1 + ε v` has derivative `2 κ⁻¹ R v − 2 ρ v` at `ε = 0`;
3. `critical_iff`: that derivative vanishes for every `v` iff `R = κ ρ`;
4. `homothety_critical_iff`: along constant `u = λ`, the total
   `κ⁻¹ λ² A + λ⁻² B` is critical at `λ = 1` iff `A = κ B` (the integrated trace
   equation, with `A = ∫ R`, `B = ∫ |f|³`).

Ref: [jerison-lee1987]
Ref: [lee1986]
-/

namespace QOU.GravitySpacetime.TraceEquationDim3

/-- Horizontal curvature coefficient after `θ ↦ u² θ`. -/
theorem coeff_scaling (f u : ℝ) (hu : u ≠ 0) :
    (u ^ 2)⁻¹ * f * u ^ 2 = f := by
  field_simp

/-- Gauge and weight densities after `θ ↦ u² θ`. -/
theorem density_scaling (f u : ℝ) (hu : 0 < u) :
    ((u ^ 2)⁻¹ * f) ^ 2 * u ^ 4 = f ^ 2 ∧
      |(u ^ 2)⁻¹ * f| ^ 3 * u ^ 4 = |f| ^ 3 * (u ^ 2)⁻¹ := by
  have hu0 : u ≠ 0 := hu.ne'
  have hpos : 0 < (u ^ 2)⁻¹ := by positivity
  refine ⟨by field_simp, ?_⟩
  rw [abs_mul, abs_of_pos hpos]
  field_simp

/-- The pointwise integrand of `κ⁻¹ E_W + S` along `u = 1 + ε v`, with
    `a = |d_b v|²`, Webster curvature `R` and weight density `ρ = |f|³`. -/
noncomputable def integrand (κ R ρ a v ε : ℝ) : ℝ :=
  κ⁻¹ * (4 * ε ^ 2 * a + R * (1 + ε * v) ^ 2) + ρ * ((1 + ε * v) ^ 2)⁻¹

/-- First variation of the integrand at `ε = 0`. -/
theorem first_variation_integrand (κ R ρ a v : ℝ) :
    HasDerivAt (integrand κ R ρ a v) (2 * κ⁻¹ * R * v - 2 * ρ * v) 0 := by
  have hlin : HasDerivAt (fun ε : ℝ => 1 + ε * v) v 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).mul_const v).const_add 1
  have hsq : HasDerivAt (fun ε : ℝ => (1 + ε * v) ^ 2) (2 * v) 0 := by
    have := hlin.pow 2
    simpa [Pi.pow_def] using this
  have hεsq : HasDerivAt (fun ε : ℝ => 4 * ε ^ 2 * a) 0 0 := by
    have := ((hasDerivAt_pow 2 (0 : ℝ)).const_mul 4).mul_const a
    simpa using this
  have hinv : HasDerivAt (fun ε : ℝ => ((1 + ε * v) ^ 2)⁻¹) (-(2 * v)) 0 := by
    have h := hsq.inv (by simp)
    simpa [Pi.inv_def] using h
  have hsum := ((hεsq.add (hsq.const_mul R)).const_mul κ⁻¹).add (hinv.const_mul ρ)
  unfold integrand
  convert hsum using 1
  (try (funext y; first | rfl | (simp only [Function.comp_def, Pi.div_apply, Pi.sub_apply, Pi.add_apply, Pi.mul_apply, Pi.neg_apply, id]; done) | (simp [Function.comp_def]; done) | (simp [Function.comp_def]; ring)))
  ring

/-- The first variation vanishes in every direction `v` iff `R = κ ρ`. -/
theorem critical_iff (κ R ρ : ℝ) (hκ : κ ≠ 0) :
    (∀ v : ℝ, 2 * κ⁻¹ * R * v - 2 * ρ * v = 0) ↔ R = κ * ρ := by
  constructor
  · intro h
    have h1 := h 1
    field_simp at h1
    linarith
  · intro h v
    rw [h]
    field_simp
    ring

/-- Homothety variation: `λ ↦ κ⁻¹ λ² A + λ⁻² B` has derivative `2κ⁻¹A − 2B`
    at `λ = 1`. -/
theorem homothety_deriv (κ A B : ℝ) :
    HasDerivAt (fun l : ℝ => κ⁻¹ * l ^ 2 * A + (l ^ 2)⁻¹ * B)
      (2 * κ⁻¹ * A - 2 * B) 1 := by
  have hsq : HasDerivAt (fun l : ℝ => l ^ 2) 2 1 := by
    simpa using hasDerivAt_pow 2 (1 : ℝ)
  have hinv : HasDerivAt (fun l : ℝ => (l ^ 2)⁻¹) (-2) 1 := by
    simpa [Pi.inv_def] using hsq.inv (by norm_num)
  have h := ((hsq.const_mul κ⁻¹).mul_const A).add (hinv.mul_const B)
  convert h using 1
  (try (funext y; first | rfl | (simp only [Function.comp_def, Pi.div_apply, Pi.sub_apply, Pi.add_apply, Pi.mul_apply, Pi.neg_apply, id]; done) | (simp [Function.comp_def]; done) | (simp [Function.comp_def]; ring)))
  ring

/-- The integrated trace equation: critical under homotheties iff `A = κ B`. -/
theorem homothety_critical_iff (κ A B : ℝ) (hκ : κ ≠ 0) :
    2 * κ⁻¹ * A - 2 * B = 0 ↔ A = κ * B := by
  constructor
  · intro h; field_simp at h; linarith
  · intro h; rw [h]; field_simp; ring

end QOU.GravitySpacetime.TraceEquationDim3
