import { proof } from "../../schema/builders";

export default proof({
  label: "prf:harmonic-forms-weight-zero",
  title: "Proof that the eigenvalue of a fermion is positive",
  uses: ["prop:harmonic-forms-weight-zero"],
});
