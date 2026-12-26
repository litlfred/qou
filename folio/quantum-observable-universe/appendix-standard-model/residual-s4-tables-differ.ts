import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:residual-s4-tables-differ",
  title: "Residual symmetry in S4 does not select tribimaximal mixing: four residual pairs give four different tables of moduli",
  lean: { ref: "qou:QOU.StandardModel.FlavourResidualS4.residual_tables_differ" },
  uses: ["prop:residual-s4-tribimaximal-table", "prop:tm1-mixing-laws"],
  tags: ["pmns", "residual-symmetry", "s4", "bimaximal"],
  proofs: ["prf:residual-s4-tables-differ"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 2). Covers FlavourResidualS4Patterns (test T2). Commutative ring containing the needed root of unity; the choice of residual pair is an uncounted premise (register row F10). Sorry-free, no measured value." },
  ],
});
