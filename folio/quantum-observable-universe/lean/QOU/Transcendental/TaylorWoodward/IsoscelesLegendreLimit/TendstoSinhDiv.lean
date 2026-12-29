/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesLegendreLimit.TendstoPt

set_option autoImplicit false

/-!
# Isosceles symbols with a fixed first label tend to Legendre polynomials: `tendsto_sinh_div`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

/-- `sinh (c h) / sinh h → c` -/
theorem tendsto_sinh_div (hp : ∀ i, 0 < h i) (hl : Tendsto h l (𝓝 0)) (c : ℝ) :
    Tendsto (fun i => Real.sinh (c * h i) / h i) l (𝓝 c) := by
  have d : HasDerivAt (fun t => Real.sinh (c * t)) c 0 := by
    have := (Real.hasDerivAt_sinh (c * 0)).comp 0 ((hasDerivAt_id (0 : ℝ)).const_mul c)
    simpa [Function.comp_def] using this
  have t := d.tendsto_slope_zero
  have hl' : Tendsto h l (𝓝[≠] 0) :=
    tendsto_nhdsWithin_iff.2 ⟨hl, .of_forall fun i => (hp i).ne'⟩
  refine (t.comp hl').congr fun i => ?_
  simp [div_eq_inv_mul]

end IsoSeq

end

end QOU.TaylorWoodward
