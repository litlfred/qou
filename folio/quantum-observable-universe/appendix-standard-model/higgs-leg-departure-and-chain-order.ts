import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-leg-departure-and-chain-order",
  title: "Each Higgs leg departs from the identity at first order in h with coefficient four times the crossing, so a chain of d legs starts at order h to the d with leading coefficient four to the d",
  lean: { ref: "qou:QOU.StandardModel.HiggsVertexWordLeadingOrder.higgs_leg_departure" },
  uses: ["thm:higgs-plancherel-and-spectral-quartic"],
  tags: ["higgs", "h-expansion", "hecke-algebra", "vertex"],
  proofs: ["prf:higgs-leg-departure-and-chain-order"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers HiggsVertexWordLeadingOrder. Any commutative ring, or an algebra with central h; also covers Sm36HiggsChainOrder. Sorry-free, no measured value." },
  ],
});
