import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hochschild-koszul-cohomology-deformation-exhaustion",
  proves: "thm:hochschild-koszul-cohomology-deformation-exhaustion",
  uses: ["thm:hochschild-koszul-cohomology-deformation-exhaustion"],
  tags: ["hochschild-cohomology", "koszul-duality", "kunneth", "proof"],
});
