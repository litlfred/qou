import { proof } from "../../schema/builders";

export default proof({
  label: "prf:singlet-sum-over-orderings",
  title: "Proof of the sum over orderings",
  uses: ["prop:singlet-sum-over-orderings", "meqou-standard-model:prop:three-scalings-of-the-singlet"],
});
