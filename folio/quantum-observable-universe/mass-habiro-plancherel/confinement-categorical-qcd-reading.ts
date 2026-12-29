import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-categorical-qcd-reading",
  interprets: "prop:confinement-categorical",
  title: "Reading the central projection as confinement",
  uses: [
    "prop:confinement-categorical",
    "def:hecke-curvature-2-cocycle",
    "prop:unified-curvature-rank-mass-formula",
    "prop:spectral-sequence-collapse",
  ],
  tags: ["confinement", "wedderburn", "curvature-rank"],
});
