import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:parameter-blind-linear-slope-no-go",
  title: "Parameter-blind functions cannot match $11N - 2n$, and discrete Hecke step identities",
  uses: [],
  lean: { ref: "qou:QOU.EightfoldWay.GaugeHeckeGroupoidRgScaleAndBringTritangents.not_renormalisationScaleVariablePremise_of_nf_blind" },
  tags: ["algebra", "hecke-algebra", "no-go", "commutative-ring"],
});
