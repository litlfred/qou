import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-sending-receiving",
  title: "Sending and receiving give one number and two processes",
  tags: ["photon", "observation", "pairing", "receptor"],
  lean: { ref: "qou:MathlibExt.PhotonReception.reception_statement", validation: "not_checked" },
  uses: ["def:photon-reception", "def:photon-observation", "meqou-foundations:prop:categorical-pairing-forms"],
  proofs: ["prf:photon-sending-receiving"],
});
