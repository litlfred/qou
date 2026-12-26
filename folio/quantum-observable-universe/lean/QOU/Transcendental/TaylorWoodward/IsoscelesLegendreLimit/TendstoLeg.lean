/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesLegendreLimit.SolveStep

set_option autoImplicit false

/-!
# Isosceles symbols with a fixed first label tend to Legendre polynomials: `tendsto_leg`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

/-- **The limit for a fixed first label.** -/
theorem tendsto_leg (H : IsoSeq l h n A B F f a b) (j : ℕ) :
    Tendsto (fun i => isoU (h i) (n i) j / isoU (h i) (n i) 0) l (𝓝 (legSum (arcAngle ic (0, (f, a, b))) j)) ∧
    Tendsto (fun i => isoU (h i) (n i) (j + 1) / isoU (h i) (n i) 0) l (𝓝 (legSum (arcAngle ic (0, (f, a, b))) (j + 1))) := by
  induction j with
  | zero =>
    refine ⟨?_, H.tendsto_one⟩
    rw [leg_zero]
    exact tendsto_const_nhds.congr' (H.ne_zero.mono fun i hi => (div_self hi).symm)
  | succ j ih =>
    refine ⟨ih.2, ?_⟩
    have S : Tendsto (fun i => Real.sinh (h i) / h i) l (𝓝 1) := by
      simpa using tendsto_sinh_div H.pos H.lim 1
    have X := tendsto_sinh_div H.pos H.lim (2 * ((j + 1 : ℕ) : ℝ) + 1)
    have angleTop := ((X.const_mul 2).mul ((H.tendsto_iN (2 * ((j + 1 : ℕ) : ℝ) + 1)).mul ih.2)).sub
      ((X.sub S).mul ((H.tendsto_iG (2 * ((j + 1 : ℕ) : ℝ) + 1 - 1)).mul ih.1))
    have den := (X.add S).mul (H.tendsto_iG (2 * ((j + 1 : ℕ) : ℝ) + 1 + 1))
    have g0 := iG_pos H.mem_dom
    have fin := angleTop.div den (by positivity)
    rw [H.leg_step j] at fin
    exact fin.congr' (H.solve_step j)

end IsoSeq

end

end QOU.TaylorWoodward
