import { remark } from "../../schema/builders";

export default remark({
  label: "rem:einstein-aether",
  renamedFrom: ["rem:einstein-ether-substrate"],
  title: "Einstein's ether and the categorical aether",
  // The remark is a historical interpretation of the substrate's *cohomological*
  // fixing — "q_0 is fixed ... by the cohomological structure of H^1(Bring) = 2W"
  // is the claim that carries the Einstein analogy, and that claim is
  // conj:calibration-cohomology-alignment. Demoting to `prose` was the other
  // option, but the remark does lean on a provable statement, so `interprets`
  // is the honest disposition (AGENTS.md §3a).
  interprets: "meqou-standard-model:conj:calibration-cohomology-alignment",
  uses: ["meqou-foundations:def:categorical-action", "meqou-standard-model:conj:calibration-cohomology-alignment"],
  tags: ["substrate", "einstein", "ether", "categorical", "foundations"],
});
