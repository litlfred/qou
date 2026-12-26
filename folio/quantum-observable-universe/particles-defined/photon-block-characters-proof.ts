import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-block-characters",
  of: "prop:photon-block-characters",
  title: "Proof of the photon block characters",
  lean: { ref: "qou:QOU.AlphaEM.PhotonBlocks.photon_supertrace" },
  uses: ["prop:photon-block-characters"],
});
