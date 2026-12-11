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
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-10", body: "The statement assumes the parity offset $\\delta_3 = 0$ of rem:positron-correction. A corpus grep (2026-12-10) found no derivation: the offset is a per-case choice there. Tracked in bean `qou-ue9e`. Owner card 2026-12-10 on #13103: \"Approve all; tritium gets a bean if δ₃=0 not derived (Recommended)\"." },
  ],
});
