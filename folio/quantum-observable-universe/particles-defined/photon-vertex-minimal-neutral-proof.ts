import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-vertex-minimal-neutral",
  of: "prop:photon-vertex-minimal-neutral",
  title: "Proof that the photon vertex is the shortest neutral word",
  lean: { ref: "qou:QOU.StandardModel.PhotonSupportFromVertex.support_in_bimodule" },
  uses: ["prop:photon-vertex-minimal-neutral"],
});
