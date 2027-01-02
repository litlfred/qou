/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Glue.IsCompactRealization

/-!
# `MathlibExt.Rado.Glue` — gluing triangulated pieces: `continuousOn_realization`

One step of `QOU.Transcendental.MathlibExt.Rado.Glue`.

Archimedean step: T3 `continuousOn_realization`
-/

namespace MathlibExt.Rado

open Set

variable {V : Type} [Fintype V] [DecidableEq V]

/-- A map continuous on each closed triangle of `K` is continuous on the realization. -/
theorem continuousOn_realization {X : Type*} [TopologicalSpace X] (K : Finset (Finset V))
    {F : (V → ℝ) → X} (hF : ∀ s ∈ K, ContinuousOn F (simplex s)) :
    ContinuousOn F (realization K) := by
  unfold realization
  induction K using Finset.induction_on with
  | empty => simp
  | insert a K ha ih =>
    rw [Finset.set_biUnion_insert]
    exact (hF a (Finset.mem_insert_self a K)).union_of_isClosed
      (ih fun s hs => hF s (Finset.mem_insert_of_mem hs)) (isClosed_simplex a)
      (isClosed_biUnion_finset fun s _ => isClosed_simplex s)

end MathlibExt.Rado
