import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fivetwo-saddle-sum-rule",
  renamedFrom: ["meqou-annexes:prf:fivetwo-saddle-sum-rule"],
  title: "Proof of the $5_2$ saddle sum rule",
  uses: ["prop:fivetwo-saddle-sum-rule", "prop:fivetwo-trace-field"],
  tags: ["five-two", "saddle-sum-rule", "dilogarithm", "five-term-identity"],
  citedSteps: [{ cite: "neumann2004" }],
});
