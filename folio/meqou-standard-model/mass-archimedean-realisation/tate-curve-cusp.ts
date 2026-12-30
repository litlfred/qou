import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tate-curve-cusp",
  lean: {
    ref: "qou:QOU.GaussManin.TateCurveCusp.tate_curve_every_item",
    validation: "validated",
  },
  title: "The Tate curve over $\\mathbb{Z}[[q]]$: Eisenstein invariants, a first-order cusp, and the multiplicative group at $q = 0$",
  uses: ["prop:weierstrass-gauss-manin-connection"],
  proofs: ["prf:tate-curve-cusp"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.GaussManin.TateCurveCusp.tate_curve_every_item (QOU/GaussManin/TateCurveEveryItem.lean); before, it named the second half of item 5 only. The discriminant is q times a unit of Z[[q]]. Axioms propext, Classical.choice, Quot.sound at most. Issue #21304." },
  ],
});
