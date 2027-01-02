import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-pair-words",
  title: "No pair of photon words is the electron word",
  lean: {
    ref: "qou:MathlibExt.ThreeStrandPairs.photon_pair_words",
    validation: "leanok",
  },
  tags: ["pair-production", "photon", "electron", "braid-group"],
  uses: ["def:photon", "def:electron-knot"],
  proofs: ["prf:photon-pair-words"],
});
