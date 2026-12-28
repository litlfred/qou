import { remark } from "../../schema/builders";

export default remark({
  label: "rem:pair-production-choices",
  title: "What the construction leaves to a choice",
  interprets: "def:categorical-pair-production",
  uses: ["def:categorical-pair-production", "def:photon", "prop:pair-inactive", "def:antiparticle-mass-readout", "prop:electron-reads-photon-pair", "def:confined-particle"],
  tags: ["pair-production", "photon", "electron"],
});
