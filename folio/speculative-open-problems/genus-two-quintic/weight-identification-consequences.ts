import { remark } from "../../schema/builders";

export default remark({
  label: "rem:weight-identification-consequences",
  renamedFrom: ["meqou-standard-model:rem:weight-identification-consequences"],
  title: "Consequences of the weight identification",
  tags: ["weight-grading", "z5", "consolidation", "interpretation"],
  uses: [
    "rem:x5-bring-prym-jacobian",
    "meqou-geometry-and-mass:thm:hyperelliptic-z5-classification",
    "meqou-geometry-and-mass:rem:u1-phase-tube",
  ],
  interprets: "meqou-geometry-and-mass:prop:x5-bring-weight-identification",
});
