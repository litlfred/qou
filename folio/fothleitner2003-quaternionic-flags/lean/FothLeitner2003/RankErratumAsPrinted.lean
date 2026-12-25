import FothLeitner2003.RankErratum

/-!
# Erratum E3.1, as printed

Lemma 3.6 of [fothleitner2003] stated as printed, with `sorry` and its citation. It is false; its
negation `FothLeitner2003.RankErratum.lemma_3_6_false` is proved in `FothLeitner2003.RankErratum`.
Kept in its own module so that the rank results importing `RankErratum` do not carry a `sorry` in
their import cone. Process: `paper-erratum-formalisation` (folio-assistant-sci).
-/

namespace FothLeitner2003.RankErratum

variable (K : Type*) [CommRing K]

/-- **Lemma 3.6 of [fothleitner2003], as printed**, read as the multilinear-algebra statement
its proof appeals to: every 4-vector on `K⁸` has contraction rank divisible by 4.

Erratum: E3.1 (as printed). False: `lemma_3_6_false`. Adjudicated by the author 2026-12-04
(false as stated; withdrawn). -/
theorem lemma_3_6_as_printed [Nontrivial K] (ξ : ExteriorAlgebra K (V K)) (_hξ : ξ ∈ ⋀[K]^4 (V K)) :
    4 ∣ rankOf K ξ := by
  -- Ref: [fothleitner2003] Lemma 3.6
  -- Erratum: E3.1 (as printed). The statement is false; see `lemma_3_6_false`.
  sorry

end FothLeitner2003.RankErratum
