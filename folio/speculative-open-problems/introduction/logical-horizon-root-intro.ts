import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:logical-horizon-root-intro",
  title: "The causal--logical horizon root of the six-rung hierarchy",
  uses: [
    "quantum-observable-universe:rem:no-goedel-closed-chains",
    "quantum-observable-universe:thm:graded-observational-completeness-and-inner-outer-ca",
    "quantum-observable-universe:thm:geometry-of-incompleteness",
    "quantum-observable-universe:prop:tarski-sign-decision-depth",
  ],
  tags: ["goedel-incompleteness", "lawvere-diagonal", "consistency-reflection", "tarski-decidability", "rung-0"],
});
