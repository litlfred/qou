import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:heisenberg-commutator",
  title: "$q$-deformed Heisenberg commutator from the Reeb fibre",
  tags: ["heisenberg", "uncertainty", "reeb", "commutator"],
  proofs: ["prf:heisenberg-commutator"],
  lean: { ref: "qou:QOU.ArchimedeanUniverse.heisenberg_commutator_relation",
    validation: "not_checked",
  },
  uses: ["def:aether-parameter", "def:q-deformed-commutator", "def:quantum-planck-constant"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.ArchimedeanUniverse.heisenberg_commutator_relation. Axioms propext, Classical.choice, Quot.sound at most. Issue #21147." },
  ],
});
