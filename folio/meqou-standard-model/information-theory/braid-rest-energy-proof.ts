import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-rest-energy",
  title: "Proof of the rest energy of a braid class",
  of: "cor:braid-rest-energy",
  uses: ["cor:braid-rest-energy", "meqou-foundations:prop:mass-energy"],
});
