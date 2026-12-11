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
    "rem:positron-correction",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Standing rule 2: the identification Q = a b (a - b) m_e (Lean class field qvalue_branching of TritiumQvalueContext), q > 1 and the channel sums a, b are stated as hypotheses. The q0 evaluation and comparison with experiment move to rem:tritium-qvalue-evaluation (rule 3). Lean unchanged." },
  ],
});
