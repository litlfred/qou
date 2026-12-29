import { proof } from "../../schema/builders";

export default proof({
  label: "prf:type-b-fold-not-parity",
  title: "Proof that the diagram fold cannot take the place of parity",
  uses: ["prop:type-b-fold-not-parity", "prop:type-b-folding-half-twist"],
});
