import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mass-energy",
  title: "Proof of mass--energy equivalence from the causal-cone Legendre transform",
  of: "prop:mass-energy",
  uses: ["prop:mass-energy", "prop:energy-momentum-relation"],
});
