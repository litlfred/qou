import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spin-orbit-ladder-ribbon-exclusion",
  title: "Proof of the spin-orbit ladder and the single-ribbon exclusion",
  uses: ["prop:spin-orbit-ladder-ribbon-exclusion"],
  lean: { ref: "qou:QOU.MassTheory.SpinOrbitLadder.ribbon_inversion_iff" },
});
