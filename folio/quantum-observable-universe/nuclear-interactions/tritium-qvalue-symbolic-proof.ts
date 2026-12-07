import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tritium-qvalue-symbolic",
  title: "Proof of the closed-form tritium Q-value",
  uses: ["prop:tritium-qvalue-symbolic", "prop:branching-qvalue-factorization", "def:spectator-normalization", "prop:positron-correction", "thm:parity-regime-selection"],
});
