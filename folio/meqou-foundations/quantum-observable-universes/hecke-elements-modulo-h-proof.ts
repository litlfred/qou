import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-elements-modulo-h",
  of: "prop:hecke-elements-modulo-h",
  title: "Proof: Elements of the Hecke algebra modulo $h$",
  uses: ["prop:hecke-elements-modulo-h", "prop:hecke-standard-basis"],
  lean: { ref: "qou:QOU.IwahoriHecke.HOrder.hasHOrder_mul_iff" },
});
