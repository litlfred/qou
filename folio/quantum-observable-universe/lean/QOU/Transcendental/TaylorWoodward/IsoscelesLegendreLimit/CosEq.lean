/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesLegendreLimit.TendstoIG

set_option autoImplicit false

/-!
# Isosceles symbols with a fixed first label tend to Legendre polynomials: `cos_eq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

theorem cos_eq (H : IsoSeq l h n A B F f a b) :
    Real.cos (arcAngle ic (0, (f, a, b))) = iN 0 (0, (f, a, b)) / iG (0, (f, a, b)) := cos_ang (ic_sq_lt H.mem_dom)

end IsoSeq

end

end QOU.TaylorWoodward
