import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:photon-vertex-least-action",
  title: "The photon vertex is the braid of least action among those of exponent sum zero",
  lean: { ref: "qou:QOU.PreTranscription.PhotonLeastAction.photon_electron_muon_action" },
  uses: [
    "meqou-foundations:def:dequantised-action",
    "meqou-foundations:prop:positive-word-degree",
    "prop:photon-electron-minimal-pair",
    "def:electron-knot",
    "def:muon",
  ],
  proofs: ["prf:photon-vertex-least-action"],
  tags: ["least-action", "hecke-algebra", "markov-trace", "photon", "electron", "provable"],
});
