import { proof } from "../../schema/builders";

export default proof({
  label: "prf:joint-galois-braid-cells",
  title: "Proof: the bar involution and the braid action on the cells of the Hecke algebra",
  of: "thm:joint-galois-braid-cells",
  uses: ["thm:joint-galois-braid-cells", "meqou-foundations:prop:hecke-semisimple-criterion"],
});
