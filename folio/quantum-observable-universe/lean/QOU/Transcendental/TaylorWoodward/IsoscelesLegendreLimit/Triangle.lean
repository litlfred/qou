/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesLegendreLimit.TendstoLabel

set_option autoImplicit false

/-!
# Isosceles symbols with a fixed first label tend to Legendre polynomials: `triangle`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

theorem triangle {A B F : ι → ℕ} {a b f : ℝ} (hp : ∀ i, 0 < h i) (hl : Tendsto h l (𝓝 0))
    (ha : Tendsto (fun i => len (h i) (A i)) l (𝓝 a)) (hb : Tendsto (fun i => len (h i) (B i)) l (𝓝 b))
    (hf : Tendsto (fun i => len (h i) (F i)) l (𝓝 f)) (t : a < b + f) : ∀ᶠ i in l, A i + 2 ≤ B i + F i := by
  have e : Tendsto (fun i => len (h i) (B i) + len (h i) (F i) - len (h i) (A i) - 3 * h i) l (𝓝 (b + f - a - 3 * 0)) :=
    ((hb.add hf).sub ha).sub (hl.const_mul 3)
  filter_upwards [e.eventually (lt_mem_nhds (show 0 < b + f - a - 3 * 0 by linarith))] with i hi
  by_contra hc
  have : (B i : ℝ) + F i ≤ A i + 1 := by exact_mod_cast (by omega : B i + F i ≤ A i + 1)
  unfold len at hi
  nlinarith [hp i, mul_le_mul_of_nonneg_right this (hp i).le]

end IsoSeq

end

end QOU.TaylorWoodward
