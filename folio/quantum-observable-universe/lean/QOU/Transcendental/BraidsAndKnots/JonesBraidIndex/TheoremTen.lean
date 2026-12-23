import QOU.Transcendental.BraidsAndKnots.JonesBraidIndex

/-!
# Jones 1985, Theorem 10

At `t = e^{2πi/k}` the trace invariant of a closed braid has the extreme value `(−2 cos(π/k))^m`
exactly when the braid is in the kernel of `r_t`. The version for every positive Markov trace over
an ordered ring is `traceInvariant_eq_iff`.

Archimedean step: T3 `jones_theorem_10`
-/

namespace QOU.LinkCarrier

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open scoped ComplexOrder

/-- **Jones 1985, Theorem 10**: at `t = e^{2πi/k}`, `k ≥ 3`, the trace invariant of the closure of a
braid `b` on `m + 1` strands is `(−2 cos(π/k))^m` exactly when `b` is in the kernel of `r_t`.

Cited result: s0273-0979-1985-15304-2#theorem:10 -/
theorem jones_theorem_10 {k : ℕ} (hk : 3 ≤ k) {ε : ℂ} (hε : loop (rootS k) * ε = 1)
    (T : MarkovTower (loop (rootS k)) ε) {m : ℕ} (b : Braid m) :
    traceInvariant T hε (close ⟨m, b⟩) = ((-(2 * Real.cos (Real.pi / k)) : ℝ) : ℂ) ^ m
      ↔ b ∈ (jonesQuotRep T m).ker := by
  obtain ⟨hl, h⟩ := positiveRoot_rootS hk
  rw [← traceInvariant_eq_iff (hs := h.star_eq) (h.pos hε T m) hε b, hl, Complex.ofReal_neg]

end QOU.LinkCarrier
