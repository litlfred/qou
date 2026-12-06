import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination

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

end QOU.Nuclear.VertexAverageIdentities
