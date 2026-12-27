import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-plancherel-row-law",
  title: "Proof of the law of large numbers for the rows",
  uses: ["thm:q-plancherel-row-law", "prop:q-plancherel-identities"],
});
