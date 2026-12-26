import { proposition } from "../../schema/builders";

/**
 * Coupling a scalar function to the scalar curvature does not supply the
 * fibre-coupled source of conj:gravitational-coupling-fefferman: it cancels
 * the Einstein tensor (owner card 2026-12-26).
 */
export default proposition({
  label: "prop:scalar-curvature-coupling-no-source",
  title: "A scalar coupled to the curvature cancels the Einstein tensor",
  lean: {
    ref: "qou:QOU.GravitySpacetime.ScalarCurvatureCoupling.fieldEquation_iff",
  },
  uses: ["prose:cr-structure-lorentzian-lift"],
  cites: ["graham1987", "cap-gover2006"],
  proofs: ["prf:scalar-curvature-coupling-no-source"],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-26",
      body: "Owner card 2026-12-26 12:56Z, option \"Labels, wording and Lean\". Lean proves the pointwise linear algebra: with g(K,K) = 0, T(K,K) = 0 and G(K,K) a unit, the field equation holds iff F is the inverse coupling and the remaining terms balance. The field equation of the term F R, the vanishing of the Hessian of F on the fibre and Ric(K,K) > 0 are the geometric input, argued or cited in the narrative. Terms coupling a field strength to the Riemann or Weyl tensor are outside the statement; the action of the paper has none.",
    },
  ],
  tags: ["gravity", "newton-constant", "fefferman-metric", "scope"],
});
