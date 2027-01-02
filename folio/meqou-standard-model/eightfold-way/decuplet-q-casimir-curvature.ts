import { remark } from "../../schema/builders";

export default remark({
  label: "rem:decuplet-q-casimir-curvature",
  title: "A q-deformed Casimir term curves the decuplet with a fixed ratio",
  lean: {
    ref: "qou:QOU.EightfoldWay.BaryonOctetDiquarkGmoDerivation.qCasimir_decuplet_second_differences_and_ratio",
  },
  uses: ["rem:decuplet-equal-spacing", "prop:octet-mass-formula-second-order"],
  tags: ["eightfold-way", "baryon", "decuplet", "mass-formula", "second-order"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 1). Covers BaryonOctetDiquarkGmoDerivation (the q-Casimir decuplet part; the Schur cube, first-order GMO and the diquark projector traces are already stated elsewhere in the chapter). Inputs flagged: the four cleared Casimir polynomials are defined in the module, not derived from U_q(sl_3) in Lean; the mass ansatz q²(q+1)²(M₀ + aY) + c·d^c is an input. Sorry-free; CommRing." },
  ],
});
