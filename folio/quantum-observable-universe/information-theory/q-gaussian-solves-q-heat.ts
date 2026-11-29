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
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration qGaussianSolvesQHeat states and proves the equation $\\partial_t G_q = q^{-2}\\sum_i \\partial_i^2 G_q$ for $t > 0$ by direct differentiation; the initial condition $G_q(t,\\cdot) \\to \\delta_0$ as $t \\downarrow 0$ is not formalised." },
  ],
});
