import { proof } from "../../schema/builders";

export default proof({
  label: "prf:energy-momentum-relation",
  title: "Proof of the energy--momentum relation on the causal cone",
  of: "prop:energy-momentum-relation",
  uses: ["prop:energy-momentum-relation"],
});
