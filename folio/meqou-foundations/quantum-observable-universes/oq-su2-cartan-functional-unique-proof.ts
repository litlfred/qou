import { proof } from "../../schema/builders";

export default proof({
  label: "prf:oq-su2-cartan-functional-unique",
  title: "Proof: The Cartan functional of O_q(SU(2)) is unique up to scale",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.cartan_every_item" },
  uses: ["prop:oq-su2-cartan-functional-unique"],
});
