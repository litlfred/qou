import { proof } from "../../schema/builders";

export default proof({
  label: "prf:aether-parameter-unique",
  renamedFrom: ["prf:substrate-parameter-unique"],
  title: "Proof of uniqueness of the aether parameter",
  uses: ["thm:aether-parameter-unique", "thm:aether-parameter-exists", "prop:braiding-eigenvalue-extraction", "prop:positive-definite-dagger"],
});
