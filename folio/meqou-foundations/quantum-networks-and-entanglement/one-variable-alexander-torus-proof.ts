import { proof } from "../../schema/builders";

export default proof({
  label: "prf:one-variable-alexander-torus",
  renamedFrom: ["prf:one-variable-alexander-torus-links"],
  of: "prop:one-variable-alexander-torus",
  title: "Proof of the formulas for the Alexander polynomial in one variable",
  uses: ["prop:one-variable-alexander-torus", "thm:closed-labelled-braid-alexander"],
});
