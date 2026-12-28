import { proof } from "../../schema/builders";

export default proof({
  label: "prf:symmetric-square-on-strand-sets",
  title: "Proof that the traceless symmetric square does not couple to strand sets",
  uses: ["prop:symmetric-square-on-strand-sets"],
});
