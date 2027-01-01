import { proof } from "../../schema/builders";

export default proof({
  label: "prf:least-action-principle",
  title: "Proof that least action is fewest crossings for positive words",
  cites: ["jones1987"],
  uses: ["prop:least-action-principle", "lem:degree-max-plus-homomorphism"],
});
