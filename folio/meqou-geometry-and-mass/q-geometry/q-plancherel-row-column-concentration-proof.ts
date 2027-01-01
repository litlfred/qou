import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-plancherel-row-column-concentration",
  title: "Proof of thm:q-plancherel-row-column-concentration",
  proves: "thm:q-plancherel-row-column-concentration",
  tags: ["q-plancherel", "concentration", "law-of-large-numbers", "partition"],
  uses: ["thm:q-plancherel-row-column-concentration", "prop:q-plancherel-measure-conjugation-identities"],
});
