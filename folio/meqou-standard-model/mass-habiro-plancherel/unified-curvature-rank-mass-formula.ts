import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:unified-curvature-rank-mass-formula",
  renamedFrom: ["conj:unified-curvature-rank-mass-formula"],
  proofs: ["prf:unified-curvature-rank-mass-formula"],
  title: "The curvature-rank mass is not the trace mass, and it fixes its own coefficients",
  lean: {
    ref: "qou:QOU.MassTheory.StratifiedMass.stratified_mass",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:orthogonal-idempotent-stratified-functional", "prop:molien-weight-probability"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Replaces the conjecture that the mass decomposes over curvature-rank strata with coefficients to be found (bean qou-skf0, qou-fq4l). The conjecture did not say which mass was meant. For the trace, or its logarithm, no depth and no coefficients exist (item 1). For the stratified sum itself the formula is the definition. So the two open ingredients of the conjecture are choices. No value computed from the formula changes." },
    { kind: "status", date: "2026-12-07", body: "Open conjecture, tracked by bean qou-fq4l (result-completeness case (b))." },
    {
      kind: "refined-framing",
      date: "2026-11-16",
      body: "Demoted from proposition to conjecture on owner ruling (decision card, 2026-11-16). The former proof assumed that each central idempotent $e_\\lambda$ carries a GB-filtration depth indexed by the partition, an identification it said was \"not stated there and assumed here\", and it never derived the coefficients $\\alpha_k$. The Lean reference is a `def` that takes the decomposition as its definition. The former proof is kept as a sketch remark.",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
});
