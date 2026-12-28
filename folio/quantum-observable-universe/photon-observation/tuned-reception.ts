import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tuned-reception",
  title: "A tuned receptor passes one channel",
  tags: ["photon", "observation", "receptor"],
  lean: { ref: "qou:MathlibExt.PhotonReception.tuned_statement", validation: "not_checked" },
  uses: ["def:tuned-receptor", "prop:photon-sending-receiving"],
  proofs: ["prf:tuned-reception"],
});
