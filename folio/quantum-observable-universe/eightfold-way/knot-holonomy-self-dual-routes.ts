import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-holonomy-self-dual-routes",
  title: "Self-dual knot holonomies cannot supply a complex three-dimensional object",
  lean: {
    ref: "qou:QOU.Eightfold.KnotHolonomySelfDualRoutes.knot_holonomy_self_dual_routes",
  },
  uses: ["prop:color-su3-from-g2"],
  tags: ["eightfold-way", "holonomy", "frobenius-schur", "higher-teichmuller"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Covers SymSquareHolonomyIsRealType (statement), AmphichiralHolonomyIsSelfDual (proof), AmbientInvolutionDoesNotDecideType (scope remark). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-12-26", body: "Restated under standing rule 2026-12-11 case 2 after the 2026-12-26 agreement fail: SelfDualSource, SymSquareDualCompatible, the Frobenius--Schur reading, QuaternionicEvenDim and MirrorConjugate are named inputs (a)-(e) in the statement; lean.ref is the new composed theorem KnotHolonomySelfDualRoutes.knot_holonomy_self_dual_routes; proof rewritten as an explanation." },
  ],
});
