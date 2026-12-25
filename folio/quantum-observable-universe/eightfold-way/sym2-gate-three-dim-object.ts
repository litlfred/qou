import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sym2-gate-three-dim-object",
  title: "No three-dimensional object of the single-fibre category passes the symmetric-square gate",
  lean: {
    ref: "qou:QOU.Eightfold.Sym2GateMultiplicity.dimOfMult_ne_three_of_gate",
  },
  uses: ["def:flavoured-quantum-observable-universe"],
  cites: ["fulton-harris1991"],
  tags: ["eightfold-way", "sym2-gate", "frobenius-schur"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb). Covers Sym2GateMultiplicity (statement), Sym2GateParity (proof), Sym2GateComplexType (scope remark). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
});
