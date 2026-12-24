import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mixing-phase-three-generations",
  title: "Proof that a phase in the mixing matrix needs three generations",
  of: "prop:mixing-phase-three-generations",
  uses: ["prop:mixing-phase-three-generations"],
});
