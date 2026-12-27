import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-algebra-at-two-counts-flags",
  title: "At parameter 2 the three-strand Hecke algebra counts the flags of the Fano plane",
  lean: { ref: "qou:QOU.EightfoldWay.LightQuarkSplitWeakIsospinAndBruhatPsl27.s3_bruhat_poincare_and_gl3_order_identity" },
  proofs: ["prf:hecke-algebra-at-two-counts-flags"],
  uses: ["def:hecke-normal-form", "prop:hecke-algebra-of-flags"],
  cites: ["iwahori1964"],
  tags: ["standard-model", "hecke-algebra", "bruhat-decomposition", "finite-group", "fano-plane"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 9). Covers Part III of LightQuarkSplitWeakIsospinAndBruhatPsl27. The Lean theorem also shows q ≠ 2 when 1 < q and 2q < 3; this concerns the unbalanced parameter t, which equals q² in the balanced normalisation, so it is not quoted in the block. GenericQToPrimePowerKleinBridgePremise has a consistency witness only. The same theorem carries the matrix relations under these order hypotheses, though its proof does not use them. Sorry-free." },
  ],
});
