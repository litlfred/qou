/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesLegendreLimit.TendstoIN

set_option autoImplicit false

/-!
# Isosceles symbols with a fixed first label tend to Legendre polynomials: `tendsto_iG`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

theorem tendsto_iG (H : IsoSeq l h n A B F f a b) (c : ℝ) :
    Tendsto (fun i => iG (c * h i, isoP (h i) (A i) (B i) (F i))) l (𝓝 (iG (0, (f, a, b)))) :=
  (contDiffAt_iG (n := 0) H.mem_dom).continuousAt.tendsto.comp (H.tendsto_pt c)

end IsoSeq

end

end QOU.TaylorWoodward
