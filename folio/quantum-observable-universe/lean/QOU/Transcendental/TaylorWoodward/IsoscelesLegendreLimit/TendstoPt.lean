/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesLegendreLimit.Triangle

set_option autoImplicit false

/-!
# Isosceles symbols with a fixed first label tend to Legendre polynomials: `tendsto_pt`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

/-- the points converge -/
theorem tendsto_pt (H : IsoSeq l h n A B F f a b) (c : ℝ) :
    Tendsto (fun i => ((c * h i, isoP (h i) (A i) (B i) (F i)) : IsoSpace)) l (𝓝 (0, (f, a, b))) := by
  refine Tendsto.prodMk_nhds ?_ (H.hf.prodMk_nhds (H.ha.prodMk_nhds H.hb))
  simpa using H.lim.const_mul c

end IsoSeq

end

end QOU.TaylorWoodward
