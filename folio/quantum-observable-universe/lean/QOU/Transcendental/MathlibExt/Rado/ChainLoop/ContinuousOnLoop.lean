/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.LoopIco

/-!
# The boundary loop of a cycle of arcs: `continuousOn_loop`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `continuousOn_loop`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

theorem continuousOn_loop {ds : List (E × Bool)} (hc : IsCycle p ds) :
    ContinuousOn (loop p ds) I := by
  have hk := hc.length_pos
  have hk' : (0 : ℝ) < ds.length := by exact_mod_cast hk
  have piece : ∀ i (hi : i < ds.length),
      ContinuousOn (loop p ds) (Icc ((i : ℝ) / ds.length) ((i + 1) / ds.length)) := by
    intro i hi
    have heq : EqOn (loop p ds) (fun t => orient p ds[i] (ds.length * t - i))
        (Icc ((i : ℝ) / ds.length) ((i + 1) / ds.length)) := by
      intro t ht
      have h0 : 0 ≤ (ds.length : ℝ) * t - i := by
        have := (div_le_iff₀' hk').1 ht.1; linarith
      have h1 : (ds.length : ℝ) * t - i ≤ 1 := by
        have := (le_div_iff₀' hk').1 ht.2; linarith
      have := loop_sector hs hc hi h0 h1
      rwa [show ((i : ℝ) + (ds.length * t - i)) / ds.length = t by field_simp; ring] at this
    refine ContinuousOn.congr ?_ heq
    refine (continuousOn_orient hs _).comp (by fun_prop) (fun t ht => ?_)
    have a := (div_le_iff₀' hk').1 ht.1
    have b := (le_div_iff₀' hk').1 ht.2
    exact ⟨by linarith, by linarith⟩
  have key : ∀ j ≤ ds.length, ContinuousOn (loop p ds) (Icc 0 ((j : ℝ) / ds.length)) := by
    intro j
    induction j with
    | zero => intro _; simp [continuousOn_singleton]
    | succ j ih =>
      intro hj
      have hu : Icc (0 : ℝ) (((j + 1 : ℕ) : ℝ) / ds.length) =
          Icc 0 ((j : ℝ) / ds.length) ∪ Icc ((j : ℝ) / ds.length) ((j + 1) / ds.length) := by
        push_cast
        exact (Icc_union_Icc_eq_Icc (by positivity) (by gcongr; linarith)).symm
      rw [hu]
      exact (ih (by omega)).union_of_isClosed (piece j (by omega)) isClosed_Icc isClosed_Icc
  have := key ds.length le_rfl
  rwa [div_self hk'.ne'] at this

end Chain

end MathlibExt.Rado
