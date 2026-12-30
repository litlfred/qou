import { proof } from "../../schema/builders";

export default proof({
  label: "prf:parity-regime-selection",
  title: "Proof of Parity regime selection for Q-values",
  uses: ["thm:parity-regime-selection", "def:spectator-normalization", "prop:branching-qvalue-factorization"],
});
