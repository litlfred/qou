import { proof } from "../../schema/builders";

export default proof({
  label: "prf:crossing-application-chains",
  title: "Proof of the crossing-application chain lemma",
  uses: [
    "lem:crossing-application-chains",
    "prop:braiding-induced-ordering",
    "def:braid-group",
  ],
});
