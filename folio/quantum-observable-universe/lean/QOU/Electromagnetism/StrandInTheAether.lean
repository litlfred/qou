import QOU.Electromagnetism.LinkedLoops

/-!
# A block of the aether, its thickened sphere, and one unit of charge

Algebra for `docs/audits/2027-01-02-strand-of-n-states-in-the-aether.md`, over a commutative ring,
without division. The quantum integer is `u_n = chebU δ n` as in `LinkedLoops`, with `δ = [2]`.

* `block_step`, `block_sum`: `u_1 + u_3 + … + u_{2n-1} = u_n²`, charge 0.
* `charged_sum`: `u_2 + u_4 + … + u_{2n} = u_n u_{n+1}`, charge 1 (`LinkedLoops.vacuum_sum`).
* `one_strand_beside`: `δ u_{n+1}² = u_{n+1} u_{n+2} + u_{n+1} u_n`: one `V` beside a block gives both
  neighbours.
* `no_matrix_level`: a finite ladder on the standard quantum sphere, from `-c` to `-c⁻¹` in steps of
  `c²`, makes a positive even power of `c` equal to one.
-/

open Finset

namespace QOU.Electromagnetism.StrandInTheAether

open QOU.Electromagnetism.LinkedLoops
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata

variable {R : Type*} [CommRing R]

/-- Layer `n` of the block: `u_{2n+1} = u_{n+1}² − u_n²`. -/
theorem block_step (δ : R) (n : ℕ) :
    chebU δ (2 * n + 1) = chebU δ (n + 1) ^ 2 - chebU δ n ^ 2 := by
  have h := (chebU_add δ n n).1
  rw [show 2 * n + 1 = n + n + 1 by ring, h]; ring

/-- **The block.** `u_1 + u_3 + … + u_{2n−1} = u_n²`. -/
theorem block_sum (δ : R) (n : ℕ) :
    ∑ k ∈ range n, chebU δ (2 * k + 1) = chebU δ n ^ 2 := by
  induction n with
  | zero => simp [chebU]
  | succ n ih => rw [sum_range_succ, ih, block_step]; ring

/-- **One unit of charge.** `u_2 + u_4 + … + u_{2n} = u_n u_{n+1}`. -/
theorem charged_sum (δ : R) (n : ℕ) :
    ∑ k ∈ range n, chebU δ (2 * (k + 1)) = chebU δ n * chebU δ (n + 1) := vacuum_sum δ n

/-- One `V` beside the block of `n + 1` states gives both neighbours, `n + 2` and `n`. -/
theorem one_strand_beside (δ : R) (n : ℕ) :
    δ * chebU δ (n + 1) ^ 2
      = chebU δ (n + 1) * chebU δ (n + 2) + chebU δ (n + 1) * chebU δ n := by
  have h : chebU δ (n + 2) = δ * chebU δ (n + 1) - chebU δ n := rfl
  rw [h]; ring

/-- A finite ladder of the book's quantum sphere starts at `−c`, ends at `−c⁻¹` and moves by `c²`. So
it forces a positive even power of `c` to be one. -/
theorem no_matrix_level {c ci : R} (h : c * ci = 1) (k : ℕ) (hk : -ci = -c * c ^ (2 * k)) :
    c ^ (2 * k + 2) = 1 := by
  rw [pow_add]; linear_combination c * hk + h

end QOU.Electromagnetism.StrandInTheAether
