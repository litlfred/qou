/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseIncrements.TendstoShift

set_option autoImplicit false

/-!
# Moving two labels at a vertex: `inc_first`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

section increments

variable {ι : Type*} {l : Filter ι} {Φ : EdgeSpace → ℝ} {h : ι → ℝ} {y : ι → EdgeSpace} {p : EdgeSpace}

/-- the increment in the first edge -/
theorem inc_first (H : IsPhase Φ) (hp : p ∈ tetDom) (h0 : ∀ᶠ i in l, 0 < h i) (hl : Tendsto h l (𝓝 0))
    (hy : Tendsto y l (𝓝 p)) (c : ℝ) :
    Tendsto (fun i => (Φ (shift (y i) (c * h i)) - Φ (y i)) / (2 * h i)) l (𝓝 (c * edgeAngle p / 2)) := by
  obtain ⟨C, hC, δ, hδ, tay⟩ := second_order_primitive (isCompact_singleton (x := p)) isOpen_tetDom
    (singleton_subset_iff.2 hp) (fun y hy => contDiffAt_th (n := 3) (tetDom_subset hy)) H.deriv
  rw [nhdsSet_singleton] at tay
  have d := tetDom_subset hp
  have t1 : Tendsto (fun i => edgeAngle (y i)) l (𝓝 (edgeAngle p)) := (contDiffAt_th (n := 0) d).continuousAt.tendsto.comp hy
  have t2 : Tendsto (fun i => dx edgeAngle (y i)) l (𝓝 (dx edgeAngle p)) := (SlowOscillation.continuousAt_dx (contDiffAt_th (n := 3) d)).tendsto.comp hy
  have hs : Tendsto (fun i => |c * h i|) l (𝓝 0) := by simpa using (hl.const_mul c).abs
  have m := ((t1.const_mul c).div_const 2).add ((hl.const_mul (c ^ 2 / 4)).mul t2)
  rw [mul_zero, zero_mul, add_zero] at m
  have r : Tendsto (fun i => (Φ (shift (y i) (c * h i)) - Φ (y i)) / (2 * h i) -
      (c * edgeAngle (y i) / 2 + c ^ 2 / 4 * h i * dx edgeAngle (y i))) l (𝓝 0) := by
    refine squeeze_zero_norm' ?_ (show Tendsto (fun i => C * |c| ^ 3 / 2 * (h i * h i)) l (𝓝 0) by
      simpa using (hl.mul hl).const_mul (C * |c| ^ 3 / 2))
    filter_upwards [h0, hy.eventually tay, hs.eventually (gt_mem_nhds hδ)] with i i0 it is
    have q := it _ is
    rw [Real.norm_eq_abs, show (Φ (shift (y i) (c * h i)) - Φ (y i)) / (2 * h i) -
      (c * edgeAngle (y i) / 2 + c ^ 2 / 4 * h i * dx edgeAngle (y i)) =
      (Φ (shift (y i) (c * h i)) - Φ (y i) - c * h i * edgeAngle (y i) - (c * h i) ^ 2 * dx edgeAngle (y i) / 2) / (2 * h i) by field_simp; ring,
      abs_div, abs_of_pos (show 0 < 2 * h i by positivity), div_le_iff₀ (by positivity)]
    refine q.trans (le_of_eq ?_)
    rw [abs_mul, abs_of_pos i0]; ring
  have := r.add m
  rw [zero_add] at this
  exact this.congr fun i => by ring

end increments

end

end QOU.TaylorWoodward
