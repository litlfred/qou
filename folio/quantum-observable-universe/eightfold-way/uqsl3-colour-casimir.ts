import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:uqsl3-colour-casimir",
  title: "The quantum Casimir of the colour triple",
  lean: {
    ref: "qou:QOU.EightfoldWay.UqSl3Casimir.casC_fundamental",
  },
  uses: ["prop:sl-n-color-framing"],
  tags: ["eightfold-way", "colour", "quantum-group", "casimir"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb group 6). Covers UqSl3CasimirFundamental (statement), UqSl3QuantumCasimir (proof), Sl3QuadraticCasimir (scope). Sorry-free." },
  ],
});
