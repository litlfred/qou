import { proof } from "../../schema/builders";

export default proof({
  label: "prf:genus-ideal-characterisation",
  title: "Proof of the genus-filtration ideal characterisation",
  uses: ["lem:genus-ideal-characterisation", "lem:chebyshev-degree-genus"],
});
