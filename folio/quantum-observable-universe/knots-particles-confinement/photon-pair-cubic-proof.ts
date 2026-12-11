import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-pair-cubic",
  title: "Proof of the photon-pair cubic and the 27-word expansion",
  uses: ["prop:photon-pair-cubic"],
  lean: { ref: "qou:QOU.Confinement.photon_pair_cubic" },
});
