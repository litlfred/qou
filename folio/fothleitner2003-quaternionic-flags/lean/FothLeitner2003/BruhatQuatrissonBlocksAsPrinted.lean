import FothLeitner2003.BruhatQuatrissonBlocks

/-!
# Errata E5.4 and E5.2, as printed

Proposition 5.1 (integrability) and Lemma 5.5 of [fothleitner2003] stated as printed, each with
`sorry` and its citation. Both are false for every `n ≥ 3`; their negations `prop_5_1_false` and
`lemma_5_5_false` are proved in `FothLeitner2003.BruhatQuatrissonBlocks`. Kept in their own module
so that the results importing `BruhatQuatrissonBlocks` do not carry a `sorry` in their import cone,
as for `RankErratumAsPrinted`. Process: `paper-erratum-formalisation` (folio-assistant-sci).
-/

namespace FothLeitner2003.BruhatQuatrisson

open ExteriorAlgebra Quaternion
open Matrix hiding map

/-- **Proposition 5.1 as printed, the integrability claim**: `ℵ` is a quatrisson structure on
`Σ\Sp(n)`, that is, `[ℵ, ℵ] = 0`.
-- Ref: [fothleitner2003, Prop. 5.1]
Erratum: Proposition 5.1 (as printed). False for every `n ≥ 3`: see `prop_5_1_false`. -/
theorem prop_5_1_as_printed (n : ℕ) (g : Mat ℝ n) (hg : IsSp g) : alephBracket g = 0 := by
  sorry

/-- **Lemma 5.5 as printed**: the embeddings `f : Sp(2) → Sp(n)` in two rows respect `κ`. (The
paper takes neighbouring rows `r`, `r+1`.)
-- Ref: [fothleitner2003, Lemma 5.5]
Erratum: Lemma 5.5 (as printed), E5.2. False for every `n ≥ 3`: see `lemma_5_5_false`. -/
theorem lemma_5_5_as_printed {n : ℕ} (e : Fin 2 → Fin n) (he : StrictMono e) (A : Mat ℝ 2)
    (hA : IsSp A) : kappaR (extG e A) = map (extL e) (kappaR A) := by
  sorry

end FothLeitner2003.BruhatQuatrisson
