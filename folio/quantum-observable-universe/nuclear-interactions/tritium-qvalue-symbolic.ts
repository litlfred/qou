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
});
