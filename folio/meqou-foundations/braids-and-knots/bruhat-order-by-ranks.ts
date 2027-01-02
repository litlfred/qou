import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bruhat-order-by-ranks",
  title: "The Bruhat order on permutations: subwords, reflections and ranks",
  lean: { ref: "qou:QOU.Machinery.BruhatRank.bruhatLe_of_rk_le" },
  proofs: ["prf:bruhat-order-by-ranks"],
  uses: ["prop:hecke-algebra-of-complete-flags"],
  cites: ["bjornerbrenti2005"],
  tags: ["bruhat-order", "symmetric-group", "coxeter-group"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 3). Björner and Brenti, Theorems 2.1.5 and 2.2.2. Lean: bruhatLe_of_rk_le and rk_le_of_bruhatLe (HeckeTemperleyLieb/BruhatRankCriterion.lean) are the equivalence of 1 and 3 for n at least 1, with positions and values counted from 0; bruhatLe_iff_reflLe (BruhatConverse.lean) is the equivalence of 1 and 2 in every Coxeter group. In Lean the definition of the order takes some reduced word. A script compared the three conditions for all pairs of permutations of 3, 4 and 5 letters. The remark on intersections of flags is on this page only." },
  ],
});
