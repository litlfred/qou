import { proof } from "../../schema/builders";

export default proof({
  label: "prf:type-b-fold-not-parity",
  title: "Proof that the diagram fold cannot take the place of parity",
  uses: ["prop:type-b-fold-not-parity", "meqou-foundations:prop:hecke-diagram-fold-half-twist"],
});
