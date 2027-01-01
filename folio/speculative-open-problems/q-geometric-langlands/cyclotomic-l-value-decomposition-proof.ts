import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cyclotomic-l-value-decomposition",
  of: "prop:cyclotomic-l-value-decomposition",
  title:
    "Gauss-sum Fourier coefficients of a character, termwise summation against $m^{-n}$, parity split, and character orthogonality",
  uses: [
    "prop:cyclotomic-l-value-decomposition",
    "meqou-geometry-and-mass:prop:jonquiere-cyclotomic-bernoulli-rationality",
  ],
  lean: {
    ref: "qou:QOU.BraidKnot.CyclotomicLValueDecomposition.twisted_char_sum_eq_inv_mul_gaussSum",
    validation: "not_checked",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Lean scope: `twisted_char_sum_eq_inv_mul_gaussSum` (`BraidKnotOctonion/CyclotomicLValueDecomposition.lean`, ring-first over a finite `CommRing`, `0` sorry, `0` custom axioms) proves the finite Gauss-sum step (the twisted character sum equals $\\overline{\\chi}(m)G(\\chi)$ for units $m$ and vanishes at $m = 0$). The analytic step (summing against $m^{-n}$, the parity split and the orthogonality inversion) is narrative only, tracked by bean `qou-u7cl`. `beta_3_from_jonquiere` checks only the arithmetic $(K - 1)(K - 2)/(3K^3) = 1/32$ at $K = 4$ in the $\\beta(3)$ corollary.",
    },
  ],
});
