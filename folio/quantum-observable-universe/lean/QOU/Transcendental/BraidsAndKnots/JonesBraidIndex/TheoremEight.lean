import QOU.Transcendental.BraidsAndKnots.JonesBraidIndex

/-!
# Jones 1985, Theorem 8

A braid in the kernel of `r_t` at `t = e^{2πi/k}`, `k > 3`, has the least number of strands among
all braids with its closure. The version for every positive Markov trace over an ordered ring is
`strands_le_of_mem_ker`.

Archimedean step: T3 `jones_theorem_8`
-/

namespace QOU.LinkCarrier

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open scoped ComplexOrder

/-- **Jones 1985, Theorem 8**: if `b` is in the kernel of `r_t` at `t = e^{2πi/k}` for some `k > 3`,
then no braid with the same closure has fewer strands than `b`.

Cited result: s0273-0979-1985-15304-2#theorem:8 (closed-braid form) -/
theorem jones_theorem_8 {k : ℕ} (hk : 3 < k) {ε : ℂ} (hε : loop (rootS k) * ε = 1)
    (T : MarkovTower (loop (rootS k)) ε) {m : ℕ} {b : Braid m} (hb : b ∈ (jonesQuotRep T m).ker)
    {m' : ℕ} {b' : Braid m'} (h : close ⟨m', b'⟩ = close ⟨m, b⟩) : m ≤ m' := by
  obtain ⟨-, hs⟩ := positiveRoot_rootS hk.le
  exact strands_le_of_mem_ker (hs := hs.star_eq) (hs.pos hε T) hε (hs.one_lt hk) hb h

end QOU.LinkCarrier
