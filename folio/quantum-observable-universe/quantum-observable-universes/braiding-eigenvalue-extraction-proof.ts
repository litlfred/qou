import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braiding-eigenvalue-extraction",
  title: "Proof of the extraction of $q$ from the braiding eigenvalues",
  uses: [
    "prop:braiding-eigenvalue-extraction",
    "def:aether-parameter",
  ],
});
