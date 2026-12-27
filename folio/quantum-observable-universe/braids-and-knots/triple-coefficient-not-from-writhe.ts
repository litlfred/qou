import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:triple-coefficient-not-from-writhe",
  title: "A triple-linking coefficient of a braid word is not a function of its writhe",
  lean: { ref: "qou:QOU.EightfoldWay.WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.equal_writhe_distinct_Y_forces_non_factoring" },
  proofs: ["prf:triple-coefficient-not-from-writhe"],
  uses: ["prop:milnor-triple-number", "prop:artin-faithful-action"],
  cites: ["milnor1954"],
  tags: ["braid-group", "milnor-invariant", "magnus-expansion", "writhe"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Section 1 of WritheIndependenceGluonObjectiveAndFreezeOutDichotomy (bean qou-t0hl). Sorry-free; values by decide." },
  ],
});
