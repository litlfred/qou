import { proposition } from "../../schema/builders";

/**
 * Coupling a function pulled back from the three-manifold to the scalar
 * curvature does not supply the fibre-coupled source of
 * conj:gravitational-coupling-fefferman: the field equation is solvable only if
 * that coupling cancels the Einstein tensor (owner card 2026-12-26).
 */
export default proposition({
  label: "prop:scalar-curvature-coupling-no-source",
  title: "A function coupled to the scalar curvature supplies no fibre source",
  lean: {
    ref: "qou:QOU.GravitySpacetime.ScalarCurvatureCoupling.fieldEquation_iff",
  },
  uses: ["prose:cr-structure-lorentzian-lift", "meqou-foundations:def:q-yang-mills-levi"],
  cites: ["graham1987", "cap-gover2006"],
  proofs: ["prf:scalar-curvature-coupling-no-source"],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-26",
      body: "Owner card 2026-12-26 12:56Z, option \"Labels, wording and Lean\". Lean proves the pointwise linear algebra: with g(K,K) = 0, T(K,K) = 0 and G(K,K) a unit, the field equation holds at the point iff F is the inverse coupling there and Lambda g = T, where T collects the Hessian term, the box term and T^0. That F is then constant, so that the derivative terms drop out and T = T^0, is argued in the narrative only. The field equation obtained by subtracting F R from the Lagrangian, the vanishing of the Hessian of F on the fibre and Ric(K,K) > 0 are the geometric input, argued or cited in the narrative. The exclusions are listed in the Reading.",
    },
  ],
  tags: ["gravity", "newton-constant", "fefferman-metric", "scope"],
});
