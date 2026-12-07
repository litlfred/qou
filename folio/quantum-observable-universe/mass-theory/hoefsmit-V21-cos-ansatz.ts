import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hoefsmit-V21-cos-ansatz",
  title: "The cosine ansatz on $V_{(2,1)}$: $\\chi^{(2,1),\\mathrm{symm}}_q(\\beta) = \\mathrm{tr}\\,\\rho_{(2,1)}(\\beta)\\cdot\\cos((z-1)h/2)$",
  uses: ["prop:hoefsmit-V21-cos-symmetrization", "prop:hecke-1d-irrep-closed-form-character"],
  cites: ["wenzl1988", "codata2022"],
  tags: ["hecke-algebra", "hoefsmit-seminormal", "V_(2,1)", "markov-symmetrization", "cos-resummation", "ansatz"],
});
