import { definition } from "../../schema/builders";

export default definition({
  label: "def:vertex-letter-count",
  title: "Number of vertex letters of a three-strand braid",
  tags: ["braid-group", "photon", "vertex", "sl2z"],
  defines: ["vertex-letter-count"],
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.HoldsV", validation: "not_checked" },
  uses: ["def:photon", "def:particle-conjugacy-class", "prop:lepton-connector-monodromy"],
});
