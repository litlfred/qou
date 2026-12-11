import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.GroupWithZero.Basic

/-!
# Two algebraic identities behind the vertex-average reading (generic ring)

Scope (a): identities only, no row, no instance, no claim that a vertex weight is a Gibbs state.
`qi` is the inverse of `q` (`q * qi = 1`) and `o` the odd part, `o * (q + qi) = q - qi`.

* `qilp_weight_is_gibbs_up`: with the q-ILP cost step 2 the relative weight of the lower level is `qi^2`;
  the normalised weight `p` of the upper level (`p * (1 + qi^2) = 1`) satisfies `p * (q + qi) = q`,
  the Gibbs up-probability equation of `OneSidedVertexNormalisation.gibbs_up_prob`.
* `em_tree_avg_times_one_add`: the tree term with the symmetric average `(q+qi)/2` in place of the
  prefactor `q` (`2 * treeAvg = (q + qi) * N`) satisfies `treeAvg * (1 + o) = q * N`, i.e. the
  right-handed tree is the symmetric tree times `1 + o` (`2 * ... ` form, no division).

-- Ref: [leitner2026] docs/audits/2026-12-06-vertex-average-strong-em-and-consumers.md
-/

namespace QOU.Nuclear.VertexAverageIdentities

variable {R : Type*} [CommRing R]

theorem qilp_weight_is_gibbs_up (q qi p : R) (hqi : q * qi = 1) (hp : p * (1 + qi ^ 2) = 1) :
    p * (q + qi) = q := by
  linear_combination q * hp - p * qi * hqi

theorem em_tree_avg_times_one_add (q qi o N treeAvg : R) (ho : o * (q + qi) = q - qi)
    (h : 2 * treeAvg = (q + qi) * N) :
    2 * (treeAvg * (1 + o)) = 2 * (q * N) := by
  linear_combination (1 + o) * h + N * ho

/-- **Markov parameter is the Gibbs mean of the R-matrix eigenvalue.** On `V ⊗ V` the eigenvalues of `σ`
are `q` (spin 1, weight `[3]/[2]²`) and `-qi` (spin 0, weight `1/[2]²`). If `m` is that weighted mean
(`m·(q+qi)² = (q²+1+qi²)·q + (-qi)`) and `z = q³/(q²+1)` (`z·(q²+1) = q³`), then `m = z`. -/
theorem gibbs_mean_sigma_eq_markov [NoZeroDivisors R] (q qi m z : R) (hqi : q * qi = 1)
    (hs : q + qi ≠ 0) (hm : m * (q + qi) ^ 2 = (q ^ 2 + 1 + qi ^ 2) * q + (-qi))
    (hz : z * (q ^ 2 + 1) = q ^ 3) : m = z := by
  have h1 : z * (q + qi) * qi = q := by
    linear_combination qi ^ 2 * hz + (q * (q * qi + 1) - z * (q * qi)) * hqi
  have h2 : z * (q + qi) ^ 2 = q * (q ^ 2 + 1) := by
    linear_combination q * (q + qi) * h1 + (q - z * (q + qi) ^ 2) * hqi
  have h3 : (m - z) * (q + qi) ^ 2 = 0 := by
    linear_combination hm + qi * hqi - h2
  rcases mul_eq_zero.mp h3 with h | h
  · exact sub_eq_zero.mp h
  · exact absurd (pow_eq_zero_iff (by norm_num : (2 : ℕ) ≠ 0) |>.mp h) hs

/-- **Form B tree is the symmetric dimension product weighted by the Gibbs up weight.** With
`p·(q+qi) = q` and `N = [9][10]`, `q·N = p·((q+qi)·N)`; the symmetric-average tree uses `1/2` for `p`. -/
theorem em_tree_is_gibbs_up_times_dim (q qi p N : R) (hp : p * (q + qi) = q) :
    q * N = p * ((q + qi) * N) := by
  linear_combination (-N) * hp

end QOU.Nuclear.VertexAverageIdentities
