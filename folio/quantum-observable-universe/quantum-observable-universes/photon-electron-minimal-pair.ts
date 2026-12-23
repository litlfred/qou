import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-electron-minimal-pair",
  title: "The photon vertex and the electron word are each other's shortest partner",
  lean: { ref: "qou:QOU.PreTranscription.PhotonElectronPairing.minimal_pair" },
  uses: ["def:electron-knot", "def:antiparticle"],
  proofs: ["prf:photon-electron-minimal-pair"],
  tags: ["least-action", "braid-group", "photon", "electron", "provable"],
});
