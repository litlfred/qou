import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qou-canonical-action",
  title: "Proof of the canonical action of a quantum observable universe",
  uses: [
    "prop:qou-canonical-action",
    "prop:categorical-action-exists",
    "def:categorical-lagrangian",
    "prop:dirac-power-expansion",
    "sec:categorical-action-notation",
  ],
});
