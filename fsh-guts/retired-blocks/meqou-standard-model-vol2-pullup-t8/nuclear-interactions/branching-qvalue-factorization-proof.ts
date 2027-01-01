import { proof } from "../../schema/builders";

export default proof({
  label: "prf:branching-qvalue-factorization",
  title: "Proof of Exact factorization of the branching Q-value",
  uses: ["prop:branching-qvalue-factorization", "def:per-nucleon-channel-decomposition"],
});
