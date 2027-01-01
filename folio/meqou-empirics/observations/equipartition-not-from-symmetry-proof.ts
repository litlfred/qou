import { proof } from "../../schema/builders";

export default proof({
  label: "prf:equipartition-not-from-symmetry",
  of: "prop:equipartition-not-from-symmetry",
  title: "Proof: the symmetry of the generations does not give equipartition",
  uses: ["prop:equipartition-not-from-symmetry"],
});
