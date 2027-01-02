import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electron-reads-photon-pair",
  title: "What the electron word reads in a photon pair",
  lean: {
    ref: "qou:MathlibExt.ThreeStrandPairs.reading_statement",
    validation: "leanok",
  },
  tags: ["pair-production", "photon", "electron", "hecke-algebra", "trace"],
  uses: ["def:photon", "def:electron-knot", "meqou-foundations:def:q-step"],
  proofs: ["prf:electron-reads-photon-pair"],
});
