/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Punctured.PuncturedEq

/-!
# A face of a triangulation with its corners removed: `bary_mem_punctured`

One step of `QOU.Transcendental.MathlibExt.Rado.Punctured`.

Archimedean step: T3 `bary_mem_punctured`
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

theorem bary_mem_punctured (s : Finset V) (hs : 2 ≤ s.card) : bary s ∈ punctured s := by
  have hne : s.Nonempty := Finset.card_pos.1 (by omega)
  refine ⟨bary_mem s hne, ?_⟩
  rintro ⟨v, hv, hb⟩
  obtain ⟨w, hw, hwv⟩ := Finset.exists_mem_ne (by omega : 1 < s.card) v
  have := congrFun hb w
  simp [vertexVec, hwv] at this
  exact (bary_pos s hw).ne' this.symm

end MathlibExt.Rado
