import { proof } from "../../schema/builders";

export default proof({
  label: "prf:diagonal-plus-skew-hermitian-determinant-phase",
  of: "prop:diagonal-plus-skew-hermitian-determinant-phase",
  title: "Proof of the determinant of a real diagonal plus skew-Hermitian three by three texture is real exactly when the loop product of its couplings is real, so nearest-neighbour textures have real positive determinant",
  lean: { ref: "qou:QOU.StandardModel.StrongCPAndEtaPrimeAnomalyBridge.bring_nearest_neighbor_strong_cp_protection" },
  uses: ["prop:diagonal-plus-skew-hermitian-determinant-phase"],
});
