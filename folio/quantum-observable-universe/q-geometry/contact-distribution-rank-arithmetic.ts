import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:contact-distribution-rank-arithmetic",
  title: "Contact dimension and complex rank: rank three only in dimension seven",
  lean: { ref: "qou:QOU.Eightfold.ContactDistributionRank.complexRank_three_iff_dim_seven" },
  uses: ["rem:brings-qou-4tuple"],
  cites: ["blair2010", "geiges2008"],
  tags: ["q-geometry", "contact-geometry", "volume-form", "no-go", "arithmetic"],
  proofs: ["prf:contact-distribution-rank-arithmetic"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 7). Covers ContactDistributionRank. The contact geometry is in the definitions (`contactDim n = 2n+1`, `distributionRealRank n = 2n`, `distributionComplexRank n = n`, `threeSasakianDim n = 4n+3`, `quaternionicContactComplexRank n = 2n`); every theorem is an `omega`/`rfl` fact about these functions. Existence of a compatible J on ker Theta, triviality of any canonical bundle, and the dimension of the corpus's contact manifold are not proved. Sorry-free; base ring: none, arithmetic in ℕ." },
  ],
});
