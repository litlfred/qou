import { proof } from "../../schema/builders";

export default proof({
  label: "prf:generic-qou-discrete-symmetry-cpt-exhaustion",
  proves: "thm:generic-qou-discrete-symmetry-cpt-exhaustion",
  uses: ["thm:generic-qou-discrete-symmetry-cpt-exhaustion"],
  tags: ["discrete-symmetry", "cpt", "central-inversion", "proof"],
});
