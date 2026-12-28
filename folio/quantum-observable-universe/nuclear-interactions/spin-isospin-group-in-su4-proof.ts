import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spin-isospin-group-in-su4",
  title: "Proof of the position of spin and isospin inside $\\mathrm{SU}(4)$",
  of: "prop:spin-isospin-group-in-su4",
  uses: ["prop:spin-isospin-group-in-su4"],
  lean: { ref: "qou:MathlibExt.KroneckerSLTwo.su2_su2_in_su4" },
});
