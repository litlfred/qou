import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:surreal-asymptotic-rate-calculus",
  renamedFrom: ["prop:surreal-rate-calculus"],
  title: "Non-archimedean rate calculus for $\\varepsilon^3$ and $\\varepsilon^{-1}$ classical-limit scaling laws",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.surreal_rate_asymptotic_calculus", validation: "leanok" },
  proofs: ["prf:surreal-asymptotic-rate-calculus"],
  uses: [
    "meqou-foundations:def:q-from-epsilon",
    "meqou-foundations:thm:quantum-gap-collapse",
  ],
  tags: ["surreal", "error-bounds", "rate-calculus", "mass-gap", "reeb-period", "classical-limit"],
});
