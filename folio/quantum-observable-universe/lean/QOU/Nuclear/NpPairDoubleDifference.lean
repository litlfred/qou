import Mathlib.Tactic

/-!
# The pn double difference isolates the odd-odd N = Z pair (bean `qou-8d6i`)

Audit `docs/audits/2026-12-19-np-pair-double-difference.md`; probe
`computations/probes/np_pair_double_difference/`. For odd `Z = 2k + 1` the double difference
`D = B(Z, Z) − B(Z−1, Z) − B(Z, Z−1) + B(Z−1, Z−1)` is the probe's measure of the T = 0 pn pair.

* `likePairs_double_difference` (proved): the like-pair count `⌊N/2⌋ + ⌊Z/2⌋` of
  `conj:t1-interface-pairing` has zero double difference there, so a like-pair bonus cancels from `D`.
* `massTerm_double_difference` (proved): a term depending on the mass number alone enters `D` as its
  second difference `f(2k+2) − 2 f(2k+1) + f(2k)`; with `f` affine it vanishes.

No measured value enters.
-/

namespace QOU.Nuclear.NpPairDoubleDifference

/-- Completed like pairs `⌊N/2⌋ + ⌊Z/2⌋` (as in `pauli_ladder_conditional.pair_count`). -/
def likePairs (n z : ℕ) : ℕ := n / 2 + z / 2

theorem likePairs_double_difference (k : ℕ) :
    (likePairs (2 * k + 1) (2 * k + 1) : ℤ) - likePairs (2 * k) (2 * k + 1)
      - likePairs (2 * k + 1) (2 * k) + likePairs (2 * k) (2 * k) = 0 := by
  simp only [likePairs]
  omega

/-- A term depending on `A = N + Z` alone enters the double difference as its second difference. -/
theorem massTerm_double_difference {R : Type*} [CommRing R] (f : ℕ → R) (k : ℕ) :
    f ((2 * k + 1) + (2 * k + 1)) - f (2 * k + (2 * k + 1)) - f ((2 * k + 1) + 2 * k)
      + f (2 * k + 2 * k) = f (4 * k + 2) - 2 * f (4 * k + 1) + f (4 * k) := by
  have h1 : (2 * k + 1) + (2 * k + 1) = 4 * k + 2 := by ring
  have h2 : 2 * k + (2 * k + 1) = 4 * k + 1 := by ring
  have h3 : (2 * k + 1) + 2 * k = 4 * k + 1 := by ring
  have h4 : 2 * k + 2 * k = 4 * k := by ring
  rw [h1, h2, h3, h4]; ring

/-- With `f` affine in `A` the second difference, hence its share of `D`, is zero. -/
theorem affine_second_difference {R : Type*} [CommRing R] (a b : R) (k : ℕ) :
    (a * ((4 * k + 2 : ℕ) : R) + b) - 2 * (a * ((4 * k + 1 : ℕ) : R) + b)
      + (a * ((4 * k : ℕ) : R) + b) = 0 := by
  push_cast; ring

end QOU.Nuclear.NpPairDoubleDifference
