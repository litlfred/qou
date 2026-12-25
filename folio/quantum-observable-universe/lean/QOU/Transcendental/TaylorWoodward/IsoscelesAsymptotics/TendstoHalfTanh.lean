/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesAsymptotics.TendstoFirst

set_option autoImplicit false

/-!
# The asymptotics of the symbols of isosceles tetrahedra: `tendsto_halfTanh`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

theorem tendsto_halfTanh (hp : ∀ i, 0 < h i) (hl : Tendsto h l (𝓝 0)) (c : ℝ) :
    Tendsto (fun i => halfTanh (c * h i) / h i) l (𝓝 (c / 2)) := by
  have x : Tendsto (fun i => c / 2 * h i) l (𝓝 0) := by simpa using hl.const_mul (c / 2)
  have q := (tendsto_sinh_div hp hl (c / 2)).div ((Real.continuous_cosh.tendsto _).comp x) (by simp)
  rw [Real.cosh_zero, div_one] at q
  refine q.congr fun i => ?_
  simp only [Pi.div_apply, Function.comp]
  rw [halfTanh, show c * h i / 2 = c / 2 * h i by ring, div_right_comm]

end IsoSeq

end

end QOU.TaylorWoodward
