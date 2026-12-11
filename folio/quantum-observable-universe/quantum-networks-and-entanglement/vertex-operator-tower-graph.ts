import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:vertex-operator-tower-graph",
  title: "The vertex operator acts on the tower graph: the Bratteli path action and the Kron tower agree on commuting new-strand pivots",
  uses: ["prop:vertex-operator-path-action", "prop:vertex-operator-kron-tower", "thm:jones-markov-trace"],
  cites: ["goodman-delaharpe-jones1989", "wenzl1988", "jones1983"],
  tracking: ["qou-vtg1"],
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
  ],
});
