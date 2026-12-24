/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseIncrements.Scaled

set_option autoImplicit false

/-!
# Moving two labels at a vertex: `combine`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

section combine

variable {ι : Type*} {l : Filter ι}

/-- the limiting form of a relation between three oscillating functions -/
theorem combine {U₀ U₁ U₂ c₀ c₁ c₂ A₀ A₁ A₂ ψ δ₁ δ₂ : ι → ℝ} {C₀ C₁ C₂ a D₁ D₂ σ : ℝ} (hC : C₀ ≠ 0) (ha : a ≠ 0)
    (hA₀ : Tendsto A₀ l (𝓝 a)) (hA₁ : Tendsto A₁ l (𝓝 a)) (hA₂ : Tendsto A₂ l (𝓝 a))
    (hc₀ : Tendsto c₀ l (𝓝 C₀)) (hc₁ : Tendsto c₁ l (𝓝 C₁)) (hc₂ : Tendsto c₂ l (𝓝 C₂))
    (hδ₁ : Tendsto δ₁ l (𝓝 D₁)) (hδ₂ : Tendsto δ₂ l (𝓝 D₂))
    (e₁ : Tendsto (fun i => A₁ i * U₁ i - Real.cos (ψ i + δ₁ i)) l (𝓝 0))
    (e₂ : Tendsto (fun i => A₂ i * U₂ i - Real.cos (ψ i + δ₂ i)) l (𝓝 0))
    (rel : ∀ᶠ i in l, c₀ i * U₀ i = c₁ i * U₁ i + σ * (c₂ i * U₂ i))
    (id : ∀ ψ, C₀ * Real.cos ψ = C₁ * Real.cos (ψ + D₁) + σ * (C₂ * Real.cos (ψ + D₂))) :
    Tendsto (fun i => A₀ i * U₀ i - Real.cos (ψ i)) l (𝓝 0) := by
  have f₁ := scaled ha hA₁ hc₁ e₁ fun i => Real.abs_cos_le_one _
  have f₂ := scaled ha hA₂ hc₂ e₂ fun i => Real.abs_cos_le_one _
  have g₁ := (cos_shift (ψ := ψ) hδ₁).const_mul C₁
  have g₂ := (cos_shift (ψ := ψ) hδ₂).const_mul (σ * C₂)
  have F : Tendsto (fun i => a * (c₀ i * U₀ i) - C₀ * Real.cos (ψ i)) l (𝓝 0) := by
    have := ((f₁.add (f₂.const_mul σ)).add g₁).add g₂
    simp only [mul_zero, add_zero] at this
    refine this.congr' ?_
    filter_upwards [rel] with i hi
    rw [hi, id]; ring
  have r : Tendsto (fun i => A₀ i / (a * c₀ i)) l (𝓝 (1 / C₀)) := by
    have := hA₀.div (hc₀.const_mul a) (mul_ne_zero ha hC)
    rwa [show a / (a * C₀) = 1 / C₀ by field_simp] at this
  have r' : Tendsto (fun i => A₀ i / (a * c₀ i) * C₀ - 1) l (𝓝 0) := by
    have := (r.mul_const C₀).sub_const 1
    rwa [div_mul_cancel₀ _ hC, sub_self] at this
  have := (r.mul F).add (bdd_mul_zero r' (b := fun i => Real.cos (ψ i)) fun i => Real.abs_cos_le_one _)
  rw [mul_zero, add_zero] at this
  refine this.congr' ?_
  filter_upwards [hc₀.eventually_ne hC] with i hi
  field_simp; ring

end combine

end

end QOU.TaylorWoodward
