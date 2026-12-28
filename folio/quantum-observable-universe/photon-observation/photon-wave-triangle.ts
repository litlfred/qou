import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-wave-triangle",
  title: "The wave and its conjugate are two sides of one pair",
  tags: ["photon", "observation", "pilot-wave", "cup", "cap"],
  lean: { ref: "qou:MathlibExt.PhotonWaveTriangle.triangle_statement", validation: "not_checked" },
  uses: ["def:photon-wave-pair", "def:categorical-time"],
  proofs: ["prf:photon-wave-triangle"],
});
