import { remark } from "../../schema/builders";

export default remark({
  label: "rem:spectral-decomposition-qvalue-comparison",
  interprets: "meqou-standard-model:cor:spectral-decomposition-qvalue",
  title: "Comparison of the degree-2 shell factor at the aether deformation parameter",
  uses: ["meqou-standard-model:cor:spectral-decomposition-qvalue", "rem:spectral-decomposition-qvalue-interpretation"],
  computation: { engine: "python", status: "verified", script: "computations/spectral_decomposition_qvalue_d.py", witness: ["computations/spectral-decomposition-qvalue-d.witness.json"] },
});
