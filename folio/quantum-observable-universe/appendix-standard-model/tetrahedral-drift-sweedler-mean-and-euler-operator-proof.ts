import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tetrahedral-drift-sweedler-mean-and-euler-operator",
  of: "prop:tetrahedral-drift-sweedler-mean-and-euler-operator",
  uses: [
    "prop:tetrahedral-drift-sweedler-mean-and-euler-operator",
    "prop:discrete-quantum-pressure",
  ],
  tags: ["appendix", "standard-model", "quantum-pressure", "laurent-polynomial"],
});
