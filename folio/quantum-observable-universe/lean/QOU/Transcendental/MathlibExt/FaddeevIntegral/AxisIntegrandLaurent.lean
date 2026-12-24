/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExistsExpRemainder

/-!
# Faddeev's integral on the axis

Archimedean step: T3 `axisIntegrand_laurent`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- Laurent expansion at `0` with holomorphic remainder -/
theorem axisIntegrand_laurent {b : ℝ} (hb : 0 < b) (x : ℝ) : ∃ N D : ℂ → ℂ, Differentiable ℂ N ∧ Differentiable ℂ D ∧
    D 0 = 1 ∧ (∀ s, sinh (b * s) * sinh (s / b) = s ^ 2 * D s) ∧
    ∀ s, s ≠ 0 → D s ≠ 0 → s + I ≠ 0 → axisIntegrand b x s = (s ^ 3)⁻¹ + -(2 * I * x) * (s ^ 2)⁻¹
      + axisResidue b x * (s⁻¹ - (s + I)⁻¹) + (N s / D s + axisResidue b x / (s + I)) := by
  obtain ⟨g, hg, hexp⟩ := exists_exp_remainder
  have hb0 : (b:ℂ) ≠ 0 := ofReal_ne_zero.2 hb.ne'
  let k : ℂ → ℂ := fun u => (g u - g (-u)) / 2
  have hk : Differentiable ℂ k := by
    have : Differentiable ℂ fun u : ℂ => g (-u) := hg.comp differentiable_neg
    exact (hg.sub this).div_const 2
  have hsinh : ∀ u, sinh u = u + u ^ 3 / 6 + u ^ 4 * k u := fun u => by
    have h1 := hexp u
    have h2 := hexp (-u)
    simp only [sinh, k]; rw [h1, h2]; ring
  let A : ℂ := b ^ 2 / 6
  let C : ℂ := (b:ℂ)⁻¹ ^ 2 / 6
  let B : ℂ → ℂ := fun s => b ^ 3 * k (b * s)
  let E : ℂ → ℂ := fun s => (b:ℂ)⁻¹ ^ 3 * k (s / b)
  have hB : Differentiable ℂ B := (hk.comp (by fun_prop : Differentiable ℂ fun s : ℂ => (b:ℂ) * s)).const_mul _
  have hE : Differentiable ℂ E := (hk.comp (by fun_prop : Differentiable ℂ fun s : ℂ => s / (b:ℂ))).const_mul _
  let Q : ℂ → ℂ := fun s => B s + E s + A * C * s + (A * E s + B s * C) * s ^ 2 + B s * E s * s ^ 3
  have hQ : Differentiable ℂ Q := by
    simp only [Q]; fun_prop
  let κ : ℂ := A + C
  let D : ℂ → ℂ := fun s => 1 + κ * s ^ 2 + s ^ 3 * Q s
  have hD : Differentiable ℂ D := by simp only [D]; fun_prop
  let m : ℂ := -(2 * I * x)
  let P : ℂ → ℂ := fun s => 1 / 6 + (m * s) * g (m * s)
  have hP : Differentiable ℂ P := by
    have : Differentiable ℂ fun s : ℂ => g (m * s) := hg.comp (by fun_prop)
    simp only [P]; fun_prop
  let N : ℂ → ℂ := fun s => m ^ 3 * P s - m * κ - (m ^ 2 / 2 - κ) * κ * s - Q s * (1 + m * s + (m ^ 2 / 2 - κ) * s ^ 2)
  have hN : Differentiable ℂ N := by simp only [N]; fun_prop
  have hss : ∀ s, sinh (b * s) * sinh (s / b) = s ^ 2 * D s := fun s => by
    rw [hsinh, hsinh]
    have e1 : (b * s : ℂ) + (b * s) ^ 3 / 6 + (b * s) ^ 4 * k (b * s) = b * (s * (1 + A * s ^ 2 + B s * s ^ 3)) := by
      simp only [A, B]; ring
    have e2 : (s / b : ℂ) + (s / b) ^ 3 / 6 + (s / b) ^ 4 * k (s / b)
        = (b:ℂ)⁻¹ * (s * (1 + C * s ^ 2 + E s * s ^ 3)) := by
      simp only [C, E]; rw [div_eq_mul_inv]; ring
    rw [e1, e2, show (b:ℂ) * (s * (1 + A * s ^ 2 + B s * s ^ 3)) * ((b:ℂ)⁻¹ * (s * (1 + C * s ^ 2 + E s * s ^ 3)))
      = (b * (b:ℂ)⁻¹) * ((s * (1 + A * s ^ 2 + B s * s ^ 3)) * (s * (1 + C * s ^ 2 + E s * s ^ 3))) by ring,
      mul_inv_cancel₀ hb0]
    simp only [D, Q, κ]; ring
  refine ⟨N, D, hN, hD, by simp [D], hss, fun s hs hDs hsI => ?_⟩
  have hBc : axisResidue b x = m ^ 2 / 2 - κ := by
    simp only [axisResidue, m, κ, A, C]; linear_combination (-(2 * (x:ℂ) ^ 2)) * I_sq
  have he : exp (-(2 * I * x * s)) = (1 + m * s + (m ^ 2 / 2 - κ) * s ^ 2) * D s + s ^ 3 * N s := by
    have h1 := hexp (m * s)
    have h2 : -(2 * I * x * s) = m * s := by simp only [m]; ring
    rw [h2, h1]; simp only [N, D, P]; ring
  unfold axisIntegrand
  rw [hss, he, hBc]
  have h3 : -(2 * I * (x:ℂ)) = m := rfl
  rw [h3]
  generalize D s = d at hDs ⊢
  generalize N s = n
  generalize m ^ 2 / 2 - κ = β
  field_simp
  ring

end Complex.Faddeev
