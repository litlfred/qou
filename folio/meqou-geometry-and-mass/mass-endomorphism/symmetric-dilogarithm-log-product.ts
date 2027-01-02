import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:symmetric-dilogarithm-log-product",
  title: "The symmetric q-dilogarithm is the logarithm of a product",
  lean: {
    ref: "qou:QOU.Transcendental.MassTheory.Li2qLogProduct.li2q_log_product",
  },
  uses: ["def:quantum-dilogarithm-disambiguation"],
  proofs: ["prf:symmetric-dilogarithm-log-product"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Proved in Lean with standard axioms (bean qou-qz4w). The expansion of the logarithm of a q-Pochhammer product is `MathlibExt.LogQPochhammer.hasSum_neg_log_one_sub_mul_pow`, over the complex numbers. Part 4 refutes the formula $\\mathrm{Li}_2^q = \\frac12(\\log\\Phi_q + \\log\\Phi_{q^{-1}})$, which the paper stated before.",
    },
  ],
  tags: ["q-dilogarithm", "q-pochhammer", "bar-involution"],
});
