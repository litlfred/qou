import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:residual-s4-tribimaximal-table",
  title: "In the cube group S4, the residual pair of a three-fold rotation and the Klein group of a face half-turn and an edge half-turn gives tribimaximal moduli",
  lean: { ref: "qou:QOU.StandardModel.FlavourResidualS4.table_tbm" },
  uses: ["prop:tm1-mixing-laws"],
  tags: ["pmns", "residual-symmetry", "s4", "tribimaximal"],
  proofs: ["prf:residual-s4-tribimaximal-table"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 2). Covers FlavourResidualS4Patterns (audit docs/audits/2026-12-13-flavour-texture-derivation-results.md, test T2). Commutative ring containing a primitive cube root of unity. Sorry-free, no measured value." },
  ],
});
