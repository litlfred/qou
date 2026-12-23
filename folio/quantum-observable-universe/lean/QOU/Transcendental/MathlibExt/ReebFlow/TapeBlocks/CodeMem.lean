import QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.SummableCode

/-!
# TapeBlocks, step 3 of 8: `code_mem`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.HasSumGeom`.

Archimedean step: T3 code_mem
-/

set_option autoImplicit false

open Set

noncomputable section

namespace MathlibExt.TapeBlocks

open MathlibExt.BoxIsotopy MathlibExt.ReversibleTape

section digits

variable {A : Type*} (d : A → ℕ) (m : ℕ)

variable {d m} (hd : ∀ a, d a < m)

include hd

theorem code_mem (u : ℕ → A) : code d m u ∈ Icc (0 : ℝ) 1 := by
  refine ⟨tsum_nonneg fun _ => by positivity, ?_⟩
  have h := hasSum_geom (one_le hd (u 0))
  rw [← h.tsum_eq]
  exact (summable_code hd u).tsum_le_tsum (fun i => term_le hd (u i) i) h.summable

end digits

end MathlibExt.TapeBlocks

end
