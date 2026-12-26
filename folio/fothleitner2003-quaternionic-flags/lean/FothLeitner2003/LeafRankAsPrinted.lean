import FothLeitner2003.LeafRank

/-!
# Erratum E5.3, as printed

Theorem 5.7 of [fothleitner2003] stated as printed, with `sorry` and its citation. It is false for
every `n ≥ 3`; its negation `FothLeitner2003.LeafRank.theorem_5_7_false` is proved in
`FothLeitner2003.LeafRank`. Kept in its own module so that the results importing `LeafRank` (among
them `BruhatField.leaves_are_cells`) do not carry a `sorry` in their import cone, as for
`RankErratumAsPrinted`. Process: `paper-erratum-formalisation` (folio-assistant-sci).
-/

namespace FothLeitner2003.LeafRank

open ExteriorAlgebra Quaternion
open Matrix hiding map
open RankClassification (contrVec contrSpan rank contrVec_map contrVec_mem rank_map)
open scoped nonZeroDivisors
open BruhatQuatrisson

/-- **Theorem 5.7 of [fothleitner2003] as printed, for every `n`**, read through the rank of `ℵ`:
at a rotation in the neighbouring rows `i, i + 1` that is not diagonal the leaf is the
four-dimensional Bruhat cell of `(i, i + 1)`, so `ℵ` has rank `4`.
-- Ref: [fothleitner2003, Theorem 5.7]
Erratum: E5.3 (as printed). False for every `n ≥ 3`: see `theorem_5_7_false`. -/
theorem theorem_5_7_as_printed (n : ℕ) (i j : Fin n) (hij : (i : ℕ) + 1 = j) (c s : ℝ)
    (h : c ^ 2 + s ^ 2 = 1) (hs : s ≠ 0) : rank (alephR (rotG i j c s)) = 4 := by
  sorry

end FothLeitner2003.LeafRank
