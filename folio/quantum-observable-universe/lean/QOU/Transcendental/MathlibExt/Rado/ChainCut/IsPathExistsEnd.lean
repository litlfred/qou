/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainCut.IsPathCycleOfAppend
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Cutting a cycle of arcs along paths of arcs: `IsPath.exists_end`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainCut`.

Archimedean step: T3 `IsPath.exists_end`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

omit hs in
theorem IsPath.exists_end : ∀ {ds : List (E × Bool)} {a b : Plane}, IsPath p ds a b →
    (∃ e, a = p e 0 ∨ a = p e 1)
  | [], _, _, h => h.elim
  | d :: r, a, b, h => by
    refine ⟨d.1, ?_⟩
    rw [← h.src_head]
    unfold src; split_ifs <;> simp

end Chain

end MathlibExt.Rado
