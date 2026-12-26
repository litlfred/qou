import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cartier-duality",
  title: "Proof of Proposition 4.2.7",
  of: "prop:cartier-duality",
  uses: ["prop:cartier-duality", "def:dvps", "def:co-group-object"],
  cites: ["leitner2005"],
});
