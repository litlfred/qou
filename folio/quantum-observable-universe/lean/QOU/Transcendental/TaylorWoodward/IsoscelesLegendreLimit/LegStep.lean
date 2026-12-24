/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesLegendreLimit.TendstoOne

set_option autoImplicit false

/-!
# Isosceles symbols with a fixed first label tend to Legendre polynomials: `leg_step`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

theorem leg_step (H : IsoSeq l h n A B F f a b) (j : ℕ) :
    (2 * (2 * ((j + 1 : ℕ) : ℝ) + 1) * (iN 0 (0, (f, a, b)) * legSum (arcAngle ic (0, (f, a, b))) (j + 1)) -
      (2 * ((j + 1 : ℕ) : ℝ) + 1 - 1) * (iG (0, (f, a, b)) * legSum (arcAngle ic (0, (f, a, b))) j)) /
      ((2 * ((j + 1 : ℕ) : ℝ) + 1 + 1) * iG (0, (f, a, b))) = legSum (arcAngle ic (0, (f, a, b))) (j + 2) := by
  have g0 := iG_pos H.mem_dom
  have r := leg_rec (arcAngle ic (0, (f, a, b))) j
  rw [H.cos_eq] at r
  rw [div_eq_iff (by positivity)]
  push_cast
  have : iN 0 (0, (f, a, b)) = iN 0 (0, (f, a, b)) / iG (0, (f, a, b)) * iG (0, (f, a, b)) := by field_simp
  rw [this]
  linear_combination (-2 * iG (0, (f, a, b))) * r

end IsoSeq

end

end QOU.TaylorWoodward
