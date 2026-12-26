import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mirror-swap-compatibility",
  title: "The triple linking number cannot see a mirror followed by a swap",
  lean: { ref: "qou:QOU.Eightfold.MirrorSwapCompatibility.cannot_distinguish_mirror_swap" },
  uses: ["prop:milnor-triple-number", "prop:knot-holonomy-self-dual-routes"],
  cites: ["milnor1957"],
  tags: ["eightfold-way", "holonomy", "borromean", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 12). Covers MirrorSwapCompatibility. Both negation properties are hypotheses (Negates); amphichirality of the Borromean rings and Mostow rigidity are not formalised. Sorry-free." },
  ],
});
