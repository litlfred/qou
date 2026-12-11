import { remark } from "../../schema/builders";

export default remark({
  label: "rem:alpha-k-categorical-closure-measured",
  title: "Measured comparison: the two $\\alpha_k$ closures against the calibrated energy scale",
  interprets: "conj:alpha-k-categorical-closure",
  uses: ["conj:alpha-k-categorical-closure", "rem:beta-decay-energy-scale"],
  tags: ["measured-comparison", "alpha-k", "CAL-3"],
  computation: {
    engine: "python+mpmath",
    script: "computations/q_beta_form_a_n1_extension.py",
    witness: [
      "computations/q-beta-form-a-n1-extension.witness.json",
    ],
    status: "experimental",
  },
});
