import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathReFixed
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathReMem

/-!
# Real parts along a half-turn

Archimedean step: T3 `genPath_re_bounds`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

variable {k : ℕ}

/-- Along a half-turn the real parts stay between `0` and `k`. -/
theorem genPath_re_bounds (i : Fin k) (t : ℝ) (s : Fin (k + 1)) :
    0 ≤ (genPath i t s).re ∧ (genPath i t s).re ≤ k := by
  by_cases h : s = i.castSucc ∨ s = i.succ
  · have h1 := genPath_re_mem i t s h
    have h2 : ((i : ℕ) : ℝ) + 1 ≤ k := by exact_mod_cast i.2
    exact ⟨(Nat.cast_nonneg _).trans h1.1, h1.2.trans h2⟩
  · push_neg at h
    rw [genPath_re_fixed i t s h.1 h.2]
    exact ⟨Nat.cast_nonneg _, by exact_mod_cast Nat.lt_succ_iff.1 s.2⟩

end KZHolonomy.Cabling
