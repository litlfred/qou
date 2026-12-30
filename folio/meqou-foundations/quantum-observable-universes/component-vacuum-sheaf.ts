import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:component-vacuum-sheaf",
  title: "One chirality for each connected component of a causal prefix",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.ComponentVacuum.component_vacuum_every_item",
    validation: "leanok",
  },
  uses: ["def:quantum-universe", "def:quantum-universe-model", "prop:causal-chirality-sheaf", "prop:component-chirality-gluing"],
  cites: ["johnstone2002"],
  proofs: ["prf:component-vacuum-sheaf"],
  tags: ["causal", "chirality", "sheaf", "component", "filtration"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.AlgebraicSubstrate.OqSU2.ComponentVacuum.component_vacuum_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21255." },
    {
      kind: "status",
      date: "2026-12-28",
      body: "Proved in Lean with standard axioms (bean qou-z3rb), in `CompactQuantumMetrics/ComponentVacuumPresheaf.lean`. It supplies the causal conditions of def:quantum-universe and def:quantum-universe-model for thm:comodule-universe, and carries out the owner's remark of 2026-12-28 01:44Z on parts that are disconnected at one level of the filtration and connected at a higher one.",
    },
  ],
});
