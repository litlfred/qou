import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descent-cocycle-deviation",
  title: "Proof of the cocycle deviation formula",
  uses: ["lem:descent-cocycle-deviation", "prop:descent-condition"],
});
