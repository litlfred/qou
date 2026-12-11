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
  lean: { ref: "qou:QOU.Nuclear.TritiumQvalueSymbolic.tritium_qvalue_symbolic_package",
    validation: "not_checked",
  },
  uses: [
    "prop:branching-qvalue-factorization",
    "def:spectator-normalization",
    "rem:positron-correction",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Made conditional (owner card 2026-12-11, \"Apply all\"): the statement now assumes q > 1 and the branching identification Q = a*b*(a-b)*m_e (Lean TritiumQvalueContext fields q_gt_one, qvalue_branching); the q0 value and the comparison with Q_exp and CODATA moved to a measured-comparison remark outside the statement.",
    },
    { kind: "status", date: "2026-12-11", body: "Standing rule 2: the identification Q = a b (a - b) m_e, q > 1 and the channel sums a, b are stated as hypotheses. The q0 evaluation and comparison with experiment move to rem:tritium-qvalue-evaluation (rule 3). lean.ref is main's ring-first package QOU.Nuclear.TritiumQvalueSymbolic.tritium_qvalue_symbolic_package (tritium-qvalue-symbolic.lean), whose hypotheses ha, hb, hQ are exactly the stated a, b and identification (merge with main 2026-12-11)." },
    { kind: "caveat", date: "2026-12-10", body: "The statement assumes the parity offset $\\delta_3 = 0$ of rem:positron-correction. A corpus grep (2026-12-10) found no derivation: the offset is a per-case choice there. Tracked in bean `qou-ue9e`. Owner card 2026-12-10 on #13103: \"Approve all; tritium gets a bean if δ₃=0 not derived (Recommended)\"." },
  ],
});
