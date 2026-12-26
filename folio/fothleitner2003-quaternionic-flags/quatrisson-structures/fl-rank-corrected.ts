import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-rank-corrected",
  title: "Lemma 3.6, corrected (the possible ranks)",
  proofs: ["prf:fl-rank-corrected"],
  lean: { ref: "fothleitner2003:FothLeitner2003.RankClassification.lemma_3_6_corrected", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Generalised from a finite-dimensional vector space to a projective module over an integral domain, under the owner's rule of 2026-12-23 07:17:13Z, \"If a proof is over a field, reprove COMMRING r\". Lean: `RankDomain.lean` (`lemma_3_6_corrected`, `rank_ne_one_two_three_five`; over a field `lemma_3_6_corrected_field`). `#print axioms` shows only propext, Classical.choice, Quot.sound. The two examples that show the hypotheses are needed are not in Lean." },
    { kind: "status", date: "2026-12-15", body: "Added on the author's card choice \"Both true versions, with Lean\" (2026-12-15). On the author's card choices \"Do both\" and \"Hold 14933 for the Lean\" (2026-12-15) the examples' Lean (`ranks_four_six_seven_occur`) moved to `prop:fl-rank-examples`, and the classification was formalised (bean qou-fl4r): `RankClassification.lemma_3_6_corrected` over any field and finite-dimensional space, with `rank_ne_one_two_three_five`; `RankCorrected.rankOf_eq_rank` identifies the rank with the one of erratum E3.1. Lean-direct exit 0 with `-DautoImplicit=false -s 65536` (lean 4.24.0, Mathlib f897ebc); `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  uses: ["rank-of-quatrisson"],
  cites: ["fothleitner2003"],
});
