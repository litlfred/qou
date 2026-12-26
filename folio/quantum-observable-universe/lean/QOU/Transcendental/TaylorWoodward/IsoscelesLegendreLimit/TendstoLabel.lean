/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesLegendreLimit.MemDom

set_option autoImplicit false

/-!
# Isosceles symbols with a fixed first label tend to Legendre polynomials: `tendsto_label`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

theorem tendsto_label {A : ι → ℕ} {a : ℝ} (hp : ∀ i, 0 < h i) (hl : Tendsto h l (𝓝 0))
    (ha : Tendsto (fun i => len (h i) (A i)) l (𝓝 a)) (a0 : 0 < a) (N : ℕ) : ∀ᶠ i in l, N ≤ A i := by
  have t : Tendsto (fun i => ((N : ℝ) + 1) * h i) l (𝓝 0) := by simpa using hl.const_mul ((N : ℝ) + 1)
  filter_upwards [ha.eventually (lt_mem_nhds (show a / 2 < a by linarith)),
    t.eventually (gt_mem_nhds (show 0 < a / 2 by linarith))] with i h1 h2
  by_contra hc
  have : ((A i : ℝ) + 1) * h i ≤ (N + 1) * h i := by
    refine mul_le_mul_of_nonneg_right ?_ (hp i).le
    have : (A i : ℝ) ≤ N := by exact_mod_cast (not_le.1 hc).le
    linarith
  unfold len at h1
  linarith

end IsoSeq

end

end QOU.TaylorWoodward
