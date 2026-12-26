import { proof } from "../../schema/builders";

export default proof({
  label: "prf:twist-family-volume-quadratic-law",
  title: "Proof: the quadratic volume law along the Whitehead deformation curve",
  uses: [
    "prop:twist-family-volume-quadratic-law",
    "thm:kummer-bloch-wigner-identity",
  ],
});
