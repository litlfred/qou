/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.GoodMove

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `Good.move_univ`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

/-- all labels: the asymptotics move along the first edge -/
theorem Good.move_univ (H : IsPhase Φ) {p₀ p₁ : ℝ} {q : ℝ × ℝ × ℝ × ℝ × ℝ} (G : Good Φ univ (p₀, q))
    (seg : ∀ t ∈ uIcc p₀ p₁, ((t, q) : EdgeSpace) ∈ tetDom) : Good Φ univ (p₁, q) := by
  have p0 : 0 < p₀ := (seg _ left_mem_uIcc).1.1
  have h0 := near_h univ (p₁, q)
  have hl := h0.mono_right nhdsWithin_le_nhds
  refine G.move H G seg (fun z => 2 * ⌊p₀ / (2 * z.1)⌋₊ + z.2.1 % 2) ?_ (Eventually.of_forall fun z =>
    ⟨mem_univ _, mem_univ _, ?_⟩)
  · rw [tendsto_iff_dist_tendsto_zero]
    refine squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg) ?_ (by simpa using hl.const_mul 4)
    filter_upwards [h0.eventually self_mem_nhdsWithin] with z hz
    have hz : 0 < z.1 := hz
    have f1 := Nat.floor_le (show 0 ≤ p₀ / (2 * z.1) by positivity)
    have f2 := Nat.lt_floor_add_one (p₀ / (2 * z.1))
    rw [le_div_iff₀ (by positivity)] at f1
    rw [div_lt_iff₀ (by positivity)] at f2
    have m : ((z.2.1 % 2 : ℕ) : ℝ) ≤ 1 := by exact_mod_cast Nat.le_of_lt_succ (Nat.mod_lt _ two_pos)
    have m0 : (0 : ℝ) ≤ ((z.2.1 % 2 : ℕ) : ℝ) := Nat.cast_nonneg _
    have m1 := mul_le_mul_of_nonneg_right m hz.le
    have m2 := mul_nonneg m0 hz.le
    rw [Real.dist_eq, len, abs_le]
    push_cast at *
    constructor <;> nlinarith
  · rw [Nat.even_iff]; dsimp only; omega

end Lab

end

end QOU.TaylorWoodward
