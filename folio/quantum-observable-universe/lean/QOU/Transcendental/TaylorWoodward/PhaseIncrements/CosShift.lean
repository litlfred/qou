/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseIncrements.BddMulZero

set_option autoImplicit false

/-!
# Moving two labels at a vertex: `cos_shift`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

section combine

variable {ι : Type*} {l : Filter ι}

theorem cos_shift {ψ δ : ι → ℝ} {D : ℝ} (hδ : Tendsto δ l (𝓝 D)) :
    Tendsto (fun i => Real.cos (ψ i + δ i) - Real.cos (ψ i + D)) l (𝓝 0) := by
  have e : Tendsto (fun i => δ i - D) l (𝓝 0) := by simpa using hδ.sub_const D
  have c := (Real.continuous_cos.tendsto 0).comp e
  have s := (Real.continuous_sin.tendsto 0).comp e
  rw [Real.cos_zero] at c
  rw [Real.sin_zero] at s
  have c' : Tendsto (fun i => Real.cos (δ i - D) - 1) l (𝓝 0) := by simpa using c.sub_const 1
  have := (bdd_mul_zero c' (b := fun i => Real.cos (ψ i + D)) fun i => Real.abs_cos_le_one _).sub
    (bdd_mul_zero s (b := fun i => Real.sin (ψ i + D)) fun i => Real.abs_sin_le_one _)
  rw [sub_zero] at this
  refine this.congr fun i => ?_
  rw [show ψ i + δ i = (ψ i + D) + (δ i - D) by ring, Real.cos_add (ψ i + D)]
  simp only [Function.comp]; ring

end combine

end

end QOU.TaylorWoodward
