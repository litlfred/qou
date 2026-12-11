import { remark } from "../../schema/builders";

export default remark({
  label: "rem:depth-stratified-frobenius-reciprocity-measured",
  title: "Measured comparison: which knot ranks best at depth 3",
  interprets: "conj:depth-stratified-frobenius-reciprocity",
  uses: ["conj:depth-stratified-frobenius-reciprocity"],
  tags: ["measured-comparison", "frobenius-reciprocity", "curvature-rank"],
  computation: {
    engine: "python",
    script: "computations/binding_depth_stratified_knot_weighted.py",
    witness: "computations/binding-depth-stratified-knot-weighted.witness.json",
    status: "experimental",
  },
});
