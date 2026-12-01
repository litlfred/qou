import Mathlib.Combinatorics.Enumerative.Catalan
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Tactic

/-!
# Particle catalogue: TL block sizes, the Catalan identity, and the confinement-feasibility triviality

Owner ruling 2026-12-01 (particle catalogue by level). Register:
`computations/probes/mtower/briefs/f14k_particle_catalogue_register.md`; probe
`computations/probes/mtower/f14k_particle_catalogue_probe.py`.

* `blockSize n k = C(n,k) − C(n,k−1)`: the size of the TL_n block of two-row shape `(n−k, k)` (spin multiplicity).
* `sum_sq_blockSize_eq_catalan`: `Σ_{k ≤ n/2} blockSize n k ² = Catalan n` for `n ≤ 8` (`decide`).
* `catalogue_sizes`: the block sizes at `n = 2, 3, 4` — `(1,1)`, `(1,2)`, `(1,3,2)`.
* `confinement_feasible_scalar`: for ANY family of positive semidefinite `π_λ` and any `c ≥ 0`, `Φ = c • 1` satisfies every
  per-block Frobenius constraint `⟨π_λ, Φ⟩ = tr(π_λ Φ) ≥ 0`. Hence the corpus confinement program
  (`mass-theory/confinement-sdp.md`) is feasible for every word, and the predicate of
  `knots-particles-confinement/confined-particle.md` does not discriminate between words.
-/

namespace QOU.BraidsAndKnots.TLBlockCatalan

/-- Size of the TL_n block `(n−k, k)`. -/
def blockSize (n k : ℕ) : ℕ := n.choose k - (if k = 0 then 0 else n.choose (k - 1))

/-- `Σ_{k ≤ n/2} blockSize² `. -/
def sumSq (n : ℕ) : ℕ := ((Finset.range (n / 2 + 1)).sum fun k => blockSize n k ^ 2)

theorem sum_sq_blockSize_eq_centralBinom_div : ∀ n ∈ Finset.range 9, sumSq n = n.centralBinom / (n + 1) := by
  decide

theorem sum_sq_blockSize_eq_catalan : ∀ n ∈ Finset.range 9, sumSq n = catalan n := by
  intro n hn
  rw [sum_sq_blockSize_eq_centralBinom_div n hn, catalan_eq_centralBinom_div]

theorem catalogue_sizes :
    (blockSize 2 0, blockSize 2 1) = (1, 1) ∧
    (blockSize 3 0, blockSize 3 1) = (1, 2) ∧
    (blockSize 4 0, blockSize 4 1, blockSize 4 2) = (1, 3, 2) := by
  decide

/-- The only `3 × 3` block of TL₄ is `(3,1)`. -/
theorem only_three_block_at_four : ∀ k ∈ Finset.range 3, blockSize 4 k = 3 ↔ k = 1 := by
  decide

open Matrix in
/-- **The confinement program is feasible for every word**: `c • 1` (`c ≥ 0`) meets every per-block Frobenius
constraint `tr(π Φ) ≥ 0` for positive semidefinite `π`. -/
theorem confinement_feasible_scalar {N : Type*} [Fintype N] [DecidableEq N] {ι : Type*}
    (π : ι → Matrix N N ℝ) (hπ : ∀ l, (π l).PosSemidef) {c : ℝ} (hc : 0 ≤ c) :
    ∀ l, 0 ≤ trace (π l * (c • (1 : Matrix N N ℝ))) := by
  intro l
  rw [Matrix.mul_smul, Matrix.mul_one, trace_smul, smul_eq_mul]
  exact mul_nonneg hc (hπ l).trace_nonneg

end QOU.BraidsAndKnots.TLBlockCatalan
