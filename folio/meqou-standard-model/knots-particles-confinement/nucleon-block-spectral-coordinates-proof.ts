import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nucleon-block-spectral-coordinates",
  title: "Proof of the spectral coordinates of nucleon blocks",
  uses: ["meqou-foundations:prop:quantum-schur-weyl-duality", "prop:nucleon-block-spectral-coordinates"],
  cites: ["ram1991"],
  lean: { ref: "qou:QOU.Confinement.nucleon_block_spectral_coordinates" },
});
