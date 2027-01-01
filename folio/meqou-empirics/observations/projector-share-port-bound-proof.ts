import { proof } from "../../schema/builders";

export default proof({
  label: "prf:projector-share-port-bound",
  title: "Proof that the projector share is a partition of unity within the port bound",
  uses: ["prop:projector-share-port-bound"],
  lean: { ref: "qou:QOU.Nuclear.ProjectorBondShare.projector_share_port_bound" },
});
