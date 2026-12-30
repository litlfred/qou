import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-casimir-classical-limit",
  proofs: ["prf:q-casimir-classical-limit"],
  title:
    "Classical limit $q \\to 1$ of the $q$-Casimir eigenvalue",
  tags: [
    "casimir",
    "quantum-group",
    "su-q-2",
    "classical-limit",
    "archimedean",
  ],
  lean: {
    ref: "qou:QOU.q_casimir_classical_every_item",
    validation: "not_checked",
  },
  uses: ["def:q-casimir"],
  cites: ["kassel1995", "lusztig1993"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.q_casimir_classical_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21253." },
  ],
});
