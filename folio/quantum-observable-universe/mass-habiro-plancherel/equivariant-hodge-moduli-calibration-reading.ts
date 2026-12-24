import { remark } from "../../schema/builders";

export default remark({
  label: "rem:equivariant-hodge-moduli-calibration-reading",
  title: "The three-parameter count and the calibrations",
  interprets: "thm:equivariant-hodge-moduli-three-parameters",
  uses: ["thm:equivariant-hodge-moduli-three-parameters", "conj:calibration-cohomology-alignment"],
});
