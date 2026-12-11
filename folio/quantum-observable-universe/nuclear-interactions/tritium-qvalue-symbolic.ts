import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tritium-qvalue-symbolic",
  proofs: ["prf:tritium-qvalue-symbolic"],
  title:
    "Symbolic Q-value for tritium beta decay",
  tags: [
    "tritium",
    "q-value",
    "symbolic",
    "closed-form",
    "beta-decay",
  ],
  lean: { ref: "qou:QOU.Confinement.tritium_qvalue_symbolic",
    validation: "not_checked",
  },
  uses: [
    "prop:branching-qvalue-factorization",
    "def:spectator-normalization",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Made conditional (owner card 2026-12-11, \"Apply all\"): the statement now assumes q > 1 and the branching identification Q = a*b*(a-b)*m_e (Lean TritiumQvalueContext fields q_gt_one, qvalue_branching); the q0 value and the comparison with Q_exp and CODATA moved to a measured-comparison remark outside the statement.",
    },
  ],
});
