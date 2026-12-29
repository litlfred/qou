import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-integers-vanish-only-at-roots-of-unity",
  title: "A quantum integer vanishes at a root of unity and never at real q > 1",
  lean: { ref: "qou:QCalculus.QuantumIntegerZeros.quantum_integers_every_item" },
  proofs: ["prf:quantum-integers-vanish-only-at-roots-of-unity"],
  uses: ["rem:tv-rt-string-net-root-of-unity-only"],
  tags: ["root-of-unity", "quantum-integer", "truncation", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QCalculus.QuantumIntegerZeros.quantum_integers_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21214." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Section 3 of WritheIndependenceGluonObjectiveAndFreezeOutDichotomy (beans qou-qhrw, qou-db6w). HighActionFreezeOutMechanismPremise has no declared instance. Sorry-free." },
  ],
});
