/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics
import QOU.Transcendental.TaylorWoodward.VertexCoefficients

set_option autoImplicit false

/-!
# Moving two labels at a vertex

The asymptotics for the labels `(n₁₂ + 1, n₁₃ ± 1)` give those for `(n₁₂, n₁₃)`.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

section combine

variable {ι : Type*} {l : Filter ι}

theorem bdd_mul_zero {u b : ι → ℝ} (hu : Tendsto u l (𝓝 0)) (hb : ∀ i, |b i| ≤ 1) :
    Tendsto (fun i => u i * b i) l (𝓝 0) := by
  refine squeeze_zero_norm (fun i => ?_) (by simpa using hu.abs)
  rw [Real.norm_eq_abs, abs_mul]
  exact mul_le_of_le_one_right (abs_nonneg _) (hb i)

end combine

end

end QOU.TaylorWoodward
