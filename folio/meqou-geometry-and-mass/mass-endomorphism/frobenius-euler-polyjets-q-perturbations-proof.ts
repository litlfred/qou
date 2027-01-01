import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-euler-polyjets-q-perturbations",
  title: "Proof of thm:frobenius-euler-polyjets-q-perturbations",
  proves: "thm:frobenius-euler-polyjets-q-perturbations",
  uses: ["thm:frobenius-euler-polyjets-q-perturbations"],
  tags: ["polyjets", "kummer-decimation", "eisenstein", "q-bessel"],
});
