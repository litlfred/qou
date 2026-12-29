/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Generic.FiniteLevelOfNotRat

/-!
# Generic radii: circles that meet a fixed analytic curve finitely often: `exists_mem_Ioo_notMem_of_countable`

One step of `QOU.Transcendental.MathlibExt.Rado.Generic`.

Archimedean step: T3 `exists_mem_Ioo_notMem_of_countable`
-/

namespace MathlibExt.Rado

open Set Filter Topology

/-- An open interval of reals is not covered by countably many points. -/
theorem exists_mem_Ioo_notMem_of_countable {a b : ℝ} (hab : a < b) {S : Set ℝ}
    (hS : Set.Countable S) : ∃ ρ ∈ Ioo a b, ρ ∉ S := by
  obtain ⟨ρ, hρ, hρS⟩ := (Set.Countable.dense_compl ℝ hS).exists_mem_open isOpen_Ioo (nonempty_Ioo.2 hab)
  exact ⟨ρ, hρS, hρ⟩

end MathlibExt.Rado
