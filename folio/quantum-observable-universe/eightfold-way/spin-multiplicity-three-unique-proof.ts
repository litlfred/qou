import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spin-multiplicity-three-unique",
  of: "prop:spin-multiplicity-three-unique",
  title: "Proof that only the (3,1) block has dimension three",
  uses: ["prop:spin-multiplicity-three-unique"],
  lean: { ref: "qou:QOU.EightfoldWay.SpinMultiplicityThreeUnique.spinMult_ge_five" },
});
