import { conjecture } from "../../schema/builders";

/**
 * Conditional premise behind the vertex-factor comparison columns: the vertex state is the Gibbs state of the
 * pivotal element K, and the weak vertex sits on two doublet legs (owner, 2026-12-06). Lean class with no instance;
 * the identities around it are proved in QOU/Nuclear/GibbsVertexState.lean. Never a derived row.
 */
export default conjecture({
  label: "conj:gibbs-vertex-state",
  title: "The vertex state is the Gibbs state of $K$, and the weak vertex sits on two doublet legs",
  lean: { ref: "qou:QOU.Nuclear.GibbsVertexState.VertexOnExtremalLegs" },
  tags: ["beta-decay", "neutron-mass", "gibbs"],
  uses: ["conj:one-sided-vertex-normalisation"],
  tracking: ["qou-gvs1"],
});
