import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:prop:partition-content-zero-stratified-split",
  label: "rem:chirality-residue-mass-term-interpretation",
  title: "Physical interpretation: the chirality channel as confining background",
  tags: ["chirality", "confinement", "mass-tower", "binding-energy", "gauge-invariant"],
  uses: [
    "meqou-foundations:prop:partition-content-zero-stratified-split",
    "rem:confinement-curvature-rank",
  ],
});
