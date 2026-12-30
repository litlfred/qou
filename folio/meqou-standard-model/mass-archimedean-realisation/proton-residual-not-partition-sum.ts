import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:proton-residual-not-partition-sum",
  title: "The proton tower residual is not a sum of inverse quantum dimensions",
  tags: ["proton", "residual", "partition-sum", "quantum-dimension"],
  uses: [
    "meqou-foundations:def:f-bor-borromean-observable",
    "prop:h3-frobenius-casimir-markov-trace",
  ],
  lean: { ref: "qou:QOU.MassTheory.ProtonResidualPartitionSum.residual_add_le_partitionSum" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Refutes the former conj:partition-sum-proton-residual (residual = m_e(2 + 1/[2]_q)); audit verdict FALSE of 2026-11-28 (conjecture-audit-M2). Lean QOU/MassTheory/ProtonResidualPartitionSum.lean: towerResidual_eq (any commutative ring), residual_add_le_partitionSum (any finite set of partitions), residual_ne_three (n = 3). The identity with its constant 12 is the hypothesis; deriving 12 stays open. Literature: a sign argument, elementary.",
    },
  ],
});
