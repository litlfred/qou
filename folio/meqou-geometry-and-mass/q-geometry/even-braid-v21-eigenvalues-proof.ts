import { proof } from "../../schema/builders";

export default proof({
  label: "prf:even-braid-v21-eigenvalues",
  renamedFrom: ["prf:unit-modulus-eigenvalue"],
  of: "prop:even-braid-v21-eigenvalues",
  title: "Proof of eigenvalues of even braids on $V_{(2,1)}$ and the Borromean trace",
  uses: ["prop:even-braid-v21-eigenvalues"],
  lean: { ref: "qou:QOU.BraidsAndKnots.unit_modulus_eigenvalue_package" },
});
