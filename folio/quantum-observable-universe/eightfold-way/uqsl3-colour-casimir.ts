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
    { kind: "status", date: "2026-12-26", body: "Proof rewritten after the 2026-12-26 re-review (r3, req-narrative-proof-exposition): it now explains why X is twisted-central (the Cartan and root terms cancel in three groups per generator, through [E_i, F_i] and the Serre relations in the form E1 E12 = q E12 E1, E12 E2 = q E2 E12) and why XM is central, and computes X on the colour triple. Statement and Lean unchanged." },
  ],
});
