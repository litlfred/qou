import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fcc-charge-pair-energy",
  of: "prop:fcc-charge-pair-energy",
  title: "Proof: The energy of two charges on the face-centred cubic lattice",
  uses: ["prop:fcc-charge-pair-energy"],
  lean: { ref: "qou:QOU.Transcendental.Nuclear.FccPairEnergy.fcc_pair_energy" },
});
