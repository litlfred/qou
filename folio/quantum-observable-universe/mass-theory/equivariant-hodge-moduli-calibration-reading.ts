import { remark } from "../../schema/builders";

export default remark({
  label: "rem:equivariant-hodge-moduli-calibration-reading",
  title: "What the three-parameter count says about the calibrations",
  interprets: "thm:equivariant-hodge-moduli-three-parameters",
  uses: ["thm:equivariant-hodge-moduli-three-parameters", "conj:calibration-cohomology-alignment"],
});
