import { example } from "../../schema/builders";

export default example({
  interprets: "prop:jet-prolongation",
  label: "ex:jet-prolongation-su2",
  lean: { ref: "qou:QOU.BraidKnot.SL2Coordinate.jet_every_item" },
  title: "Jet prolongation of $\\mathcal{O}(\\mathrm{SU}(2))$",
  tags: ["su2", "jet-bundle", "frobenius-hopf", "prolongation"],
  uses: ["prop:jet-prolongation", "def:categorical-jet"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxh. Lean: BraidKnotOctonion/SL2JetAlgebra.lean and SL2JetEveryItem.lean, over every commutative ring; the absence of a nonzero integral over every algebra over the rational numbers. The page now says that su(2) stands for its complexification." },
  ],
});
