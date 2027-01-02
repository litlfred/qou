import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-volume-form",
  title: "The volume form on the space of passages",
  lean: { ref: "qou:QOU.StandardModel.OperatorChart.photon_volume", validation: "leanok" },
  uses: ["def:photon-chart", "prop:photon-steps"],
  tags: ["photon", "volume-form", "projective-space"],
  proofs: ["prf:photon-volume-form"],
});
