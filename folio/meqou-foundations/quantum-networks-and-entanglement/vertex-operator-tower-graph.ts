import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vertex-operator-tower-graph",
  lean: { ref: "qou:QOU.QuantumObservableUniverses.VertexOperatorTowerStar.star_formula" },
  title: "The vertex operator acts on the tower graph: given matrix units on each block, the Bratteli path action and the Kron tower agree on commuting new-strand pivots",
  proofs: ["prf:vertex-operator-tower-graph"],
  uses: ["prop:vertex-operator-path-action", "prop:vertex-operator-kron-tower", "thm:jones-markov-trace"],
  cites: ["goodman-delaharpe-jones1989", "wenzl1988", "jones1983"],
  tags: ["vertex-operator", "tower-graph", "bratteli-graph", "kron-reduction", "quantum-dimension"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-10",
      body:
        "Owner card 2026-12-10: \"Join A and B by a conjecture\". Proved at n = 1: the star formula " +
        "is MathlibExt.Electrical.traced_inverse_spectral with the edge weights of " +
        "QOU.QuantumObservableUniverses.VertexOperatorTowerGraph.bratteli_edge_weights. The literature " +
        "route for general n (E_n(e_lambda) = sum (y_lambda/y_mu) e_mu, Goodman–de la Harpe–Jones " +
        "1989; Wenzl 1988) needs the semisimple Wedderburn split of H_n at generic q, which the ring-first " +
        "Lean would carry as a named hypothesis. Tracking: qou-vtg1. Audit: " +
        "docs/audits/2026-12-10-vertex-operator-tower-graph.md.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "General n proved conditionally in QOU.QuantumObservableUniverses.VertexOperatorTowerStar: " +
        "star_formula gives E_n(e_mu alpha^-1) = (sum Delta^-1 w) e_mu, edge_weight_exists gives the weights " +
        "under the named hypothesis BlockCentreScalar (Schur for the centre of a simple block), and " +
        "edge_weight_mul_markov gives w y_mu = y_lambda from trace-compatible Markov values. Promotion to a " +
        "conditional proposition waits for the owner's card. blockCentreScalar_of_matrixUnits derives the " +
        "hypothesis from a matrix-unit system on the block. Audit section Dec 11.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Owner card 2026-12-11 (cmsg_01CLiYvjTLE97k3bqmy2GDQMSBYrAJkRjdZNVfrtQpKdTf): \"Promote, conditional on " +
        "matrix units\". Promoted from conj:vertex-operator-tower-graph. The hypothesis can be read in End(V_mu): " +
        "blockCentreScalar_of_endBlock. Bean qou-vtg1 closes with this.",
    },
  ],
});
