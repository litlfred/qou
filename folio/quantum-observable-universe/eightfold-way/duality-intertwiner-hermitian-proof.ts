import { proof } from "../../schema/builders";

export default proof({
  label: "prf:duality-intertwiner-hermitian",
  of: "prop:duality-intertwiner-hermitian",
  title: "Proof that a duality intertwiner rescales to a Hermitian form",
  uses: ["prop:duality-intertwiner-hermitian"],
  lean: { ref: "qou:QOU.Eightfold.hermitian_representative" },
});
