/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.ExistsOrient
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# The boundary loop of a cycle of arcs: `IsPath.getElem_succ`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `IsPath.getElem_succ`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

/-! ### Index facts -/

omit hs in
theorem IsPath.getElem_succ : ∀ (ds : List (E × Bool)) (a b : Plane), IsPath p ds a b →
    ∀ i (h : i + 1 < ds.length), tgt p ds[i] = src p ds[i + 1]
  | [], _, _, h => h.elim
  | [_], _, _, _ => fun i h => by simp at h
  | d :: d' :: r, _, b, ⟨_, hr, _, _⟩ => by
    intro i h
    cases i with
    | zero => simpa using hr.src_head.symm
    | succ i => exact IsPath.getElem_succ (d' :: r) _ b hr i (by simp at h ⊢; omega)

end Chain

end MathlibExt.Rado
