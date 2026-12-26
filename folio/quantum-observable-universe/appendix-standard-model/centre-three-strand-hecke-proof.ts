import { proof } from "../../schema/builders";

export default proof({
  label: "prf:centre-three-strand-hecke",
  of: "prop:centre-three-strand-hecke",
  title: "Proof of an element of the three-strand Hecke algebra commutes with both generators exactly when its coefficients satisfy three linear relations",
  lean: { ref: "qou:QOU.StandardModel.N69CentralProjectionNonCircularBridge.h3_mem_center_iff" },
  uses: ["prop:centre-three-strand-hecke"],
});
