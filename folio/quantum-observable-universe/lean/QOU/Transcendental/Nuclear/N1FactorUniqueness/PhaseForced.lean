import QOU.Transcendental.Nuclear.N1FactorUniqueness.ConstFree
import QOU.Transcendental.Nuclear.N1FactorUniqueness

/-!
# `N1FactorUniqueness`, step 3 of 8: `phase_forced`

Split from `QOU.Transcendental.Nuclear.N1FactorUniqueness` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phase_forced
-/

namespace QOU.QBeta.N1FactorUniqueness

open Real

/-- **The phase re-centring is FORCED**, modulo `π`.

Bar-invariance for a nonzero `K` holds **iff** `c = δ/2 - kπ` for some integer
`k`.  The arc's continuity argument (`c(0) = 0`, `c` continuous) selects
`k = 0`, giving `c = δ/2`; that selection is outside this statement. -/
theorem phase_forced {δ c K : ℝ} (hK : K ≠ 0) :
    BarInvariant δ c K ↔ ∃ k : ℤ, c = δ / 2 - k * π := by
  constructor
  · intro h
    -- Instantiate at `a = c`: the left factor becomes `cos 0 = 1`.
    have hc := h c
    unfold candidate barPhase at hc
    rw [sub_self, Real.cos_zero] at hc
    have hcos : Real.cos (δ - c - c) = 1 := by
      have := mul_right_cancel₀ hK hc
      linarith [this]
    obtain ⟨n, hn⟩ := (Real.cos_eq_one_iff _).mp hcos
    exact ⟨n, by linarith [hn]⟩
  · rintro ⟨k, rfl⟩ a
    unfold candidate barPhase
    have hL : δ - a - (δ / 2 - k * π) = -(a - δ / 2) + k * π := by ring
    have hR : a - (δ / 2 - k * π) = (a - δ / 2) + k * π := by ring
    rw [hL, hR, Real.cos_add_int_mul_pi, Real.cos_add_int_mul_pi, Real.cos_neg]

end QOU.QBeta.N1FactorUniqueness
