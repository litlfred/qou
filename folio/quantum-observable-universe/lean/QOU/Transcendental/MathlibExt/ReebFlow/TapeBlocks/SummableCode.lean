import QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.HasSumGeom

/-!
# TapeBlocks, step 2 of 8: `summable_code`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.HasSumGeom`.

Archimedean step: T3 summable_code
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

theorem summable_code (u : ℕ → A) : Summable fun i => 2 * (d (u i) : ℝ) / (2 * m : ℝ) ^ (i + 1) :=
  Summable.of_nonneg_of_le (fun _ => by positivity) (fun i => term_le hd (u i) i)
    (hasSum_geom (one_le hd (u 0))).summable

end digits

end MathlibExt.TapeBlocks

end
