import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-volume-form-strand-count",
  title: "The volume-form degrees fix the strand count: the rank of W, the count 5 and the least anomaly-free chiral count are one datum",
  lean: { ref: "qou:QOU.StandardModel.ColourVolumeFormStrandCount.three_premises_coincide" },
  uses: ["conj:sm-colour-stabilizer-action"],
  tags: ["colour", "volume-form", "strand-count", "named-premise"],
  proofs: ["prf:colour-volume-form-strand-count"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 2). Covers ColourVolumeFormStrandCount (held reduction (c) of the 2026-12-07 N-table card; audit docs/audits/2026-12-07-n-table-held-reductions.md). Natural-number arithmetic. That Λʲ of a free module of rank k is free of rank C(k, j) is cited (Bourbaki), not formalised. No N-table change is made. Sorry-free, no measured value." },
  ],
});
