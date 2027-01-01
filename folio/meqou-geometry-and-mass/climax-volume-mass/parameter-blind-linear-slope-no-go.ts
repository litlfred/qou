import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:parameter-blind-linear-slope-no-go",
  renamedFrom: ["prop:flavour-blind-slope-is-not-beta-zero"],
  title: "Parameter-blind functions cannot match $11N - 2n$, and discrete Hecke step identities",
  uses: [],
  lean: { ref: "qou:QOU.EightfoldWay.GaugeHeckeGroupoidRgScaleAndBringTritangents.not_renormalisationScaleVariablePremise_of_nf_blind" },
  tags: ["algebra", "hecke-algebra", "no-go", "commutative-ring"],
  proofs: ["prf:parameter-blind-linear-slope-no-go"],
});
