import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-holonomy-self-dual-routes",
  title: "Self-dual knot holonomies cannot supply a complex three-dimensional object",
  lean: {
    ref: "qou:QOU.Eightfold.SymSquareHolonomyIsRealType.realType_induced_fails_gate",
  },
  uses: ["prop:color-su3-from-g2"],
  tags: ["eightfold-way", "holonomy", "frobenius-schur", "higher-teichmuller"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Covers SymSquareHolonomyIsRealType (statement), AmphichiralHolonomyIsSelfDual (proof), AmbientInvolutionDoesNotDecideType (scope remark). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
});
