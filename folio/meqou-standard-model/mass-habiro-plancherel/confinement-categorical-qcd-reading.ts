import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-categorical-qcd-reading",
  interprets: "meqou-geometry-and-mass:prop:confinement-categorical",
  title: "Reading the central projection as confinement",
  uses: [
    "meqou-geometry-and-mass:prop:confinement-categorical",
    "meqou-foundations:def:hecke-curvature-2-cocycle",
    "meqou-foundations:prop:orthogonal-idempotent-stratified-functional",
    "meqou-geometry-and-mass:prop:spectral-sequence-collapse",
  ],
  tags: ["confinement", "wedderburn", "curvature-rank"],
});
