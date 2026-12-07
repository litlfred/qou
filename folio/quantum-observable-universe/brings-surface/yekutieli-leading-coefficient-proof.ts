import { proof } from "../../schema/builders";

export default proof({
  label: "prf:yekutieli-leading-coefficient",
  title: "Proof that obstruction equals the leading Chebyshev coefficient",
  uses: [
    "lem:yekutieli-leading-coefficient",
    "prop:categorical-dq-squared",
    "def:quantum-characteristic-classes",
    "lem:chebyshev-degree-genus",
  ],
});
