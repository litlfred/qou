import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-triangles-joined",
  title: "Joining two triangles gives sending or receiving",
  tags: ["photon", "observation", "pilot-wave", "pairing"],
  lean: { ref: "qou:MathlibExt.PhotonWaveTriangle.joining_statement", validation: "not_checked" },
  uses: ["def:photon-wave-pair", "def:categorical-pairing", "prop:categorical-pairing-forms", "def:photon-reception"],
  proofs: ["prf:photon-triangles-joined"],
});
