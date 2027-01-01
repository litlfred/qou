import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:logical-horizon-root-intro",
  title: "The causal--logical horizon root of the six-rung hierarchy",
  uses: [
    "meqou-foundations:rem:no-goedel-closed-chains",
    "meqou-standard-model:thm:graded-observational-completeness-and-inner-outer-ca",
    "meqou-standard-model:thm:geometry-of-incompleteness",
    "meqou-foundations:prop:ordered-field-tarski-sign-depth",
  ],
  tags: ["goedel-incompleteness", "lawvere-diagonal", "consistency-reflection", "tarski-decidability", "rung-0"],
});
