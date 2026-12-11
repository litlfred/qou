import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-gaussian-solves-q-heat",
  title: "Reeb-invariant $q$-Gaussian solves the $q$-heat equation (archimedean)",
  tags: ["q-heat-equation", "q-gaussian", "heat-kernel", "archimedean"],
  lean: { ref: "qou:QOU.qGaussianSolvesQHeat",
    validation: "not_checked",
  },
  uses: ["prop:q-exponential-taylor"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "QOU.qGaussian_integral_eq_one adds the normalisation half of the initial condition: $\\int_{\\mathbb{R}^n} G_q(t,x)\\,dx = 1$ and $G_q > 0$ for $q \\neq 0$, $t > 0$. The concentration half of $G_q(t,\\cdot) \\to \\delta_0$ is still not formalised; it is the standard approximate-identity property of the Gaussian, here with variance $2t/q^2$ per coordinate. The reduction of $-\\Delta_q$ to $q^{-2}\\nabla^2$ on Reeb-invariant data is the proof's first step and enters the Lean statement as its form, not as a theorem." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration qGaussianSolvesQHeat states and proves the equation $\\partial_t G_q = q^{-2}\\sum_i \\partial_i^2 G_q$ for $t > 0$ by direct differentiation; the initial condition $G_q(t,\\cdot) \\to \\delta_0$ as $t \\downarrow 0$ is not formalised." },
  ],
});
