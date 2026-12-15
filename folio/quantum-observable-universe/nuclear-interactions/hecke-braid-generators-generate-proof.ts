import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-braid-generators-generate",
  title: "Proof that the braid generators generate the Iwahori–Hecke algebra",
  uses: ["prop:hecke-braid-generators-generate"],
});
