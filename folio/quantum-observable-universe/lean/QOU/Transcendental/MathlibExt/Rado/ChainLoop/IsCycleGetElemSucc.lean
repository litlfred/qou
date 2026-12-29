/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.IsCycleNodupSrc
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# The boundary loop of a cycle of arcs: `IsCycle.getElem_succ`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `IsCycle.getElem_succ`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

theorem IsCycle.getElem_succ {ds : List (E × Bool)} (h : IsCycle p ds) :
    ∀ i (hi : i < ds.length), tgt p ds[i] =
      if h' : i + 1 < ds.length then src p ds[i + 1] else src p ds[0] := by
  cases ds with
  | nil => intro i hi; simp at hi
  | cons d r =>
    obtain ⟨hr, -⟩ := h
    have hrne := hr.ne_nil hs
    intro i hi
    cases i with
    | zero =>
      obtain ⟨y, r', rfl⟩ := List.exists_cons_of_ne_nil hrne
      simp [hr.src_head]
    | succ j =>
      simp only [List.length_cons] at hi
      split_ifs with h'
      · simp only [List.getElem_cons_succ]
        exact hr.getElem_succ r _ _ j (by simp at h'; omega)
      · have hj : j = r.length - 1 := by simp at h'; omega
        subst hj
        simpa using hr.getElem_last r _ _ (by simp at hi; omega)

end Chain

end MathlibExt.Rado
